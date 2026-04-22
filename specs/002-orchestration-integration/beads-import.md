# Beads Import: incubator-002

## Root Epic

| Bead ID | Type | Title | Priority |
|---------|------|-------|----------|
| incubator-002 | epic | Incubator Orchestration — Adjutant Integration | P1 |

## Sub-Epics

| Bead ID | Type | Title | Parent |
|---------|------|-------|--------|
| incubator-002.1 | epic | Phase 1: Domain Configuration | incubator-002 |
| incubator-002.2 | epic | Phase 2: Orchestrator Skill | incubator-002 |
| incubator-002.3 | epic | Phase 3: Coordinator Boot Protocol | incubator-002 |
| incubator-002.4 | epic | Phase 4: End-to-End Integration Test | incubator-002 |

## Tasks

### Phase 1: Domain Configuration (incubator-002.1)

| Bead ID | T-ID | Type | Title | Parallel |
|---------|------|------|-------|----------|
| incubator-002.1.1 | T001 | task | Flesh out domains.yaml — domain list, priorities, thresholds | Yes |
| incubator-002.1.2 | T002 | task | Add domain state tracking fields | Yes |

### Phase 2: Orchestrator Skill (incubator-002.2)

| Bead ID | T-ID | Type | Title | Parallel |
|---------|------|------|-------|----------|
| incubator-002.2.1 | T003 | task | Create orchestrator skill — index parsing + domain state eval | No |
| incubator-002.2.2 | T004 | task | Add transition condition evaluation logic | No |
| incubator-002.2.3 | T005 | task | Add domain selection + round-robin logic | No |
| incubator-002.2.4 | T006 | task | Add skill invocation logic | No |
| incubator-002.2.5 | T007 | task | Add MCP reporting + error handling | No |
| incubator-002.2.6 | T008 | task | Add domains.yaml state update after cycle | No |

### Phase 3: Coordinator Boot Protocol (incubator-002.3)

| Bead ID | T-ID | Type | Title | Parallel |
|---------|------|------|-------|----------|
| incubator-002.3.1 | T009 | task | Create coordinator boot skill — spawn + schedule registration | No |
| incubator-002.3.2 | T010 | task | Add recovery protocol + orchestration loop | No |

### Phase 4: End-to-End Integration Test (incubator-002.4)

| Bead ID | T-ID | Type | Title | Parallel |
|---------|------|------|-------|----------|
| incubator-002.4.1 | T011 | task | Add test domain to domains.yaml | Yes |
| incubator-002.4.2 | T012 | task | Create smoke-test-pipeline.sh | No |
| incubator-002.4.3 | T013 | task | Run full pipeline E2E + document results | No |

## Dependencies

```
incubator-002 depends on incubator-002.1, .2, .3, .4
incubator-002.2 depends on incubator-002.1 (orchestrator reads domains.yaml)
incubator-002.3 depends on incubator-002.2 (boot protocol references orchestrator)
incubator-002.4 depends on incubator-002.2, incubator-002.3
```

## Cross-Phase Dependencies

```
incubator-002.2.1 depends on incubator-002.1.1 (needs domains.yaml structure)
incubator-002.3.1 depends on incubator-002.2.5 (needs complete orchestrator)
incubator-002.4.3 depends on incubator-002.3.2 (needs boot protocol for E2E)
```
