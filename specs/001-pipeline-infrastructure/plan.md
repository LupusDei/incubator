# Implementation Plan: Pipeline Infrastructure

**Branch**: `001-pipeline-infrastructure` | **Date**: 2026-04-17
**Epic**: `bd-001` | **Priority**: P1

## Summary

Build the Incubator knowledge layer and pipeline stage skills. Schemas define the contract for all knowledge artifacts (signals, dossiers, proposals). An index builder makes them queryable. Five agent skills implement the pipeline stages. Orchestration config enables automation. All domain knowledge lives in incubator's own file system — Adjutant is used only for coordination.

## Bead Map

- `incubator-001` - Root: Pipeline Infrastructure — Knowledge Layer & Stage Skills
  - `incubator-001.1` - Schemas & Directory Structure
    - `incubator-001.1.1` - Define signal schema
    - `incubator-001.1.2` - Define research dossier schema
    - `incubator-001.1.3` - Define proposal schema
    - `incubator-001.1.4` - Create knowledge directory scaffold
    - `incubator-001.1.5` - Create sample validation artifacts (blocked by .1.1, .1.2, .1.3)
  - `incubator-001.2` - Knowledge Index System (blocked by .1)
    - `incubator-001.2.1` - Build index generator script
    - `incubator-001.2.2` - Define index entry schema
    - `incubator-001.2.3` - Create artifact validation utility
  - `incubator-001.3` - Pipeline Skills — Core MVP (blocked by .2)
    - `incubator-001.3.1` - Create discover skill
    - `incubator-001.3.2` - Create research skill
    - `incubator-001.3.3` - Create synthesize skill (blocked by .3.2)
    - `incubator-001.3.4` - Create score skill (blocked by .3.3)
    - `incubator-001.3.5` - Create warehouse-query skill (blocked by .2.1)
  - `incubator-001.4` - Orchestration & Automation (blocked by .3)
    - `incubator-001.4.1` - Define pipeline stage config
    - `incubator-001.4.2` - Define trigger rules
    - `incubator-001.4.3` - Wire Adjutant discovery schedule

## Technical Context

**Stack**: Markdown with YAML frontmatter, JSON index, shell/Node utilities, Claude Code skills
**Storage**: File-based, git-tracked (`knowledge/` directory)
**Testing**: Manual validation via sample artifacts; schema validation utility
**Constraints**: No external databases; all knowledge must be portable via git clone; Adjutant memory must not contain incubator domain knowledge

## Architecture Decision

File-based markdown with YAML frontmatter over a database because:
1. Git gives us versioning, diffing, and collaboration for free
2. Agents already read/write markdown natively — no serialization layer needed
3. The knowledge base is portable — `git clone` gets you everything
4. Frontmatter is both human-readable and machine-parseable

JSON index over full-text search because:
1. Agents need to filter by structured metadata (domain, type, confidence, date)
2. Index is cheap to rebuild — just parse frontmatter from all files
3. Avoids dependency on search infrastructure

Skills over hardcoded scripts because:
1. Skills are the native Claude Code extension mechanism
2. They can be invoked by any agent via the Skill tool
3. They carry their own instructions — agents don't need to know pipeline internals

## Files Changed

| File | Change |
|------|--------|
| `schemas/signal.schema.md` | New — signal artifact schema |
| `schemas/research-dossier.schema.md` | New — research dossier schema |
| `schemas/proposal.schema.md` | New — business proposal schema |
| `knowledge/signals/.gitkeep` | New — directory scaffold |
| `knowledge/research/.gitkeep` | New — directory scaffold |
| `knowledge/proposals/.gitkeep` | New — directory scaffold |
| `knowledge/index.json` | New — generated manifest |
| `scripts/build-index.sh` | New — index builder utility |
| `.claude/skills/discover/SKILL.md` | New — discovery stage skill |
| `.claude/skills/research/SKILL.md` | New — research stage skill |
| `.claude/skills/synthesize/SKILL.md` | New — synthesis stage skill |
| `.claude/skills/score/SKILL.md` | New — scoring stage skill |
| `.claude/skills/warehouse-query/SKILL.md` | New — warehouse query skill |
| `pipeline/stages.yaml` | New — stage definitions |
| `pipeline/triggers.yaml` | New — transition rules |

## Phase 1: Schemas & Directory Structure

Create the three schema definitions and the knowledge directory scaffold. Schemas are markdown files that define required frontmatter fields, field types, allowed values, and body structure. This is the contract that all downstream work depends on.

Tasks can run in parallel — each schema is independent.

## Phase 2: Knowledge Index System

Build the index generator utility that scans `knowledge/` for artifacts, parses their YAML frontmatter, and produces `knowledge/index.json`. This is the query layer that all skills use to find relevant research.

Depends on Phase 1 (needs schemas to know what fields to index).

## Phase 3: Pipeline Skills — Core (MVP)

Build the five pipeline stage skills. Each skill is a `.claude/skills/<name>/SKILL.md` file that defines agent behavior, expected inputs/outputs, and schema validation requirements.

The discover and research skills are the MVP — they're what you need to actually start producing knowledge. Synthesize, score, and warehouse-query complete the pipeline but can be added incrementally.

Depends on Phase 2 (skills use the index).

## Phase 4: Orchestration & Automation

Define pipeline stage config (`stages.yaml`) and trigger rules (`triggers.yaml`). Wire Adjutant schedules for autonomous discovery sweeps and watches for stage transitions.

Depends on Phase 3 (needs skills to exist before automating them).

## Parallel Execution

- Phase 1: All three schemas + directory scaffold can be created in parallel
- Phase 3: discover and research skills can be built in parallel; synthesize, score, and warehouse-query can be built in parallel after those
- Phase 4: stages.yaml and triggers.yaml can be written in parallel

## Verification Steps

- [ ] Sample signal, dossier, and proposal files validate against their schemas
- [ ] `scripts/build-index.sh` produces valid JSON from sample artifacts
- [ ] Each skill can be invoked manually and produces schema-valid output
- [ ] End-to-end: discover → research → synthesize → score → warehouse-query returns the proposal
- [ ] No incubator content in Adjutant memory — `query_memories` returns nothing domain-specific
