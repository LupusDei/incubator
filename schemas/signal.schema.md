# Signal Schema

Schema definition for opportunity signal artifacts in the Incubator knowledge base. Signals are raw opportunity observations discovered during web scanning -- the first stage of the pipeline: **DISCOVER** > RESEARCH > PROPOSE > SCORE > WAREHOUSE.

---

## YAML Frontmatter Fields

Every signal file begins with YAML frontmatter delimited by `---`. The following fields are defined:

### Required Fields

| Field            | Type                | Description                                                        |
|------------------|---------------------|--------------------------------------------------------------------|
| `title`          | `string`            | Concise signal summary (max ~120 chars). Must be non-empty.        |
| `domain`         | `string`            | Industry or market vertical. Examples: `healthcare`, `education`, `real-estate`, `fintech`, `developer-tools`, `logistics`. Use lowercase kebab-case. |
| `signal_type`    | `enum`              | One of the allowed signal types (see below).                       |
| `source`         | `string`            | Where this signal was found. Use the format `platform:location` when applicable (e.g., `reddit:r/startups`, `twitter:@handle`). Plain names are acceptable for non-platform sources (e.g., `hackernews`, `industry-report`). |
| `confidence`     | `float`             | Reliability score from `0.0` (unverified rumor) to `1.0` (confirmed with hard data). Inclusive on both ends. |
| `date_observed`  | `date` (YYYY-MM-DD) | The date the signal was first spotted.                             |
| `status`         | `enum`              | Current lifecycle status of the signal (see below).                |

### Optional Fields

| Field            | Type                | Description                                                        |
|------------------|---------------------|--------------------------------------------------------------------|
| `source_url`     | `string`            | Direct URL to the source material. Must be a valid HTTP(S) URL.    |
| `tags`           | `list[string]`      | Freeform categorization tags. Use lowercase kebab-case (e.g., `ai-agents`, `b2b-saas`). |
| `discovered_by`  | `string`            | Name of the agent or process that found this signal.               |

### Allowed `signal_type` Values

| Value                 | Meaning                                                        |
|-----------------------|----------------------------------------------------------------|
| `market_gap`          | An underserved segment or missing product category.            |
| `pain_point`          | A recurring complaint or frustration expressed by users.       |
| `trend`               | A rising pattern in adoption, search interest, or discussion.  |
| `tech_enabler`        | A new technology, API, or platform that unlocks new products.  |
| `regulatory_change`   | A new or pending regulation that creates opportunity or risk.  |
| `competitor_weakness`  | A notable gap or failure in an existing player's offering.     |
| `unmet_need`          | An explicitly stated desire with no adequate solution today.   |

### Allowed `status` Values

| Value         | Meaning                                                             |
|---------------|---------------------------------------------------------------------|
| `raw`         | Newly captured, no validation performed.                            |
| `validated`   | Checked against additional sources; signal appears real.            |
| `researching` | Promoted to the RESEARCH stage; deeper investigation underway.      |
| `stale`       | Signal is outdated or the window of opportunity has likely closed.   |
| `dismissed`   | Reviewed and determined to be noise, duplicate, or not actionable.  |

---

## Body Structure

The markdown body (after the closing `---` of the frontmatter) must contain the following sections in order:

### `## Signal` (required)

Two to three sentences describing what was observed. State the observation factually -- do not editorialize or propose solutions here.

### `## Evidence` (required)

Supporting material for the signal. Include any combination of:
- Direct quotes from users, articles, or reports
- Data points (numbers, percentages, growth rates)
- Links to supporting sources

At least one concrete piece of evidence is required. Do not leave this section empty or write only "TBD."

### `## Opportunity Hypothesis` (required)

A brief statement (one to three sentences) of why this signal could represent a business opportunity. Frame it as a hypothesis to be tested in the RESEARCH stage, not a conclusion.

### `## Related Signals` (optional)

Links to other signal files in the knowledge base that are thematically connected. Use relative paths:

```markdown
- [Signal title](../signals/SIGNAL-ID.md)
```

If no related signals are known, omit this section entirely.

---

## Validation Rules

A signal file is **invalid** if any of the following are true:

1. **Missing required frontmatter field** -- any of `title`, `domain`, `signal_type`, `source`, `confidence`, `date_observed`, or `status` is absent.
2. **Empty required field** -- a required field is present but has an empty or whitespace-only value.
3. **`signal_type` not in allowed set** -- value is not one of the seven enumerated types.
4. **`status` not in allowed set** -- value is not one of the five enumerated statuses.
5. **`confidence` out of range** -- value is less than `0.0` or greater than `1.0`, or is not a numeric type.
6. **`date_observed` malformed** -- value does not match `YYYY-MM-DD` format or is not a valid calendar date.
7. **`source_url` malformed** -- if provided, does not start with `http://` or `https://`.
8. **Missing required body section** -- `## Signal`, `## Evidence`, or `## Opportunity Hypothesis` heading is absent from the body.
9. **Empty required body section** -- a required section heading exists but has no content beneath it.
10. **`tags` contains non-string values** -- every element in the tags list must be a string.

---

## Example

A complete, valid signal file:

```markdown
---
title: "Solo founders overwhelmed by business entity setup complexity"
domain: "legal-tech"
signal_type: pain_point
source: "reddit:r/startups"
source_url: "https://www.reddit.com/r/startups/comments/abc123"
confidence: 0.72
date_observed: 2026-04-15
status: raw
tags:
  - solo-founders
  - incorporation
  - legal-automation
discovered_by: "scanner-reddit"
---

## Signal

Multiple threads on r/startups show solo founders expressing frustration with the cost and complexity of choosing and forming a business entity (LLC vs S-Corp vs C-Corp). Founders report spending 10-20 hours researching state-specific requirements before even filing paperwork.

## Evidence

- "I just want to build my product but I've spent two weeks trying to figure out if I need an LLC or S-Corp in Texas" -- u/founderX, 342 upvotes, 2026-04-14
- Thread with 89 comments asking for a "TurboTax but for incorporation" -- 2026-04-12
- LegalZoom pricing starts at $149 + state fees; multiple commenters describe the process as "still confusing even with a service"

## Opportunity Hypothesis

There may be an opportunity for an AI-guided business formation tool that asks plain-language questions about the founder's situation and recommends + files the optimal entity type, handling state-specific requirements automatically. The willingness to pay is validated by existing services charging $149-$500+.

## Related Signals

- [AI legal document generation gaining traction](../signals/SIG-0042.md)
- [Solo founder segment growing 18% YoY](../signals/SIG-0037.md)
```

---

## File Naming Convention

Signal files are stored in the `signals/` directory and named with a sequential ID:

```
signals/SIG-NNNN.md
```

where `NNNN` is a zero-padded four-digit number (e.g., `SIG-0001.md`, `SIG-0142.md`). IDs are assigned at creation time and never reused.
