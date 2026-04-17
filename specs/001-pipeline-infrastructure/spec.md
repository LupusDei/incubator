# Feature Specification: Pipeline Infrastructure — Knowledge Layer & Stage Skills

**Feature Branch**: `001-pipeline-infrastructure`
**Created**: 2026-04-17
**Status**: Draft
**Proposal**: `a8261cb9-6202-4cba-911d-f6c81029454d`

## User Scenarios & Testing

### User Story 1 - Schema-Validated Knowledge Artifacts (Priority: P1)

As the Incubator system, I need standardized schemas for signals, research dossiers, and business proposals so that every artifact entering the knowledge base is structured, machine-queryable, and validated before storage.

**Why this priority**: Everything downstream depends on the contract. Without schemas, agents produce inconsistent output that can't be indexed, compared, or ranked.

**Independent Test**: Create a sample signal, dossier, and proposal using the schemas. Validate frontmatter fields parse correctly. Confirm invalid artifacts are rejected.

**Acceptance Scenarios**:

1. **Given** a signal schema exists, **When** an agent produces a signal file with all required frontmatter fields, **Then** the file passes validation and is accepted into `knowledge/signals/`
2. **Given** a signal schema exists, **When** an agent produces a signal file missing required fields, **Then** validation fails with a clear error identifying the missing fields
3. **Given** a research dossier schema exists, **When** a research agent completes a dimension, **Then** the dossier file contains structured findings with sources, confidence scores, and timestamps
4. **Given** a proposal schema exists, **When** a synthesizer agent generates a proposal, **Then** it contains all sections defined in the README (product def, revenue model, costs, timeline, risks, effort)

---

### User Story 2 - Queryable Knowledge Index (Priority: P1)

As any pipeline agent, I need a machine-queryable index of all knowledge artifacts so that I can find relevant research without scanning every file in the knowledge base.

**Why this priority**: Without an index, agents must glob/grep the entire knowledge directory on every query — this doesn't scale and produces inconsistent results.

**Independent Test**: Populate `knowledge/` with 5+ sample artifacts. Run the index builder. Query the index for artifacts by domain, type, confidence, and date range. Confirm results match expectations.

**Acceptance Scenarios**:

1. **Given** knowledge artifacts exist with frontmatter, **When** the index builder runs, **Then** `knowledge/index.json` contains an entry for every artifact with all frontmatter metadata
2. **Given** an index exists, **When** an agent queries for artifacts with `domain=healthcare` and `type=signal`, **Then** only matching artifacts are returned
3. **Given** a new artifact is written, **When** the index builder runs again, **Then** the new artifact appears in the index without duplicating existing entries

---

### User Story 3 - Pipeline Stage Skills (Priority: P1)

As a squad leader coordinating research, I need agent skills for each pipeline stage (discover, research, synthesize, score, warehouse-query) so that I can spawn specialized workers that produce schema-compliant output.

**Why this priority**: Skills are the executable units of the pipeline. Without them, the pipeline is a design doc, not a system.

**Independent Test**: Invoke each skill manually with sample input. Confirm it produces schema-valid output in the correct directory.

**Acceptance Scenarios**:

1. **Given** the discover skill exists, **When** invoked with a target domain, **Then** it produces signal files in `knowledge/signals/` that pass schema validation
2. **Given** the research skill exists, **When** invoked with a signal cluster, **Then** it spawns parallel dimension agents and produces dossiers in `knowledge/research/<domain>/`
3. **Given** the synthesize skill exists, **When** invoked with a domain that has completed research, **Then** it produces a business proposal in `knowledge/proposals/` that passes schema validation
4. **Given** the score skill exists, **When** invoked with a proposal, **Then** it creates an Adjutant proposal with scores and a file path reference to the incubator proposal
5. **Given** the warehouse-query skill exists, **When** invoked with a natural language query, **Then** it returns ranked results from the knowledge index

---

### User Story 4 - Pipeline Orchestration (Priority: P2)

As the system operator, I need pipeline orchestration config so that stage transitions can be triggered automatically (cron sweeps for discovery, threshold triggers for research, etc.).

**Why this priority**: The pipeline can run manually first (US1-3). Automation is a force multiplier but not a prerequisite.

**Independent Test**: Configure a discovery schedule. Confirm it fires on cron. Confirm a watch trigger fires when signal density crosses a threshold.

**Acceptance Scenarios**:

1. **Given** stages.yaml defines the pipeline stages, **When** the system reads it, **Then** each stage has defined inputs, outputs, agent config, and quality gates
2. **Given** triggers.yaml defines transition rules, **When** a signal density threshold is crossed, **Then** the system spawns a research epic for that domain
3. **Given** a discovery schedule is configured, **When** the cron fires, **Then** a discovery agent is spawned targeting the configured domains

---

### Edge Cases

- What happens when a signal file has valid frontmatter but empty body content? → Accept with a `confidence: 0` warning flag
- What happens when research produces contradictory findings across dimensions? → Both findings are stored; the synthesizer must address contradictions in the proposal's risk assessment
- What happens when the index builder encounters a corrupted/unparseable file? → Skip with warning logged, don't break the entire index
- What happens when a proposal references research that has been updated since synthesis? → Proposals include a `research_snapshot_date`; warehouse-query surfaces staleness

## Requirements

### Functional Requirements

- **FR-001**: System MUST validate all knowledge artifacts against their schema before accepting them into the knowledge base
- **FR-002**: System MUST maintain a machine-queryable JSON index of all knowledge artifacts
- **FR-003**: System MUST provide agent skills for each pipeline stage (discover, research, synthesize, score, warehouse-query)
- **FR-004**: System MUST support parallel execution of research agents across dimensions within a domain
- **FR-005**: System MUST create Adjutant proposals that reference incubator content by file path, not by embedding content
- **FR-006**: System MUST support cron-scheduled discovery sweeps and threshold-triggered research launches
- **FR-007**: System MUST store all domain knowledge in incubator's own directory structure, not in Adjutant memory

### Key Entities

- **Signal**: A raw opportunity observation with domain, source, confidence, and signal type
- **Research Dossier**: A deep-dive analysis of one dimension (market, competitors, regulatory, tech) within a domain
- **Proposal**: A complete business proposal synthesized from research dossiers
- **Knowledge Index**: A generated JSON manifest of all artifacts with queryable metadata

## Success Criteria

- **SC-001**: All three schemas defined and sample artifacts validate correctly
- **SC-002**: Index builder produces valid JSON from 10+ heterogeneous artifacts
- **SC-003**: Each pipeline skill can be invoked independently and produces schema-valid output
- **SC-004**: End-to-end pipeline test: discover signals → research domain → synthesize proposal → score → appears in warehouse query
- **SC-005**: No incubator domain knowledge stored in Adjutant memory — clean separation verified
