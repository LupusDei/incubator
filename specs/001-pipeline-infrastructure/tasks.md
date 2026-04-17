# Tasks: Pipeline Infrastructure

**Input**: Design documents from `/specs/001-pipeline-infrastructure/`
**Epic**: `bd-001`

## Format: `[ID] [P?] [Story] Description`

- **T-IDs** (T001, T002): Sequential authoring IDs for this document
- **Bead IDs** (bd-001.N.M): Assigned in beads-import.md after bead creation
- **[P]**: Can run in parallel (different files, no deps)
- **[Story]**: User story label (US1, US2, etc.)

## Phase 1: Schemas & Directory Structure

**Purpose**: Define the knowledge artifact contracts and create the file system scaffold

- [ ] T001 [P] [US1] Define signal schema with required frontmatter fields (domain, source, confidence, signal_type, date_observed, status) and body structure in `schemas/signal.schema.md`
- [ ] T002 [P] [US1] Define research dossier schema with required frontmatter fields (domain, dimension, confidence, sources_count, last_updated, status) and body structure in `schemas/research-dossier.schema.md`
- [ ] T003 [P] [US1] Define proposal schema with required frontmatter fields (domain, revenue_model, effort_level, capital_required, feasibility_score, status, research_snapshot_date) and body sections matching README spec in `schemas/proposal.schema.md`
- [ ] T004 [P] [US1] Create knowledge directory scaffold: `knowledge/signals/`, `knowledge/research/`, `knowledge/proposals/` with .gitkeep files
- [ ] T005 [US1] Create sample artifacts (1 signal, 1 dossier, 1 proposal) that validate against their schemas in `knowledge/samples/`

**Checkpoint**: Schemas defined, directory structure exists, sample artifacts validate

---

## Phase 2: Knowledge Index System

**Purpose**: Build the queryable index so agents can find relevant artifacts

- [ ] T006 [US2] Build index generator script that scans `knowledge/` recursively, parses YAML frontmatter from all .md files, and outputs `knowledge/index.json` in `scripts/build-index.sh`
- [ ] T007 [US2] Define index.json schema: array of objects with fields (path, type, domain, confidence, date, status, title, plus type-specific fields) in `schemas/index-entry.schema.md`
- [ ] T008 [US2] Create a validation utility that checks an artifact's frontmatter against its schema in `scripts/validate-artifact.sh`

**Checkpoint**: Index builds from sample artifacts, validation catches invalid artifacts

---

## Phase 3: Pipeline Skills — Core (MVP)

**Goal**: Agent skills for each pipeline stage that produce schema-compliant output
**Independent Test**: Invoke each skill manually with sample input

- [ ] T009 [US3] Create discover skill — scans web sources for opportunity signals in a target domain, produces schema-valid signal files, runs index builder after writing in `.claude/skills/discover/SKILL.md`
- [ ] T010 [US3] Create research skill — takes a domain with signal cluster, spawns parallel agents per research dimension (market, competitors, regulatory, tech, social), produces dossiers in `.claude/skills/research/SKILL.md`
- [ ] T011 [US3] Create synthesize skill — reads all research dossiers for a domain, generates a business proposal with all README-specified sections in `.claude/skills/synthesize/SKILL.md`
- [ ] T012 [US3] Create score skill — evaluates a proposal on standardized dimensions, creates Adjutant proposal with scores and file path reference in `.claude/skills/score/SKILL.md`
- [ ] T013 [US3] Create warehouse-query skill — accepts natural language queries, searches index.json, returns ranked results with summaries in `.claude/skills/warehouse-query/SKILL.md`

**Checkpoint**: Each skill can run independently, produces schema-valid output

---

## Phase 4: Orchestration & Automation

**Goal**: Automate pipeline stage transitions
**Independent Test**: Configure and trigger a discovery schedule

- [ ] T014 [P] [US4] Define pipeline stage config with inputs, outputs, agent config, and quality gates per stage in `pipeline/stages.yaml`
- [ ] T015 [P] [US4] Define trigger rules: cron schedules for discovery, signal density thresholds for research, research completion triggers for synthesis in `pipeline/triggers.yaml`
- [ ] T016 [US4] Wire Adjutant schedule for autonomous discovery sweeps using `create_schedule` and document the schedule config in `pipeline/README.md`

**Checkpoint**: Automated discovery sweep fires on cron, produces signals

---

## Dependencies

- Phase 1 (Schemas) blocks Phase 2 (Index) — index needs to know what fields to extract
- Phase 2 (Index) blocks Phase 3 (Skills) — skills use the index to find relevant artifacts
- Phase 3 (Skills) blocks Phase 4 (Orchestration) — can't automate skills that don't exist
- Within Phase 1: T001-T004 parallel, T005 depends on T001-T003
- Within Phase 3: T009-T010 can start in parallel; T011 depends on T010; T012 depends on T011; T013 depends on T006

## Parallel Opportunities

- T001, T002, T003, T004 all parallel within Phase 1
- T014, T015 parallel within Phase 4
- Once Phase 2 is done, discover (T009) and research (T010) skills can be built in parallel
