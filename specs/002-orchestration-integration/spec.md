# Incubator Orchestration — Adjutant Integration

## Overview

Wire the Incubator pipeline into Adjutant's coordination layer so a persistent coordinator agent can run the 5-stage pipeline (discover → research → synthesize → score → warehouse-query) autonomously on a cron schedule, with self-evaluating stage transitions and MCP-based progress reporting.

## User Stories

### US1: Autonomous Pipeline Execution (Priority: P1)

**As** the General,
**I want** the Incubator pipeline to run automatically on a schedule,
**so that** new business opportunities are continuously discovered, researched, and scored without manual invocation.

**Acceptance Criteria:**
- A persistent Incubator coordinator agent can be spawned via `spawn_worker`
- The coordinator registers cron schedules via `create_schedule` (default: every 6 hours)
- When a schedule fires, the coordinator evaluates pipeline state and runs the next appropriate stage
- Progress is reported via Adjutant MCP (`set_status`, `report_progress`, `announce`)
- If the coordinator dies, all schedules auto-disable (adj-163 behavior)

### US2: Domain Rotation (Priority: P1)

**As** the General,
**I want** to configure multiple domains for monitoring,
**so that** the pipeline rotates through them systematically rather than requiring manual domain selection.

**Acceptance Criteria:**
- `pipeline/domains.yaml` contains a list of active domains with priority and metadata
- Pipeline transition thresholds are configurable per-domain or globally
- The orchestrator picks the highest-priority domain that needs work on each cycle
- Recently-run domains are deprioritized (round-robin with priority weighting)
- Domain state (current stage, last run time) is tracked persistently

### US3: Condition-Based Stage Transitions (Priority: P1)

**As** the General,
**I want** the pipeline to automatically advance domains through stages when quality gates are met,
**so that** I don't have to manually trigger each stage.

**Acceptance Criteria:**
- Orchestrator reads `knowledge/index.json` to count artifacts per domain
- Transition thresholds from `pipeline/stages.yaml` are respected:
  - discover → research: 5+ signals, avg confidence >= 0.5
  - research → synthesize: 3+ dossiers, avg confidence >= 0.5
  - synthesize → score: proposal exists with status "draft"
- Failed stages are logged and the domain is skipped for that cycle
- Stage transitions are announced via MCP

### US4: Coordinator Recovery (Priority: P2)

**As** the General,
**I want** the coordinator to recover gracefully after restart,
**so that** pipeline progress is not lost.

**Acceptance Criteria:**
- On boot, coordinator reads `knowledge/index.json` and `pipeline/domains.yaml` to reconstruct state
- No separate state file needed — the knowledge artifacts ARE the state
- Coordinator re-registers schedules on boot (idempotent)
- Recovery is documented in the boot protocol skill

### US5: End-to-End Validation (Priority: P2)

**As** the General,
**I want** to validate the full pipeline works end-to-end on a real domain,
**so that** I have confidence the orchestration layer is correct before running it autonomously.

**Acceptance Criteria:**
- A test domain runs through all 4 active stages via `/orchestrate`
- All artifacts are validated against schemas
- Index is correctly updated after each stage
- Adjutant proposal is created and scored
- A smoke test script can verify pipeline state consistency

## Requirements

### Functional
- R1: Orchestrator skill reads `knowledge/index.json` and `pipeline/domains.yaml`
- R2: Orchestrator evaluates transition conditions from `pipeline/stages.yaml`
- R3: Orchestrator invokes the correct pipeline skill for each domain's next stage
- R4: Coordinator boot protocol registers cron schedules via `create_schedule`
- R5: Domain state is tracked via artifact presence in `knowledge/` (stateless coordinator)
- R6: Error handling — failed stages don't crash the orchestrator, domains are skipped

### Non-Functional
- NF1: Orchestrator cycle completes evaluation within 30 seconds (before invoking skills)
- NF2: No persistent state beyond `knowledge/` artifacts and `pipeline/domains.yaml`
- NF3: All MCP communication uses Adjutant tools (set_status, report_progress, announce)

## Success Criteria
- Coordinator can run unattended for 24+ hours
- At least one domain completes all 4 stages autonomously
- Pipeline state is reconstructable from artifacts alone (no hidden state)
