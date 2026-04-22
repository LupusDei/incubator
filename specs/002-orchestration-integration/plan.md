# Implementation Plan: Incubator Orchestration — Adjutant Integration

## Architecture Decisions

### AD1: Stateless Coordinator
The coordinator derives all pipeline state from `knowledge/index.json` — no separate state database. This means:
- Recovery is free (just re-read the index)
- No state synchronization problems
- The knowledge artifacts ARE the source of truth

### AD2: Agent Self-Evaluation for Transitions
Rather than building an event-driven transition engine, the coordinator evaluates conditions on each cycle:
1. Read `knowledge/index.json`
2. Group artifacts by domain
3. For each domain, count artifacts by type and check thresholds from `stages.yaml`
4. Pick the highest-priority domain that needs work
5. Invoke the appropriate skill

This is simpler than EventBus integration and equally correct — the coordinator runs on a schedule anyway.

### AD3: Domain State in domains.yaml
Track `last_run` and `current_stage` directly in `pipeline/domains.yaml`. The orchestrator updates this file after each cycle. This provides:
- Human-readable pipeline state
- Git-trackable state changes
- Simple rotation logic (sort by last_run ascending)

### AD4: Schedule Registration on Boot
The coordinator registers its own schedules via `create_schedule` MCP tool on every boot. This is idempotent — if schedules already exist, it's a no-op (or recreate after death cleanup).

## Phases

### Phase 1: Domain Configuration (Sub-Epic .1)
**Tracks:** Config only, no code
**Files:**
- `pipeline/domains.yaml` — flesh out with real structure
- `pipeline/stages.yaml` — already exists, verify transition thresholds are parseable

### Phase 2: Orchestrator Skill (Sub-Epic .2)
**Tracks:** Core pipeline brain
**Files:**
- `.claude/skills/orchestrate/SKILL.md` — the orchestrator skill
**Dependencies:** Phase 1 (needs domains.yaml structure)

The skill must:
1. Read and parse `knowledge/index.json`
2. Read and parse `pipeline/domains.yaml`
3. Read transition thresholds from `pipeline/stages.yaml`
4. Evaluate each domain's pipeline state
5. Select next domain + stage
6. Invoke the appropriate skill
7. Update `pipeline/domains.yaml` with last_run timestamp
8. Report via MCP

### Phase 3: Coordinator Boot Protocol (Sub-Epic .3)
**Tracks:** Agent lifecycle
**Files:**
- `.claude/skills/coordinator-boot/SKILL.md` — boot + schedule registration
**Dependencies:** Phase 2 (references orchestrator skill)

The boot skill must:
1. Document spawn_worker invocation
2. Read pipeline state on boot
3. Register cron schedules via create_schedule
4. Enter orchestration loop
5. Include recovery protocol

### Phase 4: End-to-End Integration Test (Sub-Epic .4)
**Tracks:** Validation
**Files:**
- `scripts/smoke-test-pipeline.sh` — automated state consistency checker
- `pipeline/domains.yaml` — add test domain entry
**Dependencies:** Phase 2, Phase 3

## Parallel Opportunities
- Phase 1 has no dependencies — can start immediately
- Phase 2 depends on Phase 1 but is the critical path
- Phase 3 depends on Phase 2 (references the orchestrator)
- Phase 4 depends on Phase 2 + Phase 3

Parallelism: Phase 1 can run while Phase 2 is planned. Phase 3 and Phase 4 are sequential after Phase 2.

## Bead Map

- `incubator-002` — Root epic: Incubator Orchestration — Adjutant Integration
  - `incubator-002.1` — Phase 1: Domain Configuration
    - `incubator-002.1.1` — Flesh out pipeline/domains.yaml with domain list, metadata, and thresholds
    - `incubator-002.1.2` — Add domain state tracking fields (current_stage, last_run, run_count)
  - `incubator-002.2` — Phase 2: Orchestrator Skill
    - `incubator-002.2.1` — Create .claude/skills/orchestrate/SKILL.md — index parsing and domain state evaluation
    - `incubator-002.2.2` — Add transition condition evaluation logic (thresholds from stages.yaml)
    - `incubator-002.2.3` — Add domain selection and skill invocation logic
    - `incubator-002.2.4` — Add MCP progress reporting and error handling
    - `incubator-002.2.5` — Add domains.yaml state update after each cycle
  - `incubator-002.3` — Phase 3: Coordinator Boot Protocol
    - `incubator-002.3.1` — Create .claude/skills/coordinator-boot/SKILL.md — spawn and schedule registration
    - `incubator-002.3.2` — Add recovery protocol and orchestration loop documentation
  - `incubator-002.4` — Phase 4: End-to-End Integration Test
    - `incubator-002.4.1` — Add test domain to pipeline/domains.yaml
    - `incubator-002.4.2` — Create scripts/smoke-test-pipeline.sh — state consistency validation
    - `incubator-002.4.3` — Run full pipeline on test domain and document results
