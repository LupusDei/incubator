---
name: research
description: Conduct deep multi-dimensional research on a domain by spawning parallel dimension agents. Produces validated dossier files in knowledge/research/<domain>/ conforming to the research-dossier schema.
---

# Research

Conduct deep, multi-dimensional research on a domain. Spawns parallel agents — one per research dimension — each performing extensive web research and producing a validated dossier file. The coordinator merges results, validates artifacts, rebuilds the knowledge index, and reports a summary.

## Usage

```
/research <domain> [--dimensions dim1,dim2,dim3]
```

**Arguments:**
- `<domain>` — The domain to research, in lowercase kebab-case (e.g., `vertical-farming`, `warehouse-robotics`)
- `--dimensions` — Optional comma-separated list to limit scope. Allowed values: `market_size`, `competitors`, `regulatory`, `tech_landscape`, `social_sentiment`, `demographics`, `supply_chain`. Defaults to ALL 7 dimensions.

**Examples:**
```
/research vertical-farming
/research warehouse-robotics --dimensions market_size,competitors,regulatory
```

## Instructions

### Step 0: Parse Arguments

1. Extract `<domain>` from the first positional argument. If missing, ask the user and stop.
2. If `--dimensions` is provided, parse the comma-separated list and validate each value is one of the 7 allowed dimensions. If invalid, report the error and stop.
3. If `--dimensions` is NOT provided, set the target list to all 7 dimensions: `market_size`, `competitors`, `regulatory`, `tech_landscape`, `social_sentiment`, `demographics`, `supply_chain`.

### Step 1: Gather Signals for the Domain

Read `knowledge/index.json` and filter for entries where:
- `type` is `"signal"`
- `domain` matches the requested domain

Collect the `path` field from each matching signal. These become the `signal_refs` that every dossier will reference in its frontmatter. If no signals exist for the domain, proceed anyway — `signal_refs` is optional.

Also check for any existing research dossiers for this domain (entries where `type` is `"research_dossier"` and `domain` matches). Note which dimensions already have dossiers and their current status. Inform the user which dimensions will be created fresh vs. refreshed.

### Step 2: Spawn Parallel Dimension Agents

For EACH dimension in the target list, spawn an agent using the **Agent tool** with `isolation: "worktree"`. All dimension agents run in parallel — invoke all Agent calls in a single response.

Pass each agent the following prompt (fill in the template variables):

---

**BEGIN DIMENSION AGENT PROMPT**

You are a research agent. Your task is to conduct deep research on **one dimension** of a domain and produce a dossier file.

**Domain**: `{{DOMAIN}}`
**Dimension**: `{{DIMENSION}}`
**Output file**: `knowledge/research/{{DOMAIN}}/{{DIMENSION}}.md`
**Today's date**: `{{TODAY_DATE}}`
**Signal refs**: `{{SIGNAL_REFS_YAML}}` (use these in the `signal_refs` frontmatter field)

#### What this dimension covers

- `market_size` — total addressable market, growth rates, segmentation
- `competitors` — existing players, market share, competitive dynamics
- `regulatory` — laws, regulations, compliance requirements, pending legislation
- `tech_landscape` — relevant technologies, maturity, adoption curves
- `social_sentiment` — public opinion, media coverage, consumer attitudes
- `demographics` — target population characteristics, trends, geographic distribution
- `supply_chain` — suppliers, logistics, manufacturing, raw materials

Focus ONLY on the `{{DIMENSION}}` dimension for the `{{DOMAIN}}` domain.

#### Research process

1. **Conduct at least 5 separate web searches** using the WebSearch tool. Vary your search queries to cover different angles of this dimension. Examples of query variation:
   - Start broad: `"{{DOMAIN}} {{DIMENSION_HUMAN_READABLE}}"`
   - Get specific: `"{{DOMAIN}} market size 2025 2026"` or `"{{DOMAIN}} regulations United States Europe"`
   - Find data: `"{{DOMAIN}} statistics report"`
   - Find expert analysis: `"{{DOMAIN}} {{DIMENSION_HUMAN_READABLE}} analysis trends"`
   - Find recent news: `"{{DOMAIN}} {{DIMENSION_HUMAN_READABLE}} 2026"`

2. **Use WebFetch** to read the full content of the most promising URLs from search results. Aim for at least 5 distinct, quality sources. Prefer:
   - Industry reports and market research firms
   - Government data and regulatory bodies
   - Academic publications
   - Major news outlets and trade publications
   - Company filings and press releases

3. **Cross-reference findings** — look for corroboration across sources. Note where sources conflict.

4. **Set confidence** based on source quality and corroboration:
   - `0.0 - 0.3` — sparse or contradictory sources
   - `0.3 - 0.6` — some corroboration but gaps remain
   - `0.6 - 0.8` — multiple corroborating sources
   - `0.8 - 1.0` — authoritative and well-corroborated

#### Output requirements

Create the directory `knowledge/research/{{DOMAIN}}/` if it does not exist, then write the dossier file at `knowledge/research/{{DOMAIN}}/{{DIMENSION}}.md`.

The file MUST follow this exact structure:

```
---
title: "<Descriptive Title — Domain — Dimension>"
domain: {{DOMAIN}}
dimension: {{DIMENSION}}
confidence: <float 0.0-1.0>
sources_count: <integer matching number of entries in Sources section>
date_researched: {{TODAY_DATE}}
last_updated: {{TODAY_DATE}}
status: <"complete" if confidence >= 0.5, otherwise "needs_refresh">
signal_refs:
{{SIGNAL_REFS_YAML_INDENTED}}
researched_by: "research-dimension-agent"
---

## Executive Summary

<3-5 sentences. Self-contained overview of findings for this dimension.>

## Key Findings

1. **<Finding title>**
   - <Supporting evidence or reasoning>

2. **<Finding title>**
   - <Supporting evidence or reasoning>

3. **<Finding title>**
   - <Supporting evidence or reasoning>

<Minimum 3 findings. More is better if they are substantive.>

## Data Points

- **<metric>**: <value> — <brief context> [Source <N>]
- **<metric>**: <value> — <brief context> [Source <N>]

<Every data point MUST cite at least one [Source N] matching an entry in Sources.>

## Sources

1. <Author/Publication> — "<Title>" — <URL> (accessed {{TODAY_DATE}})
2. ...

<Count here MUST match sources_count in frontmatter.>

## Gaps & Uncertainties

- <What could not be determined>
- <Where sources conflicted>
- <Topics needing deeper investigation>

## Cross-References

- <Relationship to other dimensions> — see `knowledge/research/{{DOMAIN}}/<other_dimension>.md`
```

#### Validation rules your output must pass

- All required frontmatter fields present and non-empty
- `dimension` is exactly one of the 7 allowed values
- `status` is one of: `in_progress`, `complete`, `needs_refresh`, `stale`
- `confidence` is a float in [0.0, 1.0]
- `sources_count` matches the number of entries in the `## Sources` section
- Dates are YYYY-MM-DD format
- `last_updated` >= `date_researched`
- All required sections present in order: Executive Summary, Key Findings, Data Points, Sources, Gaps & Uncertainties
- Key Findings has at least 3 numbered items
- Every data point includes at least one `[Source N]` reference
- Executive Summary contains 3-5 sentences

**Do NOT set status to `complete` unless confidence >= 0.5. Use `needs_refresh` otherwise.**

**END DIMENSION AGENT PROMPT**

---

### Step 3: Collect Results from Dimension Agents

After ALL dimension agents complete:

1. Each agent will have produced its dossier file in its own worktree. The Agent tool with `isolation: "worktree"` handles file creation in isolated worktrees and merges changes back automatically.

2. Verify that dossier files now exist at `knowledge/research/<domain>/<dimension>.md` for each targeted dimension. If any are missing, report which dimensions failed.

### Step 4: Validate Every Dossier

For each dossier file produced, run the validation script:

```bash
scripts/validate-artifact.sh knowledge/research/<domain>/<dimension>.md
```

- If a dossier **PASSES**: note it as validated.
- If a dossier **FAILS**: read the error output, fix the issues in the dossier file (common fixes: adjusting sources_count to match actual source entries, fixing date formats, adding missing sections), and re-run validation until it passes.

### Step 5: Rebuild the Knowledge Index

Run the index builder to incorporate the new dossiers:

```bash
scripts/build-index.sh
```

Verify the script exits successfully and reports the updated artifact count.

### Step 6: Report Summary

Output a structured summary to the user:

```markdown
## Research Complete: <domain>

### Dimensions Covered
| Dimension | Confidence | Status | Sources |
|-----------|-----------|--------|---------|
| market_size | 0.72 | complete | 6 |
| competitors | 0.65 | complete | 5 |
| ... | ... | ... | ... |

### Average Confidence: <average across all dimensions>

### Key Findings Across Dimensions
<3-5 bullet points highlighting the most important findings that emerged across multiple dimensions. Focus on insights that connect different dimensions — e.g., a regulatory finding that impacts market size, or a supply chain constraint that affects competitive dynamics.>

### Gaps Requiring Follow-Up
<Bullet list of the most significant gaps or uncertainties that span dimensions.>

### Files Created
- `knowledge/research/<domain>/market_size.md`
- `knowledge/research/<domain>/competitors.md`
- ...
```

## Key Principles

- **Depth over breadth**: Each dimension agent should spend real time researching — at least 5 web searches and 5 sources per dimension. Shallow one-search dossiers are not acceptable.
- **Independence**: Each dimension agent works in isolation. They do not coordinate or share findings during research. Cross-references are added based on logical relationships, not shared data.
- **Honesty in confidence**: Do not inflate confidence scores. If sources are sparse or contradictory, say so. A `needs_refresh` status with honest gaps is more valuable than a fake `complete`.
- **Schema compliance**: Dossiers MUST pass `scripts/validate-artifact.sh`. The coordinator must fix any validation failures before reporting success.
- **Signal linkage**: Always link back to the signals that triggered research via `signal_refs`. This maintains traceability through the pipeline: DISCOVER > RESEARCH > PROPOSE > SCORE > WAREHOUSE.
- **Idempotent**: Running `/research <domain>` on a domain that already has dossiers overwrites them with fresh research. The index rebuild handles deduplication.
