---
name: synthesize
description: Synthesizes research dossiers for a domain into a structured business proposal. Reads all dossiers from the knowledge index, identifies the strongest opportunity, and produces a validated proposal artifact in knowledge/proposals/ conforming to the proposal schema.
---

# Synthesize

Synthesize research dossiers into a business proposal. This is the third stage of the Incubator pipeline: DISCOVER > RESEARCH > **PROPOSE** > SCORE > WAREHOUSE. The skill reads all research dossiers for a domain, identifies the strongest business opportunity supported by the evidence, and produces a complete, validated proposal artifact.

## Usage

```
/synthesize <domain>
```

**Arguments:**
- `<domain>` — The domain to synthesize a proposal for, in lowercase kebab-case (e.g., `vertical-farming`, `warehouse-robotics`). Must match a domain that has existing research dossiers in the knowledge index.

**Examples:**
```
/synthesize vertical-farming
/synthesize warehouse-robotics
```

## Instructions

### Step 0: Parse Arguments

1. Extract `<domain>` from the first positional argument. If missing, ask the user and stop.
2. Validate the domain is lowercase kebab-case. If not, report the error and stop.

### Step 1: Gather Research Dossiers for the Domain

Read `knowledge/index.json` and filter for entries where:
- `type` is `"research_dossier"`
- `domain` matches the requested domain

Collect the list of matching dossier entries (their `path`, `title`, `dimension`, `confidence`, and `status` fields).

**Sufficiency check — HARD GATE:**
- If fewer than **3 dossiers** exist for the domain, **REFUSE** to synthesize. Report:
  - How many dossiers were found
  - Which dimensions are present
  - Which dimensions are missing
  - Suggest the user run `/research <domain>` to fill the gaps
  - **Stop here. Do not produce a proposal.**
- Calculate the **average confidence** across all dossiers for this domain.
- If the average confidence is **below 0.4**, **REFUSE** to synthesize. Report:
  - The average confidence value
  - Which dossiers have low confidence and why (read their `## Gaps & Uncertainties` sections)
  - Suggest the user run `/research <domain> --dimensions <low-confidence-dims>` to improve coverage
  - **Stop here. Do not produce a proposal.**

### Step 2: Absorb Research Findings

Read **every** dossier file listed in Step 1. For each dossier, extract and note:
- **Executive Summary** — the key takeaway
- **Key Findings** — specific discoveries with evidence
- **Data Points** — concrete numbers, statistics, market figures
- **Gaps & Uncertainties** — what remains unknown or conflicting

Also gather any signal files for the domain from `knowledge/index.json` (entries where `type` is `"signal"` and `domain` matches). Read their `## Opportunity Hypothesis` sections for additional context on what business opportunities have been identified.

### Step 3: Identify the Strongest Business Opportunity

Analyze the combined research to identify the most viable business opportunity. Consider:
- **Market size and growth** — from `market_size` dossier data points
- **Competitive gaps** — from `competitors` dossier, look for underserved segments or weak incumbents
- **Regulatory tailwinds or moats** — from `regulatory` dossier
- **Technology enablers** — from `tech_landscape` dossier, what new tech makes this possible now
- **Demand signals** — from `social_sentiment` and `demographics` dossiers
- **Supply chain feasibility** — from `supply_chain` dossier

The chosen opportunity must be:
- **Supported by evidence** from at least 2 different research dimensions
- **Specific** — not a vague "use AI for X" but a concrete product/service for a defined customer
- **Realistic** — achievable given the constraints identified in the research

If the research supports **multiple distinct opportunities**, you may generate multiple proposals (repeat Steps 4-6 for each). But quality over quantity — one strong proposal beats three weak ones.

### Step 4: Generate the Proposal

Create the proposal file at `knowledge/proposals/<slug>.md` where `<slug>` is a kebab-case identifier derived from the business idea title (e.g., `ai-powered-tenant-screening` for "AI-Powered Tenant Screening for Independent Landlords").

The file MUST follow the proposal schema exactly. Here is the complete structure:

```markdown
---
title: "<Business Idea Name — concise, human-readable>"
domain: <domain>
domains_secondary:
  - <cross-cutting-domain-1>
  - <cross-cutting-domain-2>
revenue_model: <one of: saas | marketplace | api | content | services | licensing | hardware | hybrid>
effort_level: <one of: solo_weekend | solo_month | solo_quarter | small_team_quarter | small_team_year | funded_venture>
capital_required: <one of: bootstrap_0 | minimal_1k | moderate_10k | significant_50k | venture_250k_plus>
feasibility_score: <float 0.0-1.0, calculated from research confidence — see below>
status: draft
research_snapshot_date: <YYYY-MM-DD — today's date>
research_refs:
  - <path to dossier 1 relative to repo root>
  - <path to dossier 2 relative to repo root>
  - <path to dossier 3 relative to repo root>
synthesized_by: "synthesize-skill-agent"
tags:
  - <tag-1>
  - <tag-2>
  - <tag-3>
---

## Executive Summary

<One paragraph elevator pitch. What is this business, why does it exist, and why now? Understandable by a non-technical reader in 30 seconds. Ground this in specific findings from the research dossiers.>

## Product / Service Definition

<What exactly is being offered and to whom. Core product or service, form factor (app, API, platform, physical product, etc.), and primary value proposition. Be specific about features and capabilities.>

## Target Market

<Who pays. Include:>
- **TAM** (Total Addressable Market) — <use actual numbers from market_size dossier>
- **SAM** (Serviceable Addressable Market) — <realistic reachable segment>
- **SOM** (Serviceable Obtainable Market) — <year 1-2 capture target>

<1-3 customer personas with concrete details.>

## Revenue Model

<Pricing strategy grounded in competitive data from research. Include:>
- Price points or tiers
- Expected customer lifetime value (LTV)
- Customer acquisition cost (CAC) estimate
- LTV:CAC ratio target
- Path to profitability

## Cost Analysis

<Realistic cost estimates. Include:>
- **Development** — engineering time, contractors, tools
- **Infrastructure** — hosting, APIs, third-party services
- **Marketing** — customer acquisition channels and spend
- **Operations** — ongoing maintenance, support, admin
- **Total estimated burn** for first 6 and 12 months

## Competitive Landscape

<From competitors dossier. Include:>
- Direct competitors (same problem, same approach)
- Indirect competitors (same problem, different approach)
- Differentiation — what makes this defensible
- Moats — network effects, data advantages, switching costs, brand
- Vulnerabilities — where incumbents or well-funded entrants could crush this

## Timeline & Milestones

- **Phase 1: MVP** — scope, duration, deliverables
- **Phase 2: Launch** — go-to-market, initial users
- **Phase 3: Growth** — scaling, iteration, feature expansion
- Key decision points and go/no-go gates

## Risk Assessment

<MUST address actual gaps identified in the research dossiers' "Gaps & Uncertainties" sections. Categorize:>
- **Market risks** — demand uncertainty, timing, macro conditions
- **Technical risks** — feasibility, scalability, dependency on third parties
- **Execution risks** — team, funding, timeline overruns
- Each risk: severity (high/medium/low) + concrete mitigation plan

## Effort Estimation

- Solo founder vs. small team vs. outsourced breakdown
- Hours, weeks, or months by phase
- Key skills required (and gaps)
- Build vs. buy decisions

## Technology Stack

- Languages, frameworks, platforms
- Infrastructure and hosting
- Third-party APIs and services
- Rationale for choices (cost, speed, scalability, familiarity)

## Open Questions

<Unresolved issues drawn from research gaps. Each item states:>
- The question
- Why it matters
- Suggested next step to answer it
```

#### Calculating `feasibility_score`

The `feasibility_score` is derived from the research dossiers' confidence values:

1. Collect the `confidence` value from every dossier in `research_refs`.
2. Compute the **arithmetic mean** of these confidence values.
3. Round to 2 decimal places.
4. This is your `feasibility_score`.

Example: If you used 4 dossiers with confidences `0.72`, `0.65`, `0.58`, `0.70`, then `feasibility_score = (0.72 + 0.65 + 0.58 + 0.70) / 4 = 0.66`.

#### Content Quality Rules

- **No hand-waving on costs**: Every cost estimate must be grounded in research data points or reasonable industry benchmarks. "Minimal cost" is not acceptable — give dollar amounts.
- **No hand-waving on timelines**: Every phase must have a concrete duration. "Eventually" is not acceptable.
- **No inflated market sizes**: TAM/SAM/SOM must come from the `market_size` dossier data points, not made-up numbers.
- **Revenue model must be justified**: Explain WHY this revenue model fits, citing competitive pricing data or customer willingness-to-pay signals from the research.
- **Risk assessment must be honest**: Pull directly from "Gaps & Uncertainties" sections of the dossiers. If a dossier flagged "sparse data on small business adoption rates," the proposal must acknowledge that market risk and propose how to resolve it.
- **Open Questions must be actionable**: Each question should come from a real gap in the research, with a concrete next step.

### Step 5: Validate the Proposal

Run the validation script on the proposal file:

```bash
scripts/validate-artifact.sh knowledge/proposals/<slug>.md
```

If validation **FAILS**:
1. Read the error output carefully.
2. Fix the issues in the proposal file. Common problems:
   - Missing required frontmatter field
   - `revenue_model`, `effort_level`, `capital_required`, or `status` not in the allowed enum values
   - `feasibility_score` out of 0.0-1.0 range
   - `research_snapshot_date` not in YYYY-MM-DD format
   - Missing `research_refs` list
   - Missing one of the 11 required body sections
   - Section heading does not match exactly (e.g., `## Risk` instead of `## Risk Assessment`)
3. Re-run validation until the file **PASSES**.

Do NOT proceed to Step 6 until validation passes.

### Step 6: Rebuild the Knowledge Index

Run the index builder to incorporate the new proposal:

```bash
scripts/build-index.sh
```

Verify the script exits successfully and reports the updated artifact count.

### Step 7: Report Summary

Output a structured summary to the user:

```markdown
## Proposal Synthesized: <proposal title>

**Domain**: <domain>
**Revenue Model**: <revenue_model>
**Effort Level**: <effort_level>
**Capital Required**: <capital_required>
**Feasibility Score**: <feasibility_score>

### Research Inputs
| Dossier | Dimension | Confidence |
|---------|-----------|------------|
| <title> | <dimension> | <confidence> |
| ... | ... | ... |

### Key Opportunity
<2-3 sentences explaining the core business opportunity and why the research supports it.>

### Top Risks
<Bullet list of the 3 most significant risks from the Risk Assessment section.>

### File Created
- `knowledge/proposals/<slug>.md`

### Validation
- `validate-artifact.sh`: PASS
- `build-index.sh`: Updated (<N> artifacts indexed)
```

## Key Principles

- **Evidence-backed, not speculative**: Every claim in the proposal must trace back to a finding or data point in the research dossiers. The proposal synthesizes research — it does not invent information.
- **Refuse when research is insufficient**: Generating a weak proposal from thin research is worse than refusing and telling the user what research is needed. The hard gate at Step 1 (3 dossiers minimum, 0.4 average confidence minimum) is non-negotiable.
- **Realistic over optimistic**: Costs should be honest, timelines should include buffer, market sizes should use SAM/SOM not just TAM. An investor or operator reading this proposal should find it credible.
- **Risk honesty**: The Risk Assessment section must directly address gaps from the research. If a dossier flagged "sparse data on small business adoption rates," the proposal must acknowledge that market risk and propose how to resolve it.
- **Schema compliance is non-negotiable**: The proposal MUST pass `scripts/validate-artifact.sh`. Fix all validation errors before reporting success.
- **Index maintenance**: Always run `scripts/build-index.sh` after creating a proposal so it appears in `knowledge/index.json` for downstream stages (SCORE, WAREHOUSE).
- **Idempotent**: Running `/synthesize <domain>` when a proposal already exists for that domain creates a new proposal file (with a different slug if the opportunity differs) or overwrites the existing one if the opportunity is the same. The index rebuild handles deduplication.
- **Traceability**: `research_refs` must point to the actual dossier files used. This maintains the pipeline chain: DISCOVER (signals) > RESEARCH (dossiers) > PROPOSE (proposals) > SCORE > WAREHOUSE.
