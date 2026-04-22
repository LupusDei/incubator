# Tasks: Incubator Orchestration — Adjutant Integration

## Phase 1: Domain Configuration

- [ ] T001 [P] [US2] Flesh out pipeline/domains.yaml with active domain list, priority weights, and global transition thresholds in pipeline/domains.yaml
- [ ] T002 [P] [US2] Add per-domain state tracking fields (current_stage, last_run, run_count, enabled) to pipeline/domains.yaml

## Phase 2: Orchestrator Skill

- [ ] T003 [US1,US3] Create orchestrator skill skeleton with index.json parsing and domain state evaluation in .claude/skills/orchestrate/SKILL.md
- [ ] T004 [US3] Add transition condition evaluation — read thresholds from stages.yaml, count artifacts per domain from index.json in .claude/skills/orchestrate/SKILL.md
- [ ] T005 [US1,US2] Add domain selection logic — pick highest-priority domain needing work, round-robin deprioritization in .claude/skills/orchestrate/SKILL.md
- [ ] T006 [US1] Add skill invocation section — invoke /discover, /research, /synthesize, or /score based on evaluated next stage in .claude/skills/orchestrate/SKILL.md
- [ ] T007 [US1] Add MCP progress reporting (set_status, report_progress, announce) and error handling (skip domain on failure) in .claude/skills/orchestrate/SKILL.md
- [ ] T008 [US2] Add domains.yaml state update — write last_run timestamp and current_stage after each cycle in .claude/skills/orchestrate/SKILL.md

## Phase 3: Coordinator Boot Protocol

- [ ] T009 [US1,US4] Create coordinator boot skill — spawn_worker docs, pipeline state assessment, schedule registration via create_schedule in .claude/skills/coordinator-boot/SKILL.md
- [ ] T010 [US4] Add recovery protocol — state reconstruction from artifacts, idempotent schedule re-registration, orchestration loop in .claude/skills/coordinator-boot/SKILL.md

## Phase 4: End-to-End Integration Test

- [ ] T011 [P] [US5] Add test domain entry (e.g., "healthcare") to pipeline/domains.yaml with enabled: true
- [ ] T012 [US5] Create scripts/smoke-test-pipeline.sh — validate index.json consistency, check artifact schema compliance, verify domain state in scripts/smoke-test-pipeline.sh
- [ ] T013 [US5] Run full pipeline on test domain via /orchestrate, document results in specs/002-orchestration-integration/test-results.md
