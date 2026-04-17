# Index Entry Schema

Defines the JSON schema for entries in `knowledge/index.json`. The index is a queryable JSON array built by `scripts/build-index.sh` that enables filtering, sorting, and ranking of all knowledge artifacts.

## Fields

### Common Fields (all artifact types)

| Field        | Type             | Required | Description                                              |
|--------------|------------------|----------|----------------------------------------------------------|
| `path`       | string           | yes      | Relative file path from project root                     |
| `type`       | enum             | yes      | One of: `signal`, `research_dossier`, `proposal`         |
| `title`      | string           | yes      | Artifact title from frontmatter                          |
| `domain`     | string           | yes      | Industry or market domain                                |
| `confidence` | float            | yes      | 0.0 to 1.0                                              |
| `status`     | string           | yes      | Artifact status (varies by type)                         |
| `date`       | string (ISO)     | yes      | Canonical date — `date_observed` for signals, `date_researched` for dossiers, `research_snapshot_date` for proposals |
| `tags`       | array of strings | no       | Free-form tags from frontmatter                          |

### Signal-Specific Fields

| Field         | Type | Required | Description                                              |
|---------------|------|----------|----------------------------------------------------------|
| `signal_type` | enum | yes      | One of: `trend`, `gap`, `technology`, `regulation`, `demand` |

### Research Dossier-Specific Fields

| Field       | Type | Required | Description                                              |
|-------------|------|----------|----------------------------------------------------------|
| `dimension` | enum | yes      | One of: `market`, `competitor`, `technology`, `regulatory`, `consumer` |

### Proposal-Specific Fields

| Field           | Type | Required | Description                                              |
|-----------------|------|----------|----------------------------------------------------------|
| `revenue_model` | enum | yes      | One of: `subscription`, `marketplace`, `saas`, `affiliate`, `advertising`, `licensing`, `one_time`, `freemium` |
| `effort_level`  | enum | yes      | One of: `low`, `medium`, `high`                          |

## JSON Example

```json
[
  {
    "path": "knowledge/signals/food_technology/ai-meal-planning-demand.md",
    "type": "signal",
    "title": "Rising demand for AI-powered meal planning",
    "domain": "food_technology",
    "confidence": 0.72,
    "status": "validated",
    "date": "2026-03-15",
    "tags": ["ai", "food", "personalization", "health"],
    "signal_type": "demand"
  },
  {
    "path": "knowledge/research/food_technology/ai-meal-planning-market.md",
    "type": "research_dossier",
    "title": "AI-Powered Meal Planning Market Analysis",
    "domain": "food_technology",
    "confidence": 0.68,
    "status": "complete",
    "date": "2026-03-20",
    "tags": ["ai", "food", "saas", "subscription"],
    "dimension": "market"
  },
  {
    "path": "knowledge/proposals/food_technology/nutriplan-ai.md",
    "type": "proposal",
    "title": "NutriPlan AI — Personalized Meal Planning SaaS",
    "domain": "food_technology",
    "confidence": 0.71,
    "status": "draft",
    "date": "2026-03-25",
    "tags": ["ai", "food", "saas", "subscription", "health"],
    "revenue_model": "subscription",
    "effort_level": "medium"
  }
]
```

## Usage

The index is built by running:

```bash
scripts/build-index.sh
```

This produces `knowledge/index.json` which can be queried by agents to filter, rank, and compare artifacts without parsing individual markdown files.
