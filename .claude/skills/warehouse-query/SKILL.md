---
name: warehouse-query
description: Query the knowledge warehouse with natural language. Filters, sorts, aggregates, and summarizes signals, research dossiers, and proposals from knowledge/index.json.
---

# Warehouse Query

Query the Incubator knowledge warehouse using natural language. Reads the artifact index, interprets the query intent, applies structured filters, reads matching artifact files for summaries, and presents results in a concise, actionable format.

## Usage

```
/warehouse-query <natural language query>
```

**Examples:**
- `/warehouse-query show me all healthcare proposals`
- `/warehouse-query what signals have confidence above 0.7?`
- `/warehouse-query proposals with SaaS revenue model sorted by feasibility`
- `/warehouse-query compare all proposals`
- `/warehouse-query what domains have the most research?`
- `/warehouse-query stale signals that need refresh`

## Instructions

### Step 1: Load the Index

Read `knowledge/index.json` to load the full artifact inventory.

```bash
cat knowledge/index.json
```

If the file is empty, missing, or contains an empty array `[]`, respond with:

> **No artifacts found.** The knowledge warehouse is empty. Run `/discover <domain>` to start scanning for opportunities.

Then stop — do not proceed further.

### Step 2: Interpret the Query

Parse the user's natural language query and map it to one or more structured filters. The query may combine multiple filter types.

#### Filter Dimensions

| Dimension | Index Field | Examples |
|-----------|------------|---------|
| Artifact type | `type` | "signals", "proposals", "research dossiers", "all research" |
| Domain | `domain` | "healthcare", "vertical-farming", "fintech" |
| Confidence | `confidence` | "above 0.7", "high confidence", "low confidence" |
| Status | `status` | "draft", "validated", "stale", "complete", "raw" |
| Signal type | `signal_type` | "pain points", "trends", "market gaps", "tech enablers" |
| Research dimension | `dimension` | "market size", "competitors", "regulatory" |
| Revenue model | `revenue_model` | "SaaS", "marketplace", "subscription", "licensing" |
| Effort level | `effort_level` | "low effort", "solo weekend", "small team" |
| Date | `date` | "recent", "last week", "before March", "oldest" |
| Tags | `tags` | "ai", "b2b", "proptech" |

#### Query Intent Classification

Classify the query into one of these intent categories:

1. **Filter** — user wants a subset of artifacts matching criteria
   - "show me all healthcare proposals" -> filter type=proposal, domain=healthcare
   - "what signals have confidence above 0.7?" -> filter type=signal, confidence > 0.7

2. **Sort** — user wants results ordered by a field
   - "proposals sorted by feasibility" -> sort by confidence desc
   - "oldest signals" -> sort by date asc

3. **Compare** — user wants side-by-side analysis of multiple artifacts
   - "compare all proposals" -> load all proposals, present comparison table
   - "compare healthcare vs fintech research" -> load dossiers for both domains

4. **Aggregate** — user wants counts, stats, or groupings
   - "what domains have the most research?" -> group by domain, count dossiers
   - "how many signals per domain?" -> group by domain, count signals
   - "average confidence by type" -> group by type, average confidence

5. **Status check** — user wants pipeline health information
   - "stale signals that need refresh" -> filter status in [stale, raw] with old dates
   - "what needs attention?" -> find stale, raw, or needs_refresh artifacts

6. **Text search** — query doesn't match structured filters
   - "anything about meal planning?" -> search titles, domains, and tags for "meal planning"

If the query doesn't clearly match a structured filter pattern, fall back to **text search** across `title`, `domain`, and `tags` fields.

### Step 3: Apply Filters to the Index

Apply the interpreted filters to the loaded index entries:

1. Start with all entries from `knowledge/index.json`
2. Apply each filter sequentially (AND logic — all filters must match)
3. For text search, match case-insensitively against `title`, `domain`, and all values in `tags`
4. **Default sort**: confidence descending, unless the query specifies otherwise
5. For date-based filters:
   - "recent" = last 14 days from today
   - "stale" = status is `stale`, or status is `raw` and date is older than 30 days from today
   - "old" / "oldest" = sort by date ascending

If no entries match the filters, respond with:

> **No matching artifacts found.** Try broadening your search, or run `/discover <domain>` to add new signals.

Then suggest alternative queries based on what IS in the warehouse (list available domains and types).

### Step 4: Read Artifact Files for Summaries

For matching results, read the actual artifact files to extract summaries. How much to read depends on the result count:

- **1-3 results**: Read each file fully. Present detailed summaries.
- **4-10 results**: Read each file but extract only the key section:
  - Signals: `## Signal` section + confidence + status
  - Research dossiers: `## Executive Summary` section + confidence + status
  - Proposals: `## Executive Summary` section + revenue model + effort level + feasibility
- **11+ results**: Do NOT read individual files. Present index-level data only (title, type, domain, confidence, status, date).

### Step 5: Present Results

Format output based on the query intent:

#### For Filter / Sort Queries (multiple results)

Present a summary header and table:

```markdown
## Warehouse Query Results

**Query**: <echo the user's query>
**Matches**: N artifacts

| # | Title | Type | Domain | Confidence | Status | Date |
|---|-------|------|--------|------------|--------|------|
| 1 | ... | signal | ... | 0.72 | validated | 2026-04-10 |
| 2 | ... | proposal | ... | 0.65 | draft | 2026-04-16 |

### Summaries

**1. <Title>**
<2-3 sentence summary from the artifact file>

**2. <Title>**
<2-3 sentence summary from the artifact file>
```

Include type-specific columns when results are all one type:
- Signals: add `Signal Type` column
- Research dossiers: add `Dimension` column
- Proposals: add `Revenue Model` and `Effort` columns

#### For Single-Result Queries

Present a detailed card:

```markdown
## <Title>

| Field | Value |
|-------|-------|
| Type | signal / research_dossier / proposal |
| Domain | ... |
| Confidence | 0.XX |
| Status | ... |
| Date | YYYY-MM-DD |
| <type-specific fields> | ... |

### Summary
<Full executive summary or signal description from the artifact file>

### Key Details
<Key findings, data points, or product definition — pulled from the artifact>
```

#### For Compare Queries (proposals)

Present a comparison table highlighting trade-offs:

```markdown
## Proposal Comparison

| Dimension | <Proposal A> | <Proposal B> | ... |
|-----------|-------------|-------------|-----|
| Domain | ... | ... | |
| Revenue Model | ... | ... | |
| Effort Level | ... | ... | |
| Capital Required | ... | ... | |
| Feasibility | 0.XX | 0.XX | |
| Status | ... | ... | |

### Trade-off Analysis
- **Effort vs. Feasibility**: <Proposal A> requires less effort but <Proposal B> has higher feasibility...
- **Capital vs. Revenue Potential**: <Proposal A> is bootstrap-friendly while <Proposal B> needs funding but targets a larger market...
- **Risk Profile**: <highlight key differences in risk>
```

Read each proposal file to populate the comparison. Pull data from frontmatter fields and the `## Executive Summary`, `## Revenue Model`, `## Effort Estimation`, and `## Risk Assessment` sections.

#### For Aggregate Queries

Present stats and a grouped summary:

```markdown
## Warehouse Analytics

**Query**: <echo the user's query>

### <Grouping label>

| <Group Key> | Count | Avg Confidence | Types |
|-------------|-------|----------------|-------|
| vertical-farming | 3 | 0.67 | 1 signal, 1 dossier, 1 proposal |
| healthcare | 5 | 0.58 | 3 signals, 2 dossiers |

### Insights
- <Domain X> has the most complete pipeline coverage (signals through proposals)
- <Domain Y> has signals but no research yet — consider running `/research <domain>`
- Overall average confidence: 0.XX across N artifacts
```

#### For Status Check Queries

Present items needing attention:

```markdown
## Warehouse Health Check

**Total artifacts**: N
**Needing attention**: M

### Stale or Raw Artifacts
| Title | Type | Status | Last Updated | Action |
|-------|------|--------|-------------|--------|
| ... | signal | stale | 2026-01-15 | Re-validate or dismiss |
| ... | signal | raw | 2026-02-01 | Validate with `/discover` |
| ... | dossier | needs_refresh | 2026-03-01 | Refresh with `/research` |
```

### Step 6: Suggest Follow-Up Actions

After presenting results, always suggest 1-3 relevant follow-up actions based on what was found:

- **Signals with no research**: "Domain `<X>` has N signals but no research dossiers. Run `/research <X>` to investigate further."
- **Research with no proposals**: "Domain `<X>` has research but no proposals yet. Run `/synthesize <X>` to generate business proposals."
- **Draft proposals**: "Proposal `<X>` is in draft status. Run `/score <X>` to evaluate it."
- **Stale artifacts**: "N artifacts are stale. Consider re-running `/discover <domain>` to refresh signals."
- **High-confidence proposals**: "Proposal `<X>` has the highest feasibility score (0.XX). It may be ready for deeper evaluation."
- **Sparse warehouse**: "Only N artifacts in the warehouse. Run `/discover <domain>` on new domains to expand the pipeline."
- **Deeper query suggestions**: "Try `/warehouse-query compare all proposals` for a side-by-side view."

## Key Principles

- **Concise output**: Summarize, never dump entire file contents. Users can read the files themselves if they want full detail.
- **Confidence-first sorting**: Default sort is always by confidence descending unless the user requests otherwise. Higher confidence = more actionable.
- **Graceful empty state**: An empty warehouse is not an error — guide the user to populate it.
- **Flexible interpretation**: If the query is ambiguous, prefer the broader interpretation. Show more results rather than fewer.
- **Text search fallback**: If no structured filter matches the query, search titles, domains, and tags. Never return "I don't understand" — always attempt a search.
- **Trade-off awareness**: When comparing proposals, highlight the tensions (effort vs. feasibility, capital vs. revenue, risk vs. reward). Do not just list fields side by side — analyze the trade-offs.
- **Pipeline awareness**: Suggest next pipeline actions. The skill should guide users through the DISCOVER > RESEARCH > PROPOSE > SCORE flow by identifying gaps.
- **No modification**: This skill is read-only. It never writes to the warehouse, index, or artifact files.
