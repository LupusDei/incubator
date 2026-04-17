# Pipeline Infrastructure - Beads

**Feature**: 001-pipeline-infrastructure
**Generated**: 2026-04-17
**Source**: specs/001-pipeline-infrastructure/tasks.md

## Root Epic

- **ID**: incubator-001
- **Title**: Pipeline Infrastructure — Knowledge Layer & Stage Skills
- **Type**: epic
- **Priority**: 1
- **Description**: Build the Incubator knowledge layer (schemas, index, directory structure) and pipeline stage skills (discover, research, synthesize, score, warehouse-query) with orchestration config. All domain knowledge lives in incubator's file system; Adjutant is used only for coordination.

## Epics

### Phase 1 — Schemas & Directory Structure
- **ID**: incubator-001.1
- **Type**: epic
- **Priority**: 1
- **Tasks**: 5

### Phase 2 — Knowledge Index System
- **ID**: incubator-001.2
- **Type**: epic
- **Priority**: 1
- **Blocks**: Phase 3 (Skills)
- **Tasks**: 3

### Phase 3 — Pipeline Skills (MVP)
- **ID**: incubator-001.3
- **Type**: epic
- **Priority**: 1
- **MVP**: true
- **Tasks**: 5

### Phase 4 — Orchestration & Automation
- **ID**: incubator-001.4
- **Type**: epic
- **Priority**: 2
- **Depends**: Phase 3
- **Tasks**: 3

## Tasks

### Phase 1 — Schemas & Directory Structure

| T-ID | Title | Path | Bead |
|------|-------|------|------|
| T001 | Define signal schema | `schemas/signal.schema.md` | incubator-001.1.1 |
| T002 | Define research dossier schema | `schemas/research-dossier.schema.md` | incubator-001.1.2 |
| T003 | Define proposal schema | `schemas/proposal.schema.md` | incubator-001.1.3 |
| T004 | Create knowledge directory scaffold | `knowledge/` | incubator-001.1.4 |
| T005 | Create sample validation artifacts | `knowledge/samples/` | incubator-001.1.5 |

### Phase 2 — Knowledge Index System

| T-ID | Title | Path | Bead |
|------|-------|------|------|
| T006 | Build index generator script | `scripts/build-index.sh` | incubator-001.2.1 |
| T007 | Define index entry schema | `schemas/index-entry.schema.md` | incubator-001.2.2 |
| T008 | Create artifact validation utility | `scripts/validate-artifact.sh` | incubator-001.2.3 |

### Phase 3 — Pipeline Skills (MVP)

| T-ID | Title | Path | Bead |
|------|-------|------|------|
| T009 | Create discover skill | `.claude/skills/discover/SKILL.md` | incubator-001.3.1 |
| T010 | Create research skill | `.claude/skills/research/SKILL.md` | incubator-001.3.2 |
| T011 | Create synthesize skill | `.claude/skills/synthesize/SKILL.md` | incubator-001.3.3 |
| T012 | Create score skill | `.claude/skills/score/SKILL.md` | incubator-001.3.4 |
| T013 | Create warehouse-query skill | `.claude/skills/warehouse-query/SKILL.md` | incubator-001.3.5 |

### Phase 4 — Orchestration & Automation

| T-ID | Title | Path | Bead |
|------|-------|------|------|
| T014 | Define pipeline stage config | `pipeline/stages.yaml` | incubator-001.4.1 |
| T015 | Define trigger rules | `pipeline/triggers.yaml` | incubator-001.4.2 |
| T016 | Wire Adjutant discovery schedule | `pipeline/README.md` | incubator-001.4.3 |

## Summary

| Phase | Tasks | Priority | Bead |
|-------|-------|----------|------|
| 1: Schemas & Structure | 5 | 1 | incubator-001.1 |
| 2: Index System | 3 | 1 | incubator-001.2 |
| 3: Skills (MVP) | 5 | 1 | incubator-001.3 |
| 4: Orchestration | 3 | 2 | incubator-001.4 |
| **Total** | **16** | | |

## Dependency Graph

```
Phase 1: Schemas (incubator-001.1)
    |
Phase 2: Index (incubator-001.2) --blocks--> Phase 3
    |
Phase 3: Skills (incubator-001.3, MVP)
    |
Phase 4: Orchestration (incubator-001.4)
```

Within Phase 1: T001-T004 parallel, T005 depends on T001-T003
Within Phase 3: T009,T010 parallel; T011 depends on T010; T012 depends on T011
Within Phase 4: T014,T015 parallel

## Improvements

Improvements (Level 4: incubator-001.N.M.P) are NOT pre-planned here. They are created
during implementation when bugs, refactors, or extra tests are discovered.
