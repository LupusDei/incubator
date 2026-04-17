# Index Entry Schema

Defines the JSON schema for entries in `knowledge/index.json`. The index is a queryable JSON array built by `scripts/build-index.sh` that enables filtering, sorting, and ranking of all knowledge artifacts.

## Fields

### Common Fields (all artifact types)

| Field        | Type             | Required | Description                                              |
|--------------|------------------|----------|----------------------------------------------------------|
| `path`       | string           | yes      | Relative file path from project root                     |
| `type`       | enum             | yes      | One of: `signal`, `research_dossier`, `proposal`         |
| `title`      | string           | yes      | Artifact title from frontmatter                          |
| `domain`     | string           | yes      | Industry or market domain (lowercase kebab-case)         |
| `confidence` | float            | yes      | 0.0 to 1.0 — for proposals this is `feasibility_score`  |
| `status`     | string           | yes      | Artifact status (varies by type — see source schemas)    |
| `date`       | string (ISO)     | yes      | Canonical date — `date_observed` for signals, `date_researched` for dossiers, `research_snapshot_date` for proposals |
| `tags`       | array of strings | no       | Free-form tags from frontmatter                          |

### Signal-Specific Fields

| Field         | Type | Required | Description                                              |
|---------------|------|----------|----------------------------------------------------------|
| `signal_type` | enum | yes      | One of: `market_gap`, `pain_point`, `trend`, `tech_enabler`, `regulatory_change`, `competitor_weakness`, `unmet_need` |

### Research Dossier-Specific Fields

| Field       | Type | Required | Description                                              |
|-------------|------|----------|----------------------------------------------------------|
| `dimension` | enum | yes      | One of: `market_size`, `competitors`, `regulatory`, `tech_landscape`, `social_sentiment`, `demographics`, `supply_chain` |

### Proposal-Specific Fields

| Field           | Type | Required | Description                                              |
|-----------------|------|----------|----------------------------------------------------------|
| `revenue_model` | enum | yes      | One of: `saas`, `marketplace`, `api`, `content`, `services`, `licensing`, `hardware`, `hybrid` |
| `effort_level`  | enum | yes      | One of: `solo_weekend`, `solo_month`, `solo_quarter`, `small_team_quarter`, `small_team_year`, `funded_venture` |

## JSON Example

```json
[
  {
    "path": "knowledge/signals/SIG-0001.md",
    "type": "signal",
    "title": "Small restaurants struggling with inconsistent produce quality",
    "domain": "vertical-farming",
    "confidence": 0.68,
    "status": "validated",
    "date": "2026-04-10",
    "signal_type": "pain_point"
  },
  {
    "path": "knowledge/research/vertical-farming/market_size.md",
    "type": "research_dossier",
    "title": "Vertical Farming — Total Addressable Market & Growth Trajectory",
    "domain": "vertical-farming",
    "confidence": 0.67,
    "status": "complete",
    "date": "2026-04-12",
    "dimension": "market_size"
  },
  {
    "path": "knowledge/proposals/freshstack.md",
    "type": "proposal",
    "title": "FreshStack — Vertical Farm-to-Restaurant Produce Subscription Platform",
    "domain": "vertical-farming",
    "confidence": 0.65,
    "status": "draft",
    "date": "2026-04-16",
    "tags": ["vertical-farming", "b2b-marketplace", "restaurant-supply-chain"],
    "revenue_model": "marketplace",
    "effort_level": "small_team_quarter"
  }
]
```

## Usage

The index is built by running:

```bash
scripts/build-index.sh
```

This produces `knowledge/index.json` which can be queried by agents to filter, rank, and compare artifacts without parsing individual markdown files.
