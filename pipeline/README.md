# Incubator Pipeline

The Incubator pipeline moves business opportunities through five stages: **DISCOVER -> RESEARCH -> SYNTHESIZE -> SCORE -> WAREHOUSE**. Each stage is implemented as a Claude Code skill and can be invoked manually or triggered automatically through Adjutant's scheduling and event-watching infrastructure.

## Pipeline Overview

```
  DISCOVER          RESEARCH          SYNTHESIZE        SCORE           WAREHOUSE
  ┌──────────┐     ┌──────────┐     ┌──────────┐     ┌──────────┐     ┌──────────┐
  │ Scan for │     │ Deep     │     │ Generate │     │ Score &  │     │ Query,   │
  │ signals  │────>│ multi-dim│────>│ business │────>│ rank     │────>│ filter,  │
  │ across   │     │ research │     │ proposals│     │ proposals│     │ compare  │
  │ domains  │     │          │     │          │     │          │     │          │
  └──────────┘     └──────────┘     └──────────┘     └──────────┘     └──────────┘
       │                │                │                │
       ▼                ▼                ▼                ▼
  knowledge/       knowledge/       knowledge/       knowledge/
  signals/         research/        proposals/       scores/
  SIG-*.md         <domain>/*.md    PROP-*.md        SCORE-*.md
```

### Stage Transitions

Stages connect through data and quality gates:

1. **DISCOVER -> RESEARCH**: Fires when a domain accumulates at least 5 signals with an average confidence >= 0.5.
2. **RESEARCH -> SYNTHESIZE**: Fires when a domain has at least 3 research dossiers with average confidence >= 0.5.
3. **SYNTHESIZE -> SCORE**: Fires when a new proposal reaches `draft` status.
4. **SCORE -> WAREHOUSE**: Scored proposals are queryable via `/warehouse-query` (read-only, no trigger needed).

Quality gates at each stage prevent low-quality data from propagating downstream. See `stages.yaml` for the full gate definitions.

## Running Stages Manually

Each pipeline stage maps to a Claude Code skill. Invoke them directly:

### Discover signals in a new domain

```
/discover telemedicine
```

Scans sources (Reddit, HackerNews, ProductHunt, industry publications) for opportunity signals in the `telemedicine` domain. Outputs signal files to `knowledge/signals/`.

### Research a domain with strong signals

```
/research telemedicine
```

Conducts deep research across 7 dimensions: competitor analysis, market intelligence, social trends, open-source ecosystem, consumer demographics, regulatory landscape, and technology enablers. Outputs dossiers to `knowledge/research/telemedicine/`.

To research specific dimensions only:

```
/research telemedicine --dimensions competitor-analysis,market-intelligence
```

### Generate a proposal from research

```
/synthesize telemedicine
```

Reads all research dossiers for the domain and produces a structured business proposal covering product definition, revenue model, cost analysis, timeline, competitive positioning, risk assessment, and effort estimation. Outputs to `knowledge/proposals/`.

### Score and rank proposals

```
/score PROP-001
```

Evaluates a proposal across market viability, technical feasibility, revenue potential, effort to launch, competitive moat, and automation potential. Produces a recommendation of `pursue`, `hold`, or `discard`. Outputs to `knowledge/scores/`.

### Query the warehouse

```
/warehouse-query rank by overall_score desc
/warehouse-query filter automation_potential > 0.7
/warehouse-query compare PROP-001 PROP-003
```

Read-only queries against all scored proposals. Supports ranking, filtering, and side-by-side comparison.

## Setting Up Automated Discovery Sweeps

Automated sweeps use Adjutant's `create_schedule` MCP tool to run discovery on a rotating list of domains.

### Step 1: Configure the domain list

Create or edit `pipeline/domains.yaml` with the domains to monitor:

```yaml
domains:
  - telemedicine
  - creator-economy
  - edtech-micro-credentials
  - property-management-automation
  - direct-to-consumer-food
  - ai-developer-tools
```

### Step 2: Create the schedule

Use the Adjutant MCP tool to register a recurring sweep:

```
mcp__adjutant__create_schedule({
  name: "discovery-sweep",
  cron: "0 */6 * * *",
  action: "run_skill",
  skill: "/discover",
  config: {
    rotation: "round_robin",
    max_concurrent: 2,
    skip_if_recent_hours: 4
  }
})
```

This runs every 6 hours, picking the next domain(s) in the rotation and scanning for signals. Domains scanned within the last 4 hours are skipped.

### Step 3: Verify the schedule

```
mcp__adjutant__list_schedules()
```

### Managing schedules

```
mcp__adjutant__pause_schedule({ name: "discovery-sweep" })
mcp__adjutant__resume_schedule({ name: "discovery-sweep" })
mcp__adjutant__cancel_schedule({ name: "discovery-sweep" })
```

## Setting Up Event Watches

Event watches use Adjutant's `watch_for` MCP tool to trigger stage transitions when conditions are met.

### Auto-trigger research on signal density

```
mcp__adjutant__watch_for({
  name: "signal-density-threshold",
  condition: "signals_count(domain) >= 5 AND avg_confidence(domain) >= 0.5",
  action: "run_skill",
  skill: "/research",
  cooldown_hours: 24
})
```

When 5 or more signals with average confidence >= 0.5 exist for a domain, research kicks off automatically. The 24-hour cooldown prevents re-triggering for the same domain.

### Auto-synthesize on research completion

```
mcp__adjutant__watch_for({
  name: "research-complete",
  condition: "dossier_count(domain) >= 3 AND avg_confidence(domain) >= 0.5",
  action: "run_skill",
  skill: "/synthesize",
  cooldown_hours: 48
})
```

### Auto-score draft proposals

```
mcp__adjutant__watch_for({
  name: "proposal-ready",
  condition: "proposal_status(domain) == 'draft'",
  action: "run_skill",
  skill: "/score",
  cooldown_hours: 1
})
```

### Recycle low-scoring domains

```
mcp__adjutant__watch_for({
  name: "low-score-recycle",
  condition: "score(proposal_id) < 0.3 AND recommendation == 'discard'",
  action: "run_skill",
  skill: "/discover",
  cooldown_hours: 168
})
```

When a proposal scores below 0.3 and is marked `discard`, the pipeline feeds back to discovery, re-scanning the domain for fresher opportunities. The weekly cooldown prevents excessive re-scanning.

## Full Automation Setup (All Watches at Once)

To set up the complete automated pipeline, run these commands in sequence:

```bash
# 1. Schedule recurring discovery sweeps
mcp__adjutant__create_schedule({
  name: "discovery-sweep",
  cron: "0 */6 * * *",
  action: "run_skill",
  skill: "/discover",
  config: { rotation: "round_robin", max_concurrent: 2 }
})

# 2. Watch: signals -> research
mcp__adjutant__watch_for({
  name: "signal-density-threshold",
  condition: "signals_count(domain) >= 5 AND avg_confidence(domain) >= 0.5",
  action: "run_skill",
  skill: "/research",
  cooldown_hours: 24
})

# 3. Watch: research -> synthesize
mcp__adjutant__watch_for({
  name: "research-complete",
  condition: "dossier_count(domain) >= 3 AND avg_confidence(domain) >= 0.5",
  action: "run_skill",
  skill: "/synthesize",
  cooldown_hours: 48
})

# 4. Watch: synthesize -> score
mcp__adjutant__watch_for({
  name: "proposal-ready",
  condition: "proposal_status(domain) == 'draft'",
  action: "run_skill",
  skill: "/score",
  cooldown_hours: 1
})

# 5. Watch: low scores -> re-discover (feedback loop)
mcp__adjutant__watch_for({
  name: "low-score-recycle",
  condition: "score(proposal_id) < 0.3 AND recommendation == 'discard'",
  action: "run_skill",
  skill: "/discover",
  cooldown_hours: 168
})
```

## Configuration Files

| File | Purpose |
|------|---------|
| `pipeline/stages.yaml` | Stage definitions, inputs/outputs, quality gates, agent config |
| `pipeline/triggers.yaml` | Trigger definitions (cron schedules and event watches) |
| `pipeline/domains.yaml` | List of domains to monitor in automated sweeps |
| `pipeline/README.md` | This file |

## Data Flow

All pipeline artifacts are stored under `knowledge/`:

```
knowledge/
  signals/          # SIG-*.md   - Raw opportunity signals from discovery
  research/         # <domain>/  - Research dossiers organized by domain
    telemedicine/
    creator-economy/
    ...
  proposals/        # PROP-*.md  - Synthesized business proposals
  scores/           # SCORE-*.md - Scored and ranked proposals
```

Each file follows a structured frontmatter format defined in `stages.yaml` under `output_schema`. Downstream stages read upstream outputs as their input data.
