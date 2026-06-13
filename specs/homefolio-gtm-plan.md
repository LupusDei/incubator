# HomeFolio — Go-to-Market Plan

**Target: $5K MRR | Build with Adjutant | Launch in 5 key states**

---

## Build Plan

### What Adjutant Builds

**Core Product: Compliance Engine + Portfolio Generator**

| Module | Complexity | Adjutant Est. | Notes |
|--------|-----------|---------------|-------|
| **State rules engine** (5 states) | Medium | 2-3 days | Structured data: NY, PA, FL, VA, MA requirements. YAML/JSON config per state. Publicly documented rules — IHIP fields, quarterly report fields, attendance minimums, required subjects, deadlines, evaluation types. |
| **Document generator** | Medium | 2-3 days | Template-based PDF generation. IHIP (NY), affidavit (PA), notice of intent (FL/VA), education plan (MA). Pre-built templates with dynamic field population. |
| **Portfolio assembler** | Medium-High | 3-4 days | Photo upload → AI description → subject auto-tag → chronological assembly → PDF export organized by subject with date stamps. Core AI feature. |
| **Attendance/hours tracker** | Low | 1 day | Simple daily log with running total against state minimum. Dashboard showing progress toward requirement. |
| **Quarterly report generator** (NY) | Low-Medium | 1-2 days | Template-driven: pull logged activities by subject, calculate hours, generate grade/narrative per subject, export as PDF matching NYC DOE template format. |
| **Transcript generator** | Low | 1 day | GPA calculator + course list + credit hours. Standard transcript PDF template. |
| **User auth + billing** | Low | 1-2 days | Clerk/Auth.js + Stripe. Standard SaaS auth flow. |
| **Dashboard + UI** | Medium | 3-4 days | Next.js + Tailwind. Parent dashboard: children, state selector, compliance checklist, deadline calendar, upload interface, document exports. |

### Total Build Estimate: 14-20 days

That's with Adjutant doing the heavy lifting. The longest pole is the portfolio assembler (AI integration + PDF layout) and getting the 5 state rule sets right. Everything else is standard SaaS CRUD.

**Realistic timeline with testing and polish: 3 weeks.**

### State Rules Engine — What Goes In

Each state is a config file containing:

| Field | NY | PA | FL | VA | MA |
|-------|-----|-----|-----|-----|-----|
| Notification type | IHIP | Notarized affidavit | Notice of Intent | Notice of Intent | Education plan |
| Filing deadline | Before instruction | Aug 1 | Before instruction | Aug 15 | Before instruction |
| Required subjects (K-8) | 12 subjects | Math, English, Science, Social Studies, Health/PE, Art/Music | Reading, writing, math, social studies, science | Standards of Learning subjects | Reading, writing, English, math, science, social studies, health, art, music, PE |
| Hours minimum | 900 hrs (1-6), 990 hrs (7-12) | 900 hrs elem, 990 hrs secondary | 180 days OR equivalent hours | None specified | None specified (varies by district) |
| Assessment type | Standardized test OR portfolio eval | Standardized test (grades 3/5/8) + evaluator review | Annual evaluation | Standardized test (4th stanine+) | Superintendent-approved (varies by district) |
| Assessment deadline | June 30 | June 30 | Anniversary of NOI | Aug 1 | Varies by district |
| Quarterly reports | Yes (4/year) | No | No | No | No |
| Portfolio required | For evaluation option | Yes | Yes (2-year retention) | No (test-based) | If evaluation method |
| Evaluator required | Optional (teacher eval) | Yes (psychologist/teacher/admin) | Yes (certified teacher) | No (test-based) | Varies by district |

This is ~2 days of research + data entry per state. Adjutant can scrape the official state DOE pages + HSLDA guides to build the configs.

---

## Infrastructure Costs

### Monthly Recurring

| Service | Purpose | Monthly Cost |
|---------|---------|-------------|
| **Hetzner VPS** (CX32: 4 vCPU, 8GB RAM) | App hosting + DB | $7 |
| **Hetzner storage volume** (100GB) | Document/photo storage | $5 |
| **Cloudflare** (free plan) | CDN, DNS, DDoS protection | $0 |
| **Clerk** (free tier → $25/mo) | Auth (free up to 10K MAU) | $0-25 |
| **Stripe** | Payment processing (2.9% + $0.30) | ~$0 at launch |
| **Postmark** (free tier) | Transactional email (100/mo free) | $0-10 |
| **OpenAI API** (GPT-4o-mini for descriptions) | AI photo analysis + writing | $5-30 |
| **Plausible** (self-hosted) | Analytics | $0 |
| **Backups** (Hetzner snapshots) | Data safety | $2 |
| **Domain** (amortized) | homefolio.app or similar | $1 |

### AI Cost Estimate (OpenAI)

- Photo analysis: GPT-4o-mini at ~$0.15/1K input tokens + $0.60/1K output tokens
- Typical image + prompt: ~1,500 tokens in, ~300 tokens out = ~$0.0004 per analysis
- Portfolio narrative generation: ~500 tokens out = ~$0.0003 per narrative
- **Per user per month** (est. 30 uploads + 4 narrative generations): **~$0.02**
- **At 500 users**: ~$10/month
- **At 2,000 users**: ~$40/month

AI costs are negligible. Use GPT-4o-mini for descriptions, GPT-4o for document generation where quality matters.

### Monthly Infrastructure by Stage

| Stage | Users | Monthly Cost |
|-------|-------|-------------|
| **Launch** (0-100 users) | 0-100 | **$15-20/mo** |
| **Growth** (100-500 users) | 100-500 | **$25-40/mo** |
| **$5K MRR** (500-700 users) | 500-700 | **$40-70/mo** |

### One-Time Costs

| Item | Cost |
|------|------|
| Domain name | $12-15 |
| Logo (AI-generated + refinement) | $0-30 |
| Privacy policy + ToS (Termly generator) | $0 |
| Stripe account setup | $0 |
| **Total one-time** | **$12-45** |

**Infrastructure is essentially free at bootstrap scale.** You're under $100/mo even at $5K MRR.

---

## Pricing

| Tier | Price | Includes |
|------|-------|---------|
| **Free** | $0 | 1 student, state compliance checklist, deadline reminders, 3 document exports/year |
| **Essential** | $8/mo or $72/yr | Unlimited students, AI portfolio generation, attendance tracker, all document generators, unlimited exports |
| **Family** | $12/mo or $108/yr | Everything in Essential + transcript generator, evaluator-ready portfolio formatting, priority support |

**Why this pricing works:**
- Free tier is genuinely useful (compliance checklist + reminders) — drives word-of-mouth
- $8/mo is less than Homeschool Moment ($12/mo) and competitive with Homeschool Hall ($8/mo)
- $12/mo Family tier captures multi-kid families who need transcripts (high school)
- Annual discount incentivizes prepay and reduces churn

### $5K MRR Math

| Scenario | Free | Essential | Family | MRR |
|----------|------|-----------|--------|-----|
| Conservative | 1,500 | 350 × $8 | 175 × $12 | **$4,900** |
| Base case | 2,000 | 400 × $8 | 150 × $12 | **$5,000** |
| Optimistic | 2,500 | 300 × $8 | 200 × $12 | **$4,800** |

**Base case: ~550 paying users out of ~2,500 registered.** That's a 22% conversion rate, which is achievable for a fear-driven compliance tool in a niche community. (Niche SaaS tools routinely see 15-30% free-to-paid conversion.)

---

## Marketing Plan — $0 to $5K MRR

### Phase 1: Pre-Launch Validation (Week 1-2, during build) — $0

| Action | Expected Yield | Cost |
|--------|---------------|------|
| Post in 5 state-specific homeschool Facebook groups (NY, PA, FL, VA, MA): "Building a tool that auto-generates your state compliance portfolio — would this save you time?" | 50-100 waitlist signups, pain point validation | $0 |
| Join r/homeschool, r/HomeSchool (44K members) — provide genuine compliance guidance, mention tool in development | Community trust, 20-50 waitlist signups | $0 |
| DM 10 homeschool bloggers who write about compliance/portfolios | 3-5 interested in reviewing | $0 |
| Launch waitlist landing page (Carrd or simple Next.js page) | Email capture for launch day | $0 |

**Exit gate: 200+ waitlist signups before launch.**

### Phase 2: Launch (Week 3-4) — $100-300

| Action | Expected Yield | Cost |
|--------|---------------|------|
| **Announce in 10+ homeschool Facebook groups** (state-specific + general) with authentic post: "I built the compliance tool I wished existed — it generates your IHIP, quarterly reports, and portfolio automatically. Free to try." | 200-500 signups in first week | $0 |
| **Send to waitlist** with launch discount (20% off annual) | 50-100 paid conversions from waitlist | $0 |
| **Send free access to 5 homeschool bloggers** for honest review | 2-3 blog posts over next month, 100-300 signups each | $0 (product access) |
| **Reddit launch post** in r/homeschool: "I built a free tool that tells you exactly what your state requires" | 50-100 signups | $0 |
| **Small Facebook ad test** targeting "homeschool" interest in NY, PA, FL | 50-100 signups at $1-3 CPA | $100-300 |

**Month 1 target: 500-1,000 registered users, 75-150 paying ($600-1,200 MRR)**

### Phase 3: Growth Engine (Month 2-3) — $200-500

| Action | Expected Yield | Cost |
|--------|---------------|------|
| **Referral program**: "Give a friend 1 month free, get 1 month free" | 20-30% of new signups from referrals | $0 (deferred revenue) |
| **Content SEO**: Publish 10 blog posts targeting "[State] homeschool requirements 2026", "[State] IHIP template", "how to make homeschool portfolio [State]" | Long-tail organic traffic, 200-500 visits/mo within 60 days | $0 (Adjutant writes content) |
| **Homeschool podcast guest appearances** (reach out to 10 podcasts) | 2-3 appearances, 50-100 signups each | $0 |
| **YouTube tutorial**: "How to generate your NY/PA/FL homeschool portfolio in 5 minutes" | Evergreen discovery, 50-200 signups/month | $0 (screen recording) |
| **Expand Facebook group presence**: Join 20+ groups, become helpful member, share tool when relevant | Steady drip of 10-20 signups/week | $0 |
| **Facebook/Instagram ads** (scale what works from Phase 2) | 100-200 signups/month at $1-3 CPA | $200-500 |

**Month 2-3 target: 1,500-2,500 registered users, 300-500 paying ($2,400-4,000 MRR)**

### Phase 4: $5K MRR Push (Month 4-5) — $300-700

| Action | Expected Yield | Cost |
|--------|---------------|------|
| **Homeschool convention booth** (1-2 conventions) | 100-300 leads per convention, 30-50 conversions | $300-545 per booth |
| **Partner with 2-3 homeschool co-ops** for group discounts | 20-50 families per co-op | $0 |
| **Add 3 more states** to the compliance engine (OH, NC, GA — high homeschool populations) | Expand TAM, new Facebook group targets | $0 (Adjutant builds) |
| **Testimonial campaign**: Collect 10 video testimonials from happy parents, use in ads | Improved ad conversion, social proof | $0-100 (incentive) |
| **Back-to-school push** (Aug-Sep timing): Heavy promotion in all channels | Seasonal demand spike — families filing new IHIPs/NOIs | $0-200 |

**Month 4-5 target: 2,500-3,500 registered, 550-700 paying → $5,000+ MRR**

---

## Marketing Budget Summary

| Phase | Timeline | Spend | Cumulative MRR |
|-------|----------|-------|---------------|
| Pre-launch | Weeks 1-2 | $0 | $0 |
| Launch | Weeks 3-4 | $100-300 | $600-1,200 |
| Growth | Months 2-3 | $200-500 | $2,400-4,000 |
| $5K push | Months 4-5 | $300-700 | $5,000+ |
| **Total** | **5 months** | **$600-1,500** | **$5,000 MRR** |

### Total Investment to $5K MRR

| Category | Cost |
|----------|------|
| Infrastructure (5 months) | $100-250 |
| One-time setup | $12-45 |
| Marketing | $600-1,500 |
| Legal (pre-scale lawyer review) | $0-500 |
| **Total** | **$712-2,295** |

**ROI at $5K MRR: 26-84x monthly return on total investment.**

---

## Timeline Summary

```
Week 1-2:   Validate (Facebook groups, waitlist, blogger outreach)
               PARALLEL: Adjutant builds state rules engine (5 states)
Week 2-3:   Adjutant builds portfolio assembler, document generators, UI
Week 3:     Adjutant builds auth, billing, dashboard, polish
Week 4:     Launch beta to waitlist → public launch in Facebook groups
Month 2:    Growth engine: SEO, referrals, podcast, YouTube, scale ads
Month 3:    Iterate on feedback, optimize conversion, add content
Month 4:    Convention booth, co-op partnerships, add 3 more states
Month 5:    $5K MRR
```

---

## Key Metrics to Track

| Metric | Target | Kill Signal |
|--------|--------|-------------|
| Waitlist signups (pre-launch) | 200+ | <50 |
| Week 1 registered users | 300+ | <100 |
| Free → paid conversion | 20%+ | <10% |
| Monthly churn | <5% | >10% |
| CAC (paid channels) | <$5 | >$15 |
| MRR Month 1 | $600+ | <$200 |
| MRR Month 3 | $3,000+ | <$1,000 |
| MRR Month 5 | $5,000+ | <$2,500 |

---

## Seasonal Advantage

**Timing matters enormously in homeschool.** The two peak seasons:

1. **July-September**: Back-to-school filing season. NY IHIPs due before instruction starts. PA affidavits due Aug 1. VA notices due Aug 15. Families scrambling to file paperwork. **This is the ideal launch window.**

2. **April-June**: End-of-year portfolio/evaluation season. NY assessments due June 30. PA evaluations due June 30. Families panicking about portfolio assembly. **This is the ideal upsell window.**

Launching now (April) means you hit the end-of-year panic season immediately, then ride the back-to-school wave in August. **Perfect timing.**
