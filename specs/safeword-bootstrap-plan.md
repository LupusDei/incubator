# SafeWord Bootstrap Plan: $0 → $1K MRR

**Overall Confidence: 72%** — High feasibility given Adjutant-built tech (near-zero eng cost), proven community demand (FetLife 1.7 stars), and accessible distribution channels. Primary risk is cold-start network effects.

---

## Assumptions

- **Engineering**: Adjutant agents build all technology. Cost = infrastructure only ($50-150/mo).
- **Founder time**: 1 person, ~20 hrs/week alongside other work.
- **No external funding**. Everything bootstrapped.
- **$1K MRR target** = milestone, not end state. Validates willingness-to-pay before scaling.

---

## Revenue Math: How to Hit $1K MRR

| Revenue Stream | Price | Users/Transactions Needed | Confidence |
|---------------|-------|--------------------------|------------|
| **Path A: Subscriptions only** | $5/mo premium | 200 paying users | 65% |
| **Path B: Subscriptions + marketplace** | $5/mo + 8% commission | 125 paying + $3,125/mo GMV | 70% |
| **Path C: Creator tools focus** | $8/mo creator tier | 125 creators | 75% |

**Recommended: Path C** — Creator tools first. Educators, pro-dommes, and content creators are already paying 15-20% to OnlyFans and losing 7-19% to payment processors. An $8/mo tool that saves them hundreds is an easy sell. They bring their audiences, solving the cold-start problem.

---

## Phase 0: Validation (Weeks 1-2) — $0 spend

**Goal**: Confirm demand before writing a line of code.

| Action | Details | Confidence |
|--------|---------|------------|
| Post in 5 kink subreddits (r/BDSMcommunity, r/BDSMAdvice, r/kink, r/FetLife, r/polyamory) | "Building a privacy-first kink platform — what would make you switch from FetLife?" | 85% this generates signal |
| DM 20 kink educators/creators on Twitter/Fediverse | Ask: what's your #1 pain point with current platforms? | 80% get 5+ responses |
| Join 3 large kink Discord servers (Kink Playhouse 57K, Aftercare 27K) | Listen. Don't pitch. Identify vocal community members. | 90% |
| Create a waitlist landing page | Simple page: value prop, email capture. "SafeWord — your kink community deserves better." | 85% |

**Exit criteria**: 100+ waitlist signups OR 5+ creator/educator conversations confirming pain points.
**Estimated time**: 10-15 hours total.

---

## Phase 1: MVP Build (Weeks 3-8) — $200-400 spend

**Goal**: Ship minimum viable product using Adjutant agents. Focus on the creator/educator value prop first.

### What to build (ordered by priority):

**Week 3-4: Core Platform**
- Pseudonymous profile system (email + username, no real name required)
- E2E encrypted DMs (Signal Protocol via libsignal or Matrix/Element SDK)
- Community groups with threaded discussions
- Basic moderation tools (report, block, hide)

**Week 5-6: Consent Engine v1**
- Interactive kink checklist (based on existing community checklists — ~200 activities)
- Partner comparison view (side-by-side limits display)
- Shareable consent profile link (works without account for the partner)
- Aftercare reminder (configurable timer post-scene)

**Week 7-8: Creator Tools + Payments**
- Creator profile pages (bio, services, content links, booking info)
- Stripe Connect (high-risk merchant application) OR crypto payments via Circle USDC
- Event listing with basic ticketing
- Discrete billing descriptors

### Infrastructure costs:
| Item | Monthly Cost |
|------|-------------|
| VPS hosting (Hetzner/OVH — privacy-friendly) | $30-50 |
| Domain + CDN (Cloudflare) | $10 |
| Transactional email (Postmark) | $10 |
| Analytics (self-hosted Plausible) | $0 (self-hosted) |
| **Total** | **$50-70/mo** |

### One-time costs:
| Item | Cost |
|------|------|
| Domain name | $15 |
| Logo/branding (AI-generated + refinement) | $0-50 |
| Legal (privacy policy, ToS — template-based, lawyer review later) | $0-200 |
| Stripe high-risk application fee | $0 |
| **Total** | **$15-265** |

**Build confidence: 85%** — Adjutant can ship all of this. The tech is standard web platform + encryption. No novel engineering required. PWA avoids app store gatekeeping.

---

## Phase 2: Seed Community (Weeks 9-12) — $300-600 spend on marketing

**Goal**: 500 registered users, 50 creators, first paying customers.

### Distribution Channels (ranked by expected ROI):

**1. Creator/Educator Partnerships — $0 cost, highest ROI**
- Confidence: **80%**
- Approach: Invite 20-30 kink educators and content creators to set up profiles for free during beta. They bring their audiences.
- Target creators: rope instructors, BDSM workshop leaders, pro-dommes with existing followings, kink-aware therapists
- Value prop: "Your own profile page with booking, lower fees than OnlyFans, and an audience that's actually looking for what you teach."
- Each creator with 500+ followers who posts their SafeWord link = 20-50 signups
- **Expected yield: 200-400 users from 15-20 active creators**

**2. Reddit Community Engagement — $0 cost**
- Confidence: **70%**
- Approach: Genuine participation in kink subreddits. Share the consent tool as a free standalone resource (no signup required to use basic checklist). Let utility drive signups.
- Key subreddits: r/BDSMcommunity (300K+), r/BDSMAdvice, r/kink, r/polyamory (250K+), r/SexWorkers
- NOT a sales pitch — provide value first, mention SafeWord when relevant
- **Expected yield: 50-150 users over 4 weeks**

**3. Kink Event Sponsorships — $200-400**
- Confidence: **65%**
- Approach: Sponsor 2-3 local munches or small play party events in a top kink city (LA, NYC, SF, Portland, Chicago). Provide printed consent checklists branded with SafeWord QR code.
- Cost: $50-100 per event (covers drinks/food contribution + printed materials)
- Bonus: Build relationships with event organizers who become power users
- **Expected yield: 30-80 users per event**

**4. Discord/Telegram Community Seeding — $0 cost**
- Confidence: **60%**
- Approach: Engage in existing kink Discord servers. Offer the consent checklist tool as a free bot/link. Not spamming — providing genuine utility.
- Target: Kink Playhouse (57K), Aftercare (27K), and 3-5 mid-size servers
- **Expected yield: 50-100 users**

**5. Targeted Ads (Twitter/X, Reddit) — $100-200**
- Confidence: **50%**
- Approach: Small test budget on platforms that allow adult-adjacent advertising. Twitter/X is more permissive than Meta. Reddit allows NSFW subreddit targeting.
- CPA estimate: $2-5 per signup (niche targeting reduces cost vs. mainstream apps)
- **Expected yield: 40-100 users from $200 spend**
- Note: Most mainstream ad platforms reject adult-adjacent content. This is the lowest-confidence channel.

### Marketing Spend Summary:

| Channel | Spend | Expected Users | Cost/User | Confidence |
|---------|-------|---------------|-----------|------------|
| Creator partnerships | $0 | 200-400 | $0 | 80% |
| Reddit organic | $0 | 50-150 | $0 | 70% |
| Event sponsorships | $200-400 | 60-240 | $1-3 | 65% |
| Discord/Telegram | $0 | 50-100 | $0 | 60% |
| Paid ads (Twitter/Reddit) | $100-200 | 40-100 | $2-5 | 50% |
| **Total** | **$300-600** | **400-990** | **$0.30-1.50 blended** | **68%** |

---

## Phase 3: Monetization (Weeks 13-16) — $100-200 spend

**Goal**: Convert free users to paying. Hit $1K MRR.

### Pricing Tiers:

| Tier | Price | Includes |
|------|-------|----------|
| **Free** | $0 | Profile, 3 DMs/day, basic consent checklist, event browsing |
| **Premium** | $5/mo | Unlimited DMs, advanced consent tools (partner matching, aftercare tracking), priority event access, enhanced privacy features |
| **Creator** | $8/mo | Everything in Premium + creator profile page, booking system, content hosting, analytics, reduced marketplace commission (5% vs 10%) |

### Conversion Strategy:

1. **Consent tool upsell** (highest confidence — 75%)
   - Free tier gets basic checklist. Premium unlocks partner comparison, real-time matching, consent receipts, aftercare tracking.
   - The consent tool is the hook. It's genuinely useful at free tier, genuinely better at premium.
   - Target: 8-12% conversion rate on active users (niche communities convert higher than mainstream)

2. **Creator economics** (high confidence — 70%)
   - Creators pay $8/mo but save $50-200/mo in payment processing fees vs. current platforms
   - ROI is obvious and immediate
   - Target: 30-50% conversion rate among creators who list services

3. **Event organizer value** (medium confidence — 60%)
   - Free event listing. Premium gets featured placement, attendee management tools, integrated ticketing.
   - Revenue share on ticket sales (8-10%) instead of monthly fee
   - Target: 5-10 events/month generating $200-500 in commission

### $1K MRR Scenarios:

| Scenario | Premium Users | Creator Users | Marketplace Rev | MRR | Confidence |
|----------|--------------|--------------|-----------------|-----|------------|
| Conservative | 80 × $5 | 30 × $8 | $160 (GMV $2K @ 8%) | $800 | 60% |
| Base case | 100 × $5 | 50 × $8 | $100 | $1,000 | 68% |
| Optimistic | 120 × $5 | 60 × $8 | $220 | $1,300 | 55% |

**Base case requires**: ~600 registered users, ~25% conversion to paid tiers, ~150 paying users.

---

## Total Budget to $1K MRR

| Category | Low Estimate | High Estimate |
|----------|-------------|---------------|
| Infrastructure (4 months) | $200 | $280 |
| One-time setup | $15 | $265 |
| Marketing (Phase 2+3) | $400 | $800 |
| Legal (basic, template-based) | $0 | $200 |
| Miscellaneous | $50 | $150 |
| **Total** | **$665** | **$1,695** |

**Confidence that $1K MRR is achievable within 16 weeks at <$1,700 total spend: 68%**

Engineering cost: **$0** (Adjutant agents).

---

## Critical Path & Dependencies

```
Week 1-2:   Validate demand (Reddit, DMs, waitlist)
               ↓ EXIT GATE: 100+ signups or 5+ creator confirmations
Week 3-8:   Build MVP with Adjutant (profiles, DMs, consent engine, creator tools, payments)
               ↓ EXIT GATE: Working product, payment flow tested
Week 9-12:  Seed community (creators first, then their audiences)
               ↓ EXIT GATE: 500 users, 50 creators on platform
Week 13-16: Monetize (freemium conversion, creator subscriptions, marketplace)
               ↓ TARGET: $1K MRR
```

---

## Risk-Adjusted Confidence Breakdown

| Risk Factor | Impact | Probability | Mitigation | Adjusted Confidence |
|------------|--------|-------------|------------|-------------------|
| Adjutant ships working MVP | Critical | 85% likely | Adjutant has proven track record; tech is standard | High |
| Stripe approves high-risk merchant | High | 55% likely | Fallback: crypto-only (Circle USDC) + PayRam | Medium |
| Creators bring audiences | High | 80% likely | Start with creators who already have following | High |
| Users convert free→paid | Critical | 65% likely | Consent tool upsell is genuinely compelling; test pricing | Medium |
| FetLife doesn't respond | Low | 90% likely | FetLife hasn't updated in 15+ years | Very High |
| App store doesn't block PWA | Medium | 95% likely | PWA is web — no app store approval needed | Very High |
| Reddit/Discord allows organic promotion | Medium | 75% likely | Provide value first; don't spam | High |
| Payment processing doesn't get cut | High | 60% likely | Crypto fallback eliminates this risk entirely | Medium |
| Community trusts a new platform | High | 55% likely | Open-source core, community advisory, transparent governance | Medium |

**Composite confidence: 72%** — weighted by impact and probability.

---

## What Could Kill This

1. **Cold start death spiral** (biggest risk) — Nobody joins because nobody's there. **Counter**: Creator-first strategy means content/services exist before general users arrive.

2. **Payment processing cutoff** — Stripe or processor drops us. **Counter**: Crypto-native from day one. It's a feature, not a fallback.

3. **Community trust failure** — Kink community has been burned before. **Counter**: Open-source consent engine, transparent moderation policies, community advisory board. But trust takes time and this could slow growth.

4. **Scope creep** — Trying to build all 4 modules at once. **Counter**: Strict phase ordering. Consent engine + creator tools first. Event marketplace second. Full social network third.

---

## Decision Points

| Week | Decision | Go Signal | Kill Signal |
|------|----------|-----------|-------------|
| 2 | Proceed to build? | 100+ waitlist OR 5+ creator confirmations | <30 waitlist AND 0 creator interest |
| 8 | Launch beta? | MVP works, payments flow, 3+ creators committed | Core features broken, no payment path |
| 12 | Scale marketing? | 300+ users, 20+ creators, first paying customers | <100 users, creators not engaging |
| 16 | Hit $1K MRR? | $800+ MRR with growth trajectory | <$300 MRR with flat/declining signups |
