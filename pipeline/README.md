# Incubator Pipeline

The Incubator pipeline moves business opportunities through five stages: **DISCOVER -> RESEARCH -> SYNTHESIZE -> SCORE -> WAREHOUSE**. Each stage is implemented as a Claude Code skill and can be invoked manually or triggered automatically through Adjutant's scheduling and event-watching infrastructure.

## Pipeline Overview

```
  DISCOVER          RESEARCH          SYNTHESIZE        SCORE           WAREHOUSE
  ┌──────────┐     ┌──────────┐     ┌──────────┐     ┌──────────┐     ┌──────────┐
  │ Scan for │     │ Deep     │     │ Generate │     │ Score &  │     │ Query,   │
  │ signals  │────>│ multi-dim│────>│ business │────>│ evaluate │────>│ filter,  │
  │ across   │     │ research │     │ proposals│     │ proposals│     │ compare  │
  │ domains  │     │          │     │          │     │          │     │          │
  └──────────┘     └──────────┘     └──────────┘     └──────────┘     └──────────┘
       │                │                │                │
       ▼                ▼                ▼                ▼
  knowledge/       knowledge/       knowledge/       Updates proposal
  signals/         research/        proposals/       frontmatter +
  SIG-NNNN.md      <domain>/        <slug>.md        Adjutant proposal
                   <dimension>.md
```

### Stage Transitions

Stages connect through data and quality gates:

1. **DISCOVER -> RESEARCH**: Fires when a domain accumulates at least 5 signals with avg confidence >= 0.5.
2. **RESEARCH -> SYNTHESIZE**: Fires when a domain has at least 3 dossiers with avg confidence >= 0.5 (also the synthesize skill's hard gate: refuses if < 3 dossiers or avg confidence < 0.4).
3. **SYNTHESIZE -> SCORE**: Fires when a new proposal reaches `draft` status.
4. **SCORE -> WAREHOUSE**: Scored proposals are queryable via `/warehouse-query` (read-only, no trigger needed).

Quality gates at each stage prevent low-quality data from propagating downstream. See `stages.yaml` for the full gate definitions.

## Running Stages Manually

Each pipeline stage maps to a Claude Code skill. Invoke them directly:

### Discover signals in a new domain

```
/discover telemedicine
```

Scans sources (Reddit, HackerNews, Twitter/X, industry publications) for opportunity signals. Outputs signal files to `knowledge/signals/SIG-NNNN.md`.

### Research a domain with strong signals

```
/research telemedicine
```

Conducts deep research across 7 dimensions: `market_size`, `competitors`, `regulatory`, `tech_landscape`, `social_sentiment`, `demographics`, `supply_chain`. Spawns parallel agents — one per dimension. Outputs dossiers to `knowledge/research/telemedicine/`.

To research specific dimensions only:

```
/research telemedicine --dimensions market_size,competitors,regulatory
```

### Generate a proposal from research

```
/synthesize telemedicine
```

Reads all research dossiers for the domain and produces a structured business proposal. Requires at least 3 dossiers with avg confidence >= 0.4 (refuses otherwise). Outputs to `knowledge/proposals/<slug>.md`.

### Score and rank proposals

```
/score knowledge/proposals/freshstack.md
/score vertical-farming
```

Evaluates a proposal across 5 dimensions (market validation, feasibility, spec clarity, risk assessment, reviewer consensus). Creates a linked Adjutant proposal with scores. Updates the proposal's frontmatter: `status` → `scored`, adds `adjutant_proposal_id`.

### Query the warehouse

```
/warehouse-query show me all healthcare proposals
/warehouse-query proposals with SaaS revenue model sorted by feasibility
/warehouse-query compare all proposals
/warehouse-query what domains have the most research?
/warehouse-query stale signals that need refresh
```

Read-only natural language queries against `knowledge/index.json`. Supports filtering, sorting, aggregation, comparison, and pipeline health checks.

## Setting Up Automated Discovery Sweeps

Automated sweeps use Adjutant's `create_schedule` MCP tool to run discovery on a rotating list of domains.

### Step 1: Configure the domain list

Create `pipeline/domains.yaml` with the domains to monitor:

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

Use the Adjutant MCP tool:

```
mcp__adjutant__create_schedule({
  cron: "0 */6 * * *",
  reason: "Discovery sweep — rotate through domains in pipeline/domains.yaml, invoke /discover for each"
})
```

This runs every 6 hours. The orchestrating agent reads `pipeline/domains.yaml`, picks the next domain in rotation, and invokes `/discover <domain>`.

### Step 3: Verify the schedule

```
mcp__adjutant__list_schedules()
```

## Setting Up Event Watches

Event watches use Adjutant's `watch_for` MCP tool to trigger stage transitions when conditions are met.

> **Note**: Condition evaluation is not automatic. When the watched event fires, the orchestrating agent must read `knowledge/index.json` and evaluate the condition. The conditions below are pseudocode describing what to check.

### Auto-trigger research on signal density

```
mcp__adjutant__watch_for({
  event: "index.rebuilt",
  reason: "Check signal density — if domain has 5+ signals with avg confidence >= 0.5, spawn /research"
})
```

### Auto-synthesize on research completion

```
mcp__adjutant__watch_for({
  event: "index.rebuilt",
  reason: "Check research completeness — if domain has 3+ dossiers with avg confidence >= 0.5, spawn /synthesize"
})
```

### Auto-score draft proposals

```
mcp__adjutant__watch_for({
  event: "index.rebuilt",
  reason: "Check for new draft proposals — if found, invoke /score"
})
```

### Recycle low-scoring domains

```
mcp__adjutant__watch_for({
  event: "proposal.scored",
  reason: "Feedback loop — if scored proposal has all dimensions below 40, re-discover the domain for fresher signals"
})
```

## Configuration Files

| File | Purpose |
|------|---------|
| `pipeline/stages.yaml` | Stage definitions, inputs/outputs, quality gates, agent config |
| `pipeline/triggers.yaml` | Trigger definitions (cron schedules and event watches) |
| `pipeline/domains.yaml` | List of domains to monitor in automated sweeps (create this) |
| `pipeline/README.md` | This file |

## Data Flow

All pipeline artifacts are stored under `knowledge/`:

```
knowledge/
  signals/          # SIG-NNNN.md — Raw opportunity signals from discovery
  research/         # Organized by domain, one file per dimension
    telemedicine/
      market_size.md
      competitors.md
      regulatory.md
      ...
  proposals/        # <slug>.md — Synthesized business proposals
  samples/          # Example artifacts for reference
  index.json        # Machine-queryable manifest (rebuilt by scripts/build-index.sh)
```

Schemas defining artifact structure are in `schemas/`. Validation is via `scripts/validate-artifact.sh`.
