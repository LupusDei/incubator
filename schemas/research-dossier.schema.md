# Research Dossier Schema

Defines the structure for deep research dossier artifacts produced by parallel research agents. Each dossier covers one dimension of a domain under investigation.

**File location**: `knowledge/research/<domain>/<dimension>.md`

---

## YAML Frontmatter

Every dossier file begins with YAML frontmatter delimited by `---`. All fields are required unless marked optional.

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `title` | string | yes | Descriptive title of this research dimension |
| `domain` | string | yes | Industry/market vertical matching the signal domain |
| `dimension` | enum | yes | One of: `market_size`, `competitors`, `regulatory`, `tech_landscape`, `social_sentiment`, `demographics`, `supply_chain` |
| `confidence` | float | yes | Overall confidence in findings, range `0.0` to `1.0` inclusive |
| `sources_count` | integer | yes | Number of distinct sources consulted, must be >= 0 |
| `date_researched` | date | yes | When research was conducted, format `YYYY-MM-DD` |
| `last_updated` | date | yes | Last refresh date, format `YYYY-MM-DD` |
| `status` | enum | yes | One of: `in_progress`, `complete`, `needs_refresh`, `stale` |
| `signal_refs` | list of strings | no | File paths to signals that triggered this research (e.g. `knowledge/signals/robotics/cluster-001.md`) |
| `researched_by` | string | no | Agent name that produced this dossier |

### Field Details

**dimension** — allowed values and their meanings:

- `market_size` — total addressable market, growth rates, segmentation
- `competitors` — existing players, market share, competitive dynamics
- `regulatory` — laws, regulations, compliance requirements, pending legislation
- `tech_landscape` — relevant technologies, maturity, adoption curves
- `social_sentiment` — public opinion, media coverage, consumer attitudes
- `demographics` — target population characteristics, trends, geographic distribution
- `supply_chain` — suppliers, logistics, manufacturing, raw materials

**confidence** — interpretation guide:

- `0.0 - 0.3` — low confidence, sparse or contradictory sources
- `0.3 - 0.6` — moderate confidence, some corroboration but gaps remain
- `0.6 - 0.8` — high confidence, multiple corroborating sources
- `0.8 - 1.0` — very high confidence, authoritative and well-corroborated

**status** — lifecycle:

- `in_progress` — research is actively being conducted
- `complete` — research is finished and findings are current
- `needs_refresh` — findings are still valid but sources should be rechecked
- `stale` — findings are outdated and should not be relied upon without refresh

---

## Body Structure

The markdown body after the frontmatter must contain the following sections in order. All sections are required unless marked optional.

### `## Executive Summary`

A 3-5 sentence overview of the findings for this dimension. Should be self-contained — a reader who only reads this section should understand the key takeaway.

### `## Key Findings`

A numbered list of the most important discoveries. Each finding must include:
- A concise statement of the finding
- Supporting evidence or reasoning in a sub-bullet

Minimum 3 findings. No maximum, but prefer quality over quantity.

### `## Data Points`

Specific numbers, statistics, and market figures. Each data point must cite its source by number (matching the Sources section). Format as a bulleted list:

```
- **<metric>**: <value> — <brief context> [Source <N>]
```

### `## Sources`

A numbered list of all sources consulted. Each entry should include:
- Source name or publication
- URL where available
- Date accessed or published

Format:

```
1. <Author/Publication> — "<Title>" — <URL> (accessed <YYYY-MM-DD>)
```

The count of entries here must match `sources_count` in the frontmatter.

### `## Gaps & Uncertainties`

A bulleted list of:
- What could not be determined
- Areas where sources conflicted
- Topics that need deeper investigation
- Data that may be outdated

### `## Cross-References` *(optional)*

Connections to other dossier dimensions or signal files. Format as a bulleted list with file paths:

```
- <relationship description> — see `<file path>`
```

---

## Validation Rules

1. **Frontmatter completeness** — all required fields must be present and non-empty.
2. **Dimension enum** — `dimension` must be exactly one of the seven allowed values.
3. **Status enum** — `status` must be exactly one of the four allowed values.
4. **Confidence range** — `confidence` must be a float in `[0.0, 1.0]`.
5. **Sources count match** — `sources_count` must equal the number of entries in the `## Sources` section.
6. **Date format** — `date_researched` and `last_updated` must be valid dates in `YYYY-MM-DD` format.
7. **Date ordering** — `last_updated` must be >= `date_researched`.
8. **Section presence** — all required sections (`Executive Summary`, `Key Findings`, `Data Points`, `Sources`, `Gaps & Uncertainties`) must be present.
9. **Section order** — sections must appear in the order specified above.
10. **Key Findings minimum** — `Key Findings` must contain at least 3 numbered items.
11. **Signal refs format** — if present, each entry in `signal_refs` must be a valid relative file path.
12. **Source citations** — every data point in `Data Points` must include at least one `[Source N]` reference that maps to a valid entry in `Sources`.
13. **Executive Summary length** — must contain 3-5 sentences (heuristic: 3-5 periods/sentence-ending punctuation marks).

---

## Complete Example

```markdown
---
title: "Warehouse Robotics — Total Addressable Market & Growth Trajectory"
domain: warehouse-robotics
dimension: market_size
confidence: 0.72
sources_count: 5
date_researched: 2026-04-15
last_updated: 2026-04-17
status: complete
signal_refs:
  - knowledge/signals/warehouse-robotics/cluster-003.md
  - knowledge/signals/warehouse-robotics/cluster-007.md
researched_by: research-agent-alpha
---

## Executive Summary

The global warehouse robotics market is valued at approximately $9.2B in 2026 and is projected to reach $23B by 2031, representing a CAGR of 20.1%. Growth is driven primarily by labor shortages in logistics and the rise of e-commerce fulfillment demands. North America and Asia-Pacific account for over 70% of current deployments. The autonomous mobile robot (AMR) segment is growing fastest, outpacing traditional automated guided vehicles (AGVs).

## Key Findings

1. **Market valued at $9.2B in 2026 with strong growth trajectory**
   - Multiple analyst reports converge on $9-10B current valuation with 18-22% CAGR through 2031

2. **Labor shortages are the primary demand driver**
   - Warehouse vacancy rates remain above 25% in major logistics hubs, pushing automation ROI payback below 18 months

3. **AMRs are displacing AGVs as the dominant form factor**
   - AMR shipments grew 45% YoY in 2025 versus 12% for AGVs, driven by lower deployment costs and greater flexibility

4. **China is the fastest-growing regional market**
   - Chinese warehouse robotics spending grew 38% in 2025, fueled by government manufacturing modernization subsidies

5. **Consolidation is accelerating**
   - Three major acquisitions in 2025 totaling $4.1B suggest the market is entering a consolidation phase

## Data Points

- **Global market size (2026)**: $9.2B — consensus estimate across analyst reports [Source 1, Source 2]
- **Projected market size (2031)**: $23B — high-growth scenario assuming continued e-commerce expansion [Source 1]
- **CAGR (2026-2031)**: 20.1% — median of four analyst projections ranging from 18% to 22% [Source 1, Source 3]
- **AMR shipment growth (2025 YoY)**: 45% — based on unit shipments tracked by industry association [Source 3]
- **Warehouse labor vacancy rate (US, 2025)**: 25.3% — Bureau of Labor Statistics warehouse sector data [Source 4]
- **Average ROI payback period**: 14-18 months — based on mid-size warehouse deployments [Source 5]
- **China market growth (2025 YoY)**: 38% — driven by Made in China 2025+ policy extensions [Source 2]

## Sources

1. Mordor Intelligence — "Warehouse Robotics Market — Growth, Trends, Forecasts (2026-2031)" — https://www.mordorintelligence.com/industry-reports/warehouse-robotics-market (accessed 2026-04-15)
2. McKinsey & Company — "Automation in Warehousing: 2026 Update" — https://www.mckinsey.com/industries/logistics/automation-warehousing-2026 (accessed 2026-04-15)
3. Interact Analysis — "Mobile Robot Market Tracker Q4 2025" — https://www.interactanalysis.com/mobile-robot-tracker-q4-2025 (accessed 2026-04-14)
4. Bureau of Labor Statistics — "Job Openings and Labor Turnover Survey: Warehousing Sector" — https://www.bls.gov/jlt/warehouse-2025 (accessed 2026-04-15)
5. LogisticsIQ — "Warehouse Automation ROI Calculator & Benchmark Report 2026" — https://www.logisticsiq.com/warehouse-automation-roi-2026 (accessed 2026-04-14)

## Gaps & Uncertainties

- Regional breakdowns beyond North America, Asia-Pacific, and Europe are sparse — Africa and South America data is nearly nonexistent
- Analyst projections vary by up to 4 percentage points on CAGR, depending on e-commerce growth assumptions
- Impact of potential US tariffs on Chinese-manufactured robots is not well modeled in current forecasts
- Data on small/mid-size warehouse adoption rates (under 50,000 sq ft) is limited
- Open-source robotics software platforms may disrupt pricing models but this is not yet quantified

## Cross-References

- Competitive landscape details — see `knowledge/research/warehouse-robotics/competitors.md`
- Regulatory environment for autonomous systems — see `knowledge/research/warehouse-robotics/regulatory.md`
- Triggering signal cluster on AMR patent filings — see `knowledge/signals/warehouse-robotics/cluster-003.md`
```
