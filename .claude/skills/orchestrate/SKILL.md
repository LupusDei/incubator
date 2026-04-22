---
name: orchestrate
description: Evaluates all pipeline domains, determines which domain needs work next based on artifact counts and transition thresholds, selects via priority-weighted round-robin, and invokes the appropriate pipeline skill. The autonomous brain of the incubator pipeline.
---

# Orchestrate

Evaluate the full incubator pipeline state and advance the next eligible domain through its pipeline stage. This is the **autonomous orchestrator** — it reads all knowledge artifacts, determines where each domain stands, picks the highest-priority domain that needs work, and invokes the correct skill (discover, research, synthesize, or score).

Run this skill on a schedule or on-demand. It is idempotent — running it when no domain needs work produces a status report and exits cleanly.

## Usage

```
/orchestrate
/orchestrate --domain=<name>
```

With no arguments, the orchestrator evaluates all enabled domains and selects the best one to advance via priority-weighted round-robin.

With `--domain=<name>`, the orchestrator bypasses rotation and forces processing of the specified domain. Useful for testing a newly added domain or retrying one that had errors.

## Instructions

### Step -1: Parse Arguments (if any)

Check if a `--domain=<name>` argument was provided:

- If the user typed `/orchestrate --domain=healthcare`, extract `healthcare` as the **forced domain**. Store it for Step 5 — it overrides the rotation logic.
- If the user typed `/orchestrate` with no arguments, proceed normally (rotation selects the domain).
- If `--domain=<name>` is provided, verify the name exists in `pipeline/domains.yaml`. If not found, report an error and stop:
  ```
  announce({ type: "blocker", title: "Unknown domain", body: "Domain '<name>' not found in pipeline/domains.yaml" })
  ```

### Step 0: Set Status and Report Start

Report that the orchestrator cycle is beginning:

```
set_status({ status: "working", task: "Orchestrator cycle: evaluating pipeline state" })
report_progress({ task: "incubator-orchestrate", percentage: 0, description: "Starting orchestrator cycle" })
```

### Step 1: Read and Parse the Knowledge Index

Read the knowledge index file at `knowledge/index.json`. If the file does not exist or is empty, run the build script first:

```bash
scripts/build-index.sh
```

Then read `knowledge/index.json`. Parse it as a JSON array. Each entry has this structure:

```json
{
  "path": "knowledge/signals/SIG-0001.md",
  "type": "signal",
  "title": "...",
  "domain": "healthcare",
  "confidence": 0.7,
  "status": "raw",
  "date": "2026-04-17",
  "signal_type": "market_gap"
}
```

The `type` field determines the artifact category:
- `"signal"` — discovery signal (lives in `knowledge/signals/`)
- `"research_dossier"` — research output (lives in `knowledge/research/<domain>/`)
- `"proposal"` — business proposal (lives in `knowledge/proposals/`)

Store the parsed array for use in subsequent steps.

```
report_progress({ task: "incubator-orchestrate", percentage: 10, description: "Parsed knowledge index" })
```

### Step 2: Read and Parse Domain Configuration

Read `pipeline/domains.yaml`. Parse the YAML content. Extract three sections:

1. **`thresholds`** — global transition thresholds:
   - `discover_to_research.min_signals` (integer)
   - `discover_to_research.min_avg_confidence` (float)
   - `research_to_synthesize.min_dossiers` (integer)
   - `research_to_synthesize.min_avg_confidence` (float)
   - `synthesize_to_score.proposal_status` (string, expected: `"draft"`)

2. **`rotation`** — rotation config:
   - `strategy` (string: `round_robin`, `priority_weighted_round_robin`, or `manual`)
   - `skip_if_run_within_hours` (integer)

3. **`domains`** — array of domain objects, each with:
   - `name` (string, lowercase kebab-case)
   - `priority` (integer, lower = higher priority)
   - `enabled` (boolean)
   - `tags` (string array)
   - `state.current_stage` (null or one of: `discover`, `research`, `synthesize`, `score`, `complete`)
   - `state.last_run` (null or ISO 8601 string)
   - `state.run_count` (integer)
   - `state.last_error` (null or string)

If `pipeline/domains.yaml` is missing or cannot be parsed, report an error and stop:

```
announce({ type: "blocker", title: "Orchestrator failed", body: "pipeline/domains.yaml is missing or invalid. Cannot evaluate pipeline state." })
```

```
report_progress({ task: "incubator-orchestrate", percentage: 20, description: "Parsed domain configuration" })
```

### Step 3: Count Artifacts Per Domain

For each **enabled** domain in the domains list, filter the knowledge index entries by `domain` field and count artifacts by type:

- **signal_count**: Number of entries where `type == "signal"` and `domain == <domain_name>`
- **signal_avg_confidence**: Average of `confidence` values across those signals (0.0 if no signals)
- **dossier_count**: Number of entries where `type == "research_dossier"` and `domain == <domain_name>`
- **dossier_avg_confidence**: Average of `confidence` values across those dossiers (0.0 if no dossiers)
- **proposal_count**: Number of entries where `type == "proposal"` and `domain == <domain_name>`
- **proposal_statuses**: List of `status` values from proposals for this domain (e.g., `["draft"]`, `["scored"]`, `[]`)

Store these counts for each domain. They drive the transition logic in the next step.

```
report_progress({ task: "incubator-orchestrate", percentage: 30, description: "Counted artifacts per domain" })
```

### Step 4: Evaluate Transition Conditions

For each enabled domain, determine its **next stage** — the stage that needs to run next. Compare artifact counts against the thresholds from Step 2.

Apply these rules **in order** (first matching rule wins):

1. **No signals, or signals below discover_to_research threshold**
   - Condition: `signal_count < thresholds.discover_to_research.min_signals` OR `signal_avg_confidence < thresholds.discover_to_research.min_avg_confidence`
   - Next stage: `discover`

2. **Signals meet threshold but insufficient research**
   - Condition: Signal threshold met AND (`dossier_count < thresholds.research_to_synthesize.min_dossiers` OR `dossier_avg_confidence < thresholds.research_to_synthesize.min_avg_confidence`)
   - Next stage: `research`

3. **Research meets threshold but no proposal exists**
   - Condition: Research threshold met AND `proposal_count == 0`
   - Next stage: `synthesize`

4. **Draft proposal exists, not yet scored**
   - Condition: At least one proposal with `status == "draft"`
   - Next stage: `score`

5. **All proposals are scored or beyond (domain complete)**
   - Condition: `proposal_count > 0` AND all proposals have status in `["scored", "accepted", "archived", "rejected"]`
   - Next stage: `complete`

Build and display a summary table:

```
## Pipeline State Summary

| Domain           | Enabled | Signals | Avg Conf | Dossiers | Avg Conf | Proposals | Next Stage |
|------------------|---------|---------|----------|----------|----------|-----------|------------|
| healthcare       | yes     | 7       | 0.54     | 0        | -        | 0         | research   |
| developer-tools  | yes     | 0       | -        | 0        | -        | 0         | discover   |
| creator-economy  | yes     | 3       | 0.41     | 0        | -        | 0         | discover   |
| education        | yes     | 0       | -        | 0        | -        | 0         | discover   |
| real-estate      | no      | -       | -        | -        | -        | -         | (disabled) |
| fintech          | no      | -       | -        | -        | -        | -         | (disabled) |
```

```
report_progress({ task: "incubator-orchestrate", percentage: 50, description: "Evaluated transition conditions" })
```

### Step 5: Select Next Domain (Priority-Weighted Round Robin)

**If a `--domain=<name>` was provided in Step -1**, skip the rotation logic entirely. Use the forced domain regardless of priority, recency, or enabled status (but still respect the next-stage evaluation from Step 4). This allows manual overrides for testing and error recovery.

**Otherwise**, from the enabled domains, filter to those whose next stage is NOT `complete`.

If no domains need work, report and exit:

```
announce({ type: "completion", title: "Orchestrator cycle complete", body: "All enabled domains are up to date. No action needed." })
```

Otherwise, apply the rotation rules from `pipeline/domains.yaml`:

1. **Skip recently-run domains**: Exclude any domain where `state.last_run` is not null AND the time since `last_run` is less than `rotation.skip_if_run_within_hours` hours.

2. **Sort remaining candidates**:
   - Primary sort: `priority` ascending (lower number = higher priority)
   - Secondary sort: `state.last_run` ascending, with `null` values sorted first (never-run domains get priority)

3. **Select the top domain** from the sorted list.

If all eligible domains were skipped due to the recency filter, report and exit:

```
announce({ type: "completion", title: "Orchestrator cycle complete", body: "All eligible domains were run within the last N hours. Skipping this cycle." })
```

Display the selection:

```
## Domain Selected

**Domain**: healthcare
**Next Stage**: research
**Priority**: 1
**Last Run**: never
**Reason**: Highest priority, never previously run
```

```
report_progress({ task: "incubator-orchestrate", percentage: 60, description: "Selected domain: <name>, stage: <stage>" })
```

### Step 6: Invoke the Pipeline Skill

Based on the selected domain's next stage, invoke the corresponding skill using the Skill tool:

| Next Stage   | Skill to Invoke            | Argument                          |
|--------------|----------------------------|-----------------------------------|
| `discover`   | `/discover <domain>`       | Domain name (e.g., `healthcare`)  |
| `research`   | `/research <domain>`       | Domain name                       |
| `synthesize` | `/synthesize <domain>`     | Domain name                       |
| `score`      | `/score <domain>`          | Domain name                       |

Use the Skill tool to invoke:

```
Skill({ skill: "discover", args: "healthcare" })
```

Replace `discover` and `healthcare` with the actual stage and domain.

```
report_progress({ task: "incubator-orchestrate", percentage: 70, description: "Invoking /discover for healthcare" })
```

**Error handling**: If the skill invocation fails (throws an error or produces invalid output):
- Record the error message
- Do NOT update `current_stage` or increment `run_count`
- Set the domain's `state.last_error` to the error message (see Step 7)
- Report the failure:

```
announce({ type: "blocker", title: "Skill invocation failed", body: "Domain: <name>, Stage: <stage>, Error: <message>" })
```

After a successful skill run, rebuild the knowledge index:

```bash
scripts/build-index.sh
```

Verify the script exits with code 0. If it fails, treat it as a non-fatal warning — the domain state should still be updated.

```
report_progress({ task: "incubator-orchestrate", percentage: 90, description: "Skill complete, index rebuilt" })
```

### Step 7: Update Domain State in domains.yaml

After the skill invocation (whether it succeeded or failed), update the selected domain's `state` block in `pipeline/domains.yaml`.

**On success**:
- Set `current_stage` to the stage that was just completed (e.g., `discover`, `research`, `synthesize`, `score`)
- Set `last_run` to the current ISO 8601 timestamp (e.g., `2026-04-21T15:30:00Z`)
- Increment `run_count` by 1
- Set `last_error` to `null` (clear any previous error)

Use the Edit tool to update the YAML. Find the domain's state block by matching the domain name, then replace the state fields. For example, to update the `healthcare` domain after a successful `discover` run:

```
Edit({
  file_path: "pipeline/domains.yaml",
  old_string: "  - name: healthcare\n    priority: 1\n    enabled: true\n    tags: [regulated, high-barrier, large-market]\n    state:\n      current_stage: null\n      last_run: null\n      run_count: 0\n      last_error: null",
  new_string: "  - name: healthcare\n    priority: 1\n    enabled: true\n    tags: [regulated, high-barrier, large-market]\n    state:\n      current_stage: discover\n      last_run: \"2026-04-21T15:30:00Z\"\n      run_count: 1\n      last_error: null"
})
```

**On failure**:
- Do NOT change `current_stage`
- Do NOT change `last_run`
- Do NOT increment `run_count`
- Set `last_error` to a concise error message (max 200 characters)

**On completion**, announce the result:

```
announce({ type: "completion", title: "Orchestrator cycle complete", body: "Domain: <name>, Stage: <stage>, Result: success" })
```

Or on failure:

```
announce({ type: "completion", title: "Orchestrator cycle complete", body: "Domain: <name>, Stage: <stage>, Result: failed — <error>" })
```

```
report_progress({ task: "incubator-orchestrate", percentage: 100, description: "Orchestrator cycle complete" })
```

## Key Principles

- **One domain per cycle**: The orchestrator advances exactly one domain per invocation. This keeps cycles short and predictable.
- **Thresholds are authoritative**: The transition thresholds in `pipeline/domains.yaml` are the source of truth. Do not hardcode threshold values in logic — always read them from the config.
- **Idempotent evaluation**: Running `/orchestrate` when no domain needs work is safe. It reports status and exits.
- **State in YAML**: Domain progress is persisted in `pipeline/domains.yaml` state fields. This is the durable record of pipeline progress.
- **Errors don't block**: A failed skill invocation logs the error and moves on. The domain can be retried on the next cycle.
- **Index is the truth**: All artifact counting is done against `knowledge/index.json`, which is rebuilt by `scripts/build-index.sh` after every skill run.
- **Schema compliance**: The orchestrator respects the stage definitions in `pipeline/stages.yaml` — stage names, skill names, and transition conditions all align with that file.
