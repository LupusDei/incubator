---
name: discover
description: Scans the web for opportunity signals in a target domain using diverse sources (Reddit, Hacker News, Twitter/X, industry publications). Produces structured signal artifacts in knowledge/signals/ conforming to the signal schema.
---

# Discover

Scan the web for opportunity signals in a target domain. This is the first stage of the Incubator pipeline: **DISCOVER** > RESEARCH > PROPOSE > SCORE > WAREHOUSE. The skill searches multiple platforms for complaints, unmet needs, trending topics, market gaps, regulatory changes, and technology enablers, then writes each finding as a structured signal artifact.

## Usage

```
/discover <domain>
```

**Examples:**
- `/discover healthcare`
- `/discover developer-tools`
- `/discover real-estate`

The `<domain>` argument must be a lowercase kebab-case industry or market vertical (e.g., `fintech`, `legal-tech`, `logistics`).

## Instructions

### Step 1: Determine Next Signal ID

Check existing signal files to find the next available ID:

```bash
ls knowledge/signals/SIG-*.md 2>/dev/null | sort | tail -1
```

If no files exist, start at `SIG-0001`. Otherwise, increment from the highest existing number. Track the next available number as you create signals.

### Step 2: Search for Signals Across Diverse Sources

Use `WebSearch` to scan **at least 4 different source categories** for the target domain. Run multiple searches to cover breadth:

#### Source Categories (search all of these)

1. **Reddit** — Search for complaints, frustrations, and unmet needs:
   - `"<domain> site:reddit.com problems OR frustrated OR wish OR need"`
   - `"<domain> site:reddit.com startup idea OR opportunity OR gap"`

2. **Hacker News** — Search for technical discussions and trends:
   - `"<domain> site:news.ycombinator.com"`
   - `"<domain> site:news.ycombinator.com Show HN OR Ask HN"`

3. **Twitter/X** — Search for real-time sentiment and trending topics:
   - `"<domain> complaints OR broken OR terrible site:twitter.com OR site:x.com"`
   - `"<domain> trend OR growing OR emerging"`

4. **Industry publications and news** — Search for market data and regulation:
   - `"<domain> market gap 2025 2026"`
   - `"<domain> new regulation OR policy change 2026"`
   - `"<domain> technology breakthrough OR new API OR new platform"`

Adapt search queries to the specific domain. For example, for `healthcare`, search relevant subreddits like `r/healthcare`, `r/medicine`, `r/healthIT`; for `developer-tools`, search `r/programming`, `r/devops`, `r/webdev`.

### Step 3: Analyze Results and Identify Signals

From the search results, identify **5 to 10 distinct signals**. For each potential signal:

1. **Classify the signal type** — pick the most fitting value from: `market_gap`, `pain_point`, `trend`, `tech_enabler`, `regulatory_change`, `competitor_weakness`, `unmet_need`
2. **Assess confidence honestly** — raw web signals are typically `0.3` to `0.6`. Only go higher if backed by concrete data (numbers, multiple corroborating sources, official reports). Use this guide:
   - `0.3 - 0.4`: Single anecdote or isolated complaint
   - `0.4 - 0.5`: Multiple people expressing the same issue, but no hard data
   - `0.5 - 0.6`: Pattern confirmed across multiple sources or platforms
   - `0.6 - 0.7`: Supported by data points, reports, or market research
   - `0.7+`: Only with strong quantitative evidence (reserve for exceptional cases)
3. **Look for signal clusters** — multiple signals pointing at the same underlying opportunity are more valuable than isolated ones. Note connections in `## Related Signals` sections.

### Step 4: Write Signal Files

For each identified signal, create a file at `knowledge/signals/SIG-NNNN.md` with this exact structure:

```markdown
---
title: "<concise signal summary, max ~120 chars>"
domain: "<target-domain>"
signal_type: <one of: market_gap | pain_point | trend | tech_enabler | regulatory_change | competitor_weakness | unmet_need>
source: "<platform:location format, e.g., reddit:r/healthcare>"
source_url: "<direct URL if available>"
confidence: <float 0.0-1.0>
date_observed: <YYYY-MM-DD — today's date>
status: raw
tags:
  - <tag-1>
  - <tag-2>
discovered_by: "<your-agent-name>"
---

## Signal

<2-3 sentences describing the observation factually. State what was observed, not what to do about it.>

## Evidence

<At least one concrete piece of evidence. Include any of:>
<- Direct quotes from users>
<- Data points (numbers, percentages, growth rates)>
<- Links to supporting sources>

## Opportunity Hypothesis

<1-3 sentences framing why this signal could represent a business opportunity. State as a hypothesis to test, not a conclusion.>
```

Add a `## Related Signals` section only when other signals in this batch (or pre-existing signals) are thematically connected. Use relative paths:

```markdown
## Related Signals

- [Signal title](../signals/SIG-NNNN.md)
```

**Rules for signal content:**
- Set `status` to `raw` unless evidence is unusually strong (multiple data-backed sources), in which case use `validated`
- Set `date_observed` to today's date
- Use `discovered_by` to record the agent name executing the skill
- Use lowercase kebab-case for `domain` and `tags`
- Every signal must have at least one concrete piece of evidence — no "TBD" or placeholder content

### Step 5: Validate Each Signal

Run the validation script on every signal file you created:

```bash
scripts/validate-artifact.sh knowledge/signals/SIG-NNNN.md
```

If validation fails, fix the errors and re-validate until each file passes. Common issues:
- Missing required frontmatter field
- `signal_type` or `status` not in the allowed enum
- `confidence` out of 0.0-1.0 range
- Missing `## Signal`, `## Evidence`, or `## Opportunity Hypothesis` section
- Empty section body

### Step 6: Build the Knowledge Index

After all signals pass validation, rebuild the index:

```bash
scripts/build-index.sh
```

Verify it completes without errors.

### Step 7: Report Summary

Output a summary table of the discovery sweep:

```
## Discovery Sweep: <domain>

**Signals found**: N
**Signal types**: pain_point (X), market_gap (Y), trend (Z), ...
**Average confidence**: 0.XX
**Clusters identified**: brief description of any signal clusters

| ID        | Type            | Title                          | Confidence |
|-----------|-----------------|--------------------------------|------------|
| SIG-NNNN  | pain_point      | Short title...                 | 0.45       |
| ...       | ...             | ...                            | ...        |
```

Include any notes about signal clusters — groups of 2+ signals that point at the same underlying opportunity. These clusters are the most promising leads for the RESEARCH stage.

## Key Principles

- **Breadth over depth**: Cast a wide net. The RESEARCH stage goes deep — DISCOVER just finds the threads to pull.
- **Honesty over optimism**: Do not inflate confidence scores. A `0.4` signal that is honest is more useful than a `0.8` that is wishful.
- **Evidence is mandatory**: Every signal must have at least one concrete, specific piece of evidence. No vague claims.
- **Diverse sources**: Do not rely on a single platform. Cross-platform corroboration increases signal quality.
- **Clusters matter**: When you notice multiple signals converging on the same theme, call it out. Clusters are where real opportunities live.
- **Schema compliance is non-negotiable**: Every file must pass `validate-artifact.sh`. Fix errors before moving on.
