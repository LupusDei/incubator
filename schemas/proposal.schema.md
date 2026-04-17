# Proposal Schema

Defines the structure for business proposal artifacts stored in `knowledge/proposals/<proposal-slug>.md`.

Proposals are the third stage of the Incubator pipeline -- synthesized from research dossiers into actionable, comparable business plans that can be scored, ranked, and filtered in the warehouse.

---

## YAML Frontmatter

Every proposal file begins with YAML frontmatter delimited by `---`. All fields below are **required** unless marked optional.

| Field | Type | Required | Description |
|---|---|---|---|
| `title` | string | yes | Business idea name. Human-readable, concise. |
| `domain` | string | yes | Primary industry or market vertical (e.g., `healthcare`, `education`, `fintech`). |
| `domains_secondary` | list of strings | no | Cross-cutting domains the proposal touches beyond the primary. |
| `revenue_model` | enum | yes | One of: `saas`, `marketplace`, `api`, `content`, `services`, `licensing`, `hardware`, `hybrid`. |
| `effort_level` | enum | yes | One of: `solo_weekend`, `solo_month`, `solo_quarter`, `small_team_quarter`, `small_team_year`, `funded_venture`. |
| `capital_required` | enum | yes | One of: `bootstrap_0`, `minimal_1k`, `moderate_10k`, `significant_50k`, `venture_250k_plus`. |
| `feasibility_score` | float | yes | Range `0.0` to `1.0`. Synthesized from research confidence across source dossiers. Higher means more evidence supporting viability. |
| `status` | enum | yes | One of: `draft`, `under_review`, `scored`, `accepted`, `archived`, `rejected`. |
| `research_snapshot_date` | date | yes | Format `YYYY-MM-DD`. The date research was last synthesized into this proposal. |
| `research_refs` | list of strings | yes | File paths (relative to repo root) to the research dossiers used to produce this proposal. |
| `adjutant_proposal_id` | string | no | Linked Adjutant proposal UUID, if the proposal is tracked in Adjutant. |
| `synthesized_by` | string | no | Name of the agent that generated the proposal. |
| `tags` | list of strings | no | Free-form tags for filtering and discovery (e.g., `ai`, `b2b`, `low-code`, `api-first`). |

### Enum Reference

**`revenue_model`**

| Value | Meaning |
|---|---|
| `saas` | Software-as-a-service with recurring subscription fees |
| `marketplace` | Platform connecting buyers and sellers, taking a cut |
| `api` | Pay-per-call or tiered API access |
| `content` | Monetized content (courses, media, newsletters, etc.) |
| `services` | Professional or managed services sold on engagement or retainer |
| `licensing` | One-time or recurring license fees for IP or software |
| `hardware` | Physical product sales, possibly with recurring service layer |
| `hybrid` | Combination of two or more of the above |

**`effort_level`**

| Value | Approximate Scope |
|---|---|
| `solo_weekend` | One person, 2-3 days to MVP |
| `solo_month` | One person, ~4 weeks to MVP |
| `solo_quarter` | One person, ~3 months to MVP |
| `small_team_quarter` | 2-5 people, ~3 months to MVP |
| `small_team_year` | 2-5 people, ~12 months to meaningful launch |
| `funded_venture` | Requires external funding, dedicated team, 12+ months |

**`capital_required`**

| Value | Range |
|---|---|
| `bootstrap_0` | $0 -- sweat equity only |
| `minimal_1k` | Under $1,000 |
| `moderate_10k` | $1,000 -- $10,000 |
| `significant_50k` | $10,000 -- $50,000 |
| `venture_250k_plus` | $250,000+ |

**`status`**

| Value | Meaning |
|---|---|
| `draft` | Initial synthesis, not yet reviewed |
| `under_review` | Being evaluated by scoring or human review |
| `scored` | Scoring complete, awaiting decision |
| `accepted` | Approved for further development or execution |
| `archived` | Shelved for now, may revisit later |
| `rejected` | Determined not viable, with documented reasons |

---

## Body Structure

The markdown body (after the closing `---` of frontmatter) must contain the following sections in order. Each section is an H2 heading.

### `## Executive Summary`

One paragraph elevator pitch. What is this business, why does it exist, and why now? Should be understandable by a non-technical reader in 30 seconds.

### `## Product / Service Definition`

What exactly is being offered and to whom. Describe the core product or service, its form factor (app, API, platform, physical product, etc.), and the primary value proposition.

### `## Target Market`

Who pays. Include:
- **TAM** (Total Addressable Market) -- the full revenue opportunity
- **SAM** (Serviceable Addressable Market) -- the segment you can realistically reach
- **SOM** (Serviceable Obtainable Market) -- the share you can capture in year 1-2
- **Customer personas** -- 1-3 concrete descriptions of ideal customers

### `## Revenue Model`

Pricing strategy, recurring vs. one-time revenue, unit economics. Include:
- Price points or tiers
- Expected customer lifetime value (LTV)
- Customer acquisition cost (CAC) estimate
- LTV:CAC ratio target
- Path to profitability

### `## Cost Analysis`

Realistic cost estimates broken down by category:
- **Development** -- engineering time, contractors, tools
- **Infrastructure** -- hosting, APIs, third-party services
- **Marketing** -- customer acquisition channels and spend
- **Operations** -- ongoing maintenance, support, admin
- **Total estimated burn** for first 6 and 12 months

### `## Competitive Landscape`

Who else is doing this and how you differ. Include:
- Direct competitors (same problem, same approach)
- Indirect competitors (same problem, different approach)
- Differentiation -- what makes this proposal defensible
- Moats -- network effects, data advantages, switching costs, brand
- Vulnerabilities -- where incumbents or well-funded entrants could crush this

### `## Timeline & Milestones`

Development phases from idea to revenue:
- **Phase 1: MVP** -- scope, duration, deliverables
- **Phase 2: Launch** -- go-to-market, initial users
- **Phase 3: Growth** -- scaling, iteration, feature expansion
- Key decision points and go/no-go gates

### `## Risk Assessment`

Categorized risks with mitigation strategies:
- **Market risks** -- demand uncertainty, timing, macro conditions
- **Technical risks** -- feasibility, scalability, dependency on third parties
- **Execution risks** -- team, funding, timeline overruns
- Each risk should have a severity (high/medium/low) and a concrete mitigation plan

### `## Effort Estimation`

Practical resource requirements:
- Solo founder vs. small team vs. outsourced breakdown
- Hours, weeks, or months by phase
- Key skills required (and gaps)
- Build vs. buy decisions

### `## Technology Stack`

What you would build it with and why. Include:
- Languages, frameworks, platforms
- Infrastructure and hosting
- Third-party APIs and services
- Rationale for choices (cost, speed, scalability, familiarity)

### `## Open Questions`

Unresolved issues that need more research before this proposal can advance. Each item should state:
- The question
- Why it matters
- Suggested next step to answer it

---

## Validation Rules

1. **Frontmatter completeness** -- All required fields must be present and non-empty. Optional fields may be omitted entirely.
2. **Enum values** -- `revenue_model`, `effort_level`, `capital_required`, and `status` must use exact values from the enum lists above. No free-form values.
3. **Feasibility score range** -- `feasibility_score` must be a float between `0.0` and `1.0` inclusive.
4. **Date format** -- `research_snapshot_date` must be a valid date in `YYYY-MM-DD` format.
5. **Research refs exist** -- Every path in `research_refs` should point to an existing research dossier file in the repository.
6. **Section completeness** -- All 11 body sections must be present. Sections may contain a `> TBD: <reason>` blockquote if content is not yet available, but only when `status` is `draft`.
7. **File naming** -- Proposal files must be named `<proposal-slug>.md` where the slug is lowercase, hyphen-separated, and descriptive (e.g., `ai-powered-tenant-screening.md`).
8. **No empty sections** -- When `status` is `scored`, `accepted`, or `rejected`, all sections must have substantive content (no TBD placeholders).
9. **Research refs non-empty** -- `research_refs` must contain at least one entry. Proposals without research backing are not valid.
10. **Tag format** -- Tags must be lowercase, hyphen-separated, no spaces (e.g., `machine-learning`, not `Machine Learning`).

---

## Example

```markdown
---
title: AI-Powered Tenant Screening for Independent Landlords
domain: real-estate
domains_secondary:
  - artificial-intelligence
  - fintech
revenue_model: saas
effort_level: solo_quarter
capital_required: moderate_10k
feasibility_score: 0.72
status: draft
research_snapshot_date: 2026-04-15
research_refs:
  - knowledge/research/real-estate/tenant-screening-landscape.md
  - knowledge/research/real-estate/independent-landlord-pain-points.md
  - knowledge/research/ai-ml/document-verification-apis.md
adjutant_proposal_id: prop-a1b2c3d4
synthesized_by: researcher-agent-03
tags:
  - proptech
  - landlord-tools
  - ai
  - b2b
  - compliance
---

## Executive Summary

Independent landlords managing 1-50 units lack affordable, intelligent tenant screening tools. Enterprise platforms like TransUnion SmartMove charge per-report and offer no predictive insights. This SaaS product combines credit/background checks with AI-driven risk scoring, lease-term recommendations, and fraud detection -- priced at $29/month flat for unlimited screenings, undercutting per-report pricing for active landlords.

## Product / Service Definition

A web application (responsive, mobile-friendly) where landlords can:
- Run credit, criminal, and eviction checks via integrated APIs
- Receive an AI-generated risk score calibrated to their specific property and market
- Detect fraudulent documents (pay stubs, bank statements) using computer vision
- Get lease-term recommendations (deposit amount, lease length) based on applicant profile
- Manage applicant pipelines across multiple properties

Primary value proposition: smarter screening decisions at a flat monthly cost, replacing expensive per-report services with unlimited access plus AI insights.

## Target Market

- **TAM**: 11.4M individual landlord-owned rental units in the US (Census AHS 2024), ~$3.9B addressable at $29/mo
- **SAM**: 2.1M landlords managing 2-50 units who actively screen tenants, ~$730M
- **SOM**: 0.5% penetration in year 1 = ~10,500 landlords, ~$3.6M ARR

**Persona 1 -- Side-Hustle Steve**: Owns 3 rental units, has a day job, screens 6-10 applicants/year. Currently pays $40/report on TransUnion SmartMove. Wants something cheaper and faster.

**Persona 2 -- Portfolio Pam**: Manages 25 units across two cities, screens 40+ applicants/year. Uses a property management tool but its screening add-on is expensive and generic. Wants predictive insights.

## Revenue Model

- **Pricing**: $29/month (Starter, up to 10 units), $79/month (Pro, up to 50 units), $199/month (Agency, unlimited units + API access)
- **LTV**: Estimated 18-month average retention = $522 (Starter), $1,422 (Pro)
- **CAC**: Target $60 via content marketing and landlord forum partnerships
- **LTV:CAC**: 8.7x (Starter), 23.7x (Pro)
- **Path to profitability**: Break-even at ~800 subscribers (~month 8-10 post-launch)

## Cost Analysis

- **Development**: $4,000 -- solo founder, 3 months at opportunity cost; $800 in API sandbox fees and test data
- **Infrastructure**: $200/month -- cloud hosting, database, CDN
- **Third-party APIs**: $2-5 per screening (credit bureau, background check APIs) -- passed through or absorbed depending on tier
- **Marketing**: $500/month initially -- content marketing, SEO, Reddit/BiggerPockets presence
- **Operations**: $100/month -- monitoring, support tooling
- **6-month burn**: ~$8,600
- **12-month burn**: ~$14,800

## Competitive Landscape

| Competitor | Model | Price | Weakness |
|---|---|---|---|
| TransUnion SmartMove | Per-report | $25-40/report | No AI insights, expensive for volume |
| RentPrep | Per-report | $21/report | Basic reports, no predictive scoring |
| Buildium | SaaS add-on | $55+/mo base | Overkill for small landlords, screening is bolt-on |
| TurboTenant | Freemium | Free (tenant-paid) | Tenant-paid model creates friction, limited data |

**Differentiation**: Only product combining flat-rate unlimited screening with AI risk scoring and document fraud detection at the independent landlord price point.

**Moat**: Proprietary risk model improves with data volume; early mover advantage in AI-augmented screening for the SMB landlord segment.

**Vulnerability**: TransUnion or Experian could build this as a feature. Mitigated by speed-to-market and niche focus.

## Timeline & Milestones

- **Phase 1: MVP (Weeks 1-8)** -- Core screening flow, credit/background API integration, basic risk score. Ship to 20 beta users from BiggerPockets.
- **Phase 2: Launch (Weeks 9-12)** -- Document fraud detection, polished UI, payment integration. Public launch with content marketing push.
- **Phase 3: Growth (Months 4-9)** -- Lease recommendation engine, multi-property dashboard, API tier for property managers. Target 500 paying users.
- **Go/No-Go Gate**: If <100 users by month 6, pivot pricing or distribution strategy before further investment.

## Risk Assessment

- **Market risk (medium)**: Landlords are price-sensitive and slow to adopt new tools. *Mitigation*: Free trial, case studies showing ROI within first month.
- **Technical risk (low)**: Credit bureau APIs are well-documented; document verification APIs (Jumio, Onfido) have mature SDKs. *Mitigation*: Build abstraction layer to swap providers.
- **Execution risk (medium)**: Solo founder bandwidth limits speed. *Mitigation*: Ruthless MVP scoping; no-code admin panel; defer mobile app.
- **Regulatory risk (medium)**: FCRA compliance required for consumer reports. *Mitigation*: Use FCRA-compliant data providers; consult compliance attorney before launch ($1,500 budget).

## Effort Estimation

- **Solo founder**: 10-12 weeks to MVP, 20-25 hrs/week
- **Key skills**: Full-stack web dev, API integration, basic ML (risk scoring model)
- **Skill gaps**: FCRA compliance expertise (consult attorney), UI/UX polish (use component library)
- **Build vs. buy**: Buy credit/background data (APIs), buy document verification (Onfido/Jumio), build risk scoring model and application layer

## Technology Stack

- **Frontend**: Next.js + Tailwind CSS -- fast development, SSR for SEO
- **Backend**: Next.js API routes + PostgreSQL -- simple deployment, strong ORM support via Prisma
- **ML/AI**: Python microservice for risk model (scikit-learn initially, upgrade to custom model with scale)
- **Infrastructure**: Vercel (frontend/API) + Railway (database + ML service) -- low ops overhead
- **Third-party APIs**: TransUnion (credit), Checkr (background), Onfido (document verification)
- **Rationale**: Minimize infrastructure management; use managed services to stay focused on product; all choices have generous free tiers for early stage

## Open Questions

- **FCRA permissible purpose**: Does a SaaS intermediary need its own FCRA certification, or can it operate under the data provider's? *Matters because*: determines legal setup cost and timeline. *Next step*: 1-hour consultation with FCRA-specialized attorney.
- **Risk model training data**: What public or purchasable datasets exist for landlord-tenant outcome data? *Matters because*: model quality depends on training data. *Next step*: Research HUD eviction data, county court records availability.
- **Tenant consent flow**: What UX pattern for obtaining tenant consent is both compliant and low-friction? *Matters because*: high-friction consent kills conversion. *Next step*: Audit consent flows in SmartMove, RentPrep, and TurboTenant.
```
