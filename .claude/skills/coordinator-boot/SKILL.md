---
name: coordinator-boot
description: Boot protocol for the persistent Incubator coordinator agent. Handles spawn configuration, schedule registration, state assessment, and orchestration loop entry.
---

# Coordinator Boot Protocol

This skill is the boot protocol for the Incubator coordinator — a persistent agent spawned via Adjutant's `spawn_worker` tool that runs autonomously, scheduling pipeline cycles via `create_schedule`. The coordinator is the only long-lived agent in the Incubator system. All other agents (discover, research, synthesize, score) are ephemeral workers spawned per-cycle by the `/orchestrate` skill.

The coordinator's job is simple: boot, assess state, register schedules, and then sit idle until the next cron fires. It does not hold state in memory — all state lives in the filesystem (`knowledge/index.json`, `pipeline/domains.yaml`). This makes it fully restartable.

## 1. Spawning the Coordinator

The coordinator is spawned from Adjutant (by the user or another agent) using the `spawn_worker` MCP tool:

```
spawn_worker({
  agentName: "incubator-coordinator",
  projectPath: "/Users/Reason/code/ai/incubator",
  prompt: "You are the Incubator coordinator. Run /coordinator-boot to initialize, then enter the orchestration loop."
})
```

### Spawn Parameters

| Parameter     | Value                                  | Notes                                                    |
|---------------|----------------------------------------|----------------------------------------------------------|
| `agentName`   | `incubator-coordinator`                | Must be exactly this — schedules and messages key off it  |
| `projectPath` | `/Users/Reason/code/ai/incubator`      | The incubator repo root. Required for `.beads/` access and skill resolution |
| `prompt`      | See above                               | Tells the agent to run this boot skill immediately        |

The spawned agent lands in the incubator repo with access to all `.claude/skills/` and MCP tools. Its first action must be to invoke `/coordinator-boot`.

## 2. Boot Sequence

Execute these steps in order. Every step is idempotent — safe to re-run on restart.

### Step 1: Assess Pipeline State

Read `knowledge/index.json` to understand what artifacts exist. If the file is missing or empty, rebuild it first:

```bash
# Check if index exists and is non-empty
if [ ! -s knowledge/index.json ]; then
  bash scripts/build-index.sh
fi
```

Then read `knowledge/index.json` and build a status summary:

1. Parse the JSON array of artifact entries
2. Group artifacts by `domain` and `type` (signal, research_dossier, proposal)
3. For each domain, count:
   - Total signals and their average confidence
   - Total research dossiers and their average confidence
   - Total proposals and their statuses (draft, scored, etc.)
4. Read `pipeline/domains.yaml` to get the configured domain rotation list
5. Cross-reference: which configured domains have artifacts vs. which are fresh/empty

Build a status table like this:

```
Domain            | Signals | Research | Proposals | Stage
------------------+---------+----------+-----------+------------------
vertical-farming  |    5    |    3     |    1      | proposal drafted
healthcare        |    0    |    0     |    0      | not started
developer-tools   |    0    |    0     |    0      | not started
```

Note: if `pipeline/domains.yaml` has all domains commented out (as it does initially), the coordinator should report "0 domains configured" and note that domains must be uncommented in `pipeline/domains.yaml` before the pipeline can run.

### Step 2: Register Schedules via MCP

First, check if schedules already exist (handles restart scenario):

```
list_schedules()
```

If the pipeline cron schedule already exists, skip registration. Otherwise, register the primary pipeline cadence:

```
create_schedule({
  cron: "0 */6 * * *",
  reason: "Incubator pipeline cycle — run /orchestrate"
})
```

How scheduling works:
- `create_schedule` registers a cron with Adjutant's scheduler
- When the cron fires, Adjutant injects a prompt directly into this agent's tmux session
- The injected prompt is the `reason` string — so it must be a valid instruction
- The coordinator receives `/orchestrate` as if the user typed it
- If the coordinator dies, all its schedules auto-disable (adj-163 lifecycle cleanup)

Optionally register the weekly stale-signal refresh (see `pipeline/triggers.yaml`):

```
create_schedule({
  cron: "0 0 * * 0",
  reason: "Weekly stale signal refresh — find domains with oldest signals, re-run /discover to refresh"
})
```

### Step 3: Report Boot Status via MCP

Report status through three MCP channels so the user and dashboard are informed:

```
set_status({
  status: "working",
  task: "Incubator coordinator booted — pipeline state assessed"
})
```

```
send_message({
  to: "user",
  body: "Incubator coordinator online. N domains configured, M artifacts in warehouse. Pipeline schedule registered (every 6h). Running initial cycle now."
})
```

```
announce({
  type: "completion",
  title: "Incubator coordinator booted",
  body: "Pipeline state: N domains configured, X signals, Y dossiers, Z proposals. Next scheduled cycle in 6 hours."
})
```

Replace N, M, X, Y, Z with actual counts from Step 1.

### Step 4: Run Initial Orchestration Cycle

Immediately invoke the orchestrate skill:

```
/orchestrate
```

This ensures the pipeline does not wait 6 hours for the first cron fire. The orchestrate skill is idempotent — if there is no pending work (no configured domains, all stages up to date), it completes quickly with a no-op report.

## 3. Recovery Protocol

The coordinator is designed to be stateless between cycles. All durable state lives in the filesystem and can be reconstructed on restart.

### State Reconstruction

1. **`knowledge/index.json`** is the source of truth for all pipeline artifacts. If missing, `scripts/build-index.sh` regenerates it by scanning `knowledge/` markdown files and extracting frontmatter.

2. **No separate state database.** The coordinator does not maintain a SQLite database, in-memory cache, or any other state store. Every cycle reads `knowledge/index.json` fresh.

3. **`pipeline/domains.yaml`** provides the domain rotation list and any state-tracking fields. This file is the only configuration the coordinator needs beyond the index.

4. **`pipeline/stages.yaml`** defines stage transitions and quality gates. The orchestrate skill reads this to determine what work is ready.

### Restart Behavior

When the coordinator is respawned after a death:

1. **Schedules auto-disable.** Adjutant's session death cleanup (adj-163) automatically disables all schedules belonging to a dead agent. The coordinator does not need to clean up old schedules.

2. **Re-register fresh.** The boot sequence (Step 2) checks `list_schedules()` and re-registers if no active schedules exist. Because old schedules were auto-disabled, this always creates fresh ones.

3. **No duplicate schedules.** The check-then-register pattern in Step 2 prevents accumulating duplicate cron entries across restarts.

4. **Catch-up via initial cycle.** Step 4 runs `/orchestrate` immediately, so any work that was pending when the coordinator died gets picked up without waiting for the next cron.

### Idempotency Guarantees

If the coordinator runs `/orchestrate` twice on the same domain in quick succession:

- The orchestrate skill reads `knowledge/index.json` to determine what stage each domain is at
- If a stage's quality gates are already met (e.g., signals already exist with sufficient count and confidence), the skill skips that stage
- If artifacts from a previous run are already present, no duplicate artifacts are created
- The worst case is a redundant index rebuild, which is harmless

## 4. Orchestration Loop

### Steady-State Operation

After boot completes, the coordinator enters an idle loop:

1. **Idle.** The coordinator sits in its tmux session, waiting. No polling, no busy loop.
2. **Cron fires.** Adjutant injects `/orchestrate` into the tmux session.
3. **Orchestrate.** The `/orchestrate` skill runs: evaluates pipeline state, selects domains, invokes stage skills, reports results.
4. **Return to idle.** After orchestration completes, the coordinator returns to waiting.
5. **Monitor messages.** Between cycles, periodically check for direct messages:
   ```
   read_messages({ agentId: "incubator-coordinator", limit: 5 })
   ```
   This catches manual commands or status requests from the user.

### Complete Lifecycle

```
spawn
  |
  v
/coordinator-boot
  |-- Step 1: Assess pipeline state (read index + domains)
  |-- Step 2: Register schedules (create_schedule if needed)
  |-- Step 3: Report boot status (set_status, send_message, announce)
  |-- Step 4: Run initial /orchestrate cycle
  |
  v
idle (wait for cron)
  |
  v
cron fires --> /orchestrate --> idle
  |
  v
cron fires --> /orchestrate --> idle
  |
  v
...repeats indefinitely...
  |
  v
agent death
  |-- schedules auto-disable (adj-163 lifecycle cleanup)
  |
  v
respawn via spawn_worker
  |
  v
/coordinator-boot (recovery path)
  |-- Step 1: Rebuild index if needed, assess state
  |-- Step 2: Re-register schedules (old ones already disabled)
  |-- Step 3: Report recovery status
  |-- Step 4: Catch-up /orchestrate cycle
  |
  v
idle (loop continues)
```

## 5. Manual Commands

The user can send these commands to the coordinator at any time via the Adjutant chat or by typing directly into the coordinator's tmux session.

### Run Pipeline Immediately

```
/orchestrate
```

Triggers a full pipeline cycle without waiting for the next cron. Safe to run at any time — idempotent.

### Force a Specific Domain

```
/orchestrate --domain=healthcare
```

Bypasses domain rotation and forces the pipeline to process a specific domain. Useful for testing a newly added domain or re-processing one that had issues.

### Check Registered Schedules

```
list_schedules()
```

Shows all active schedules belonging to the coordinator. Useful to verify the cron is registered and see when the next fire time is.

### Pause the Pipeline

```
cancel_schedule({ scheduleId: "<id-from-list_schedules>" })
```

Cancels the cron schedule, pausing automated pipeline cycles. The coordinator stays alive but stops receiving automated `/orchestrate` prompts. Manual `/orchestrate` still works.

### Resume or Change Cadence

```
create_schedule({
  cron: "0 */12 * * *",
  reason: "Incubator pipeline cycle — run /orchestrate"
})
```

Registers a new schedule with a different cadence. Use after `cancel_schedule` to resume with a modified interval, or to add an additional schedule (e.g., more frequent during active development).

### Check Pipeline State

The coordinator can re-run Step 1 of the boot sequence at any time to produce a fresh status summary. Send it a message asking for status, and it should:

1. Run `scripts/build-index.sh` to refresh the index
2. Parse `knowledge/index.json`
3. Report the domain/artifact summary table
