# HomeFolio — Product Specification

## State Prioritization

### Build Order (ranked by regulation burden × population × deadline urgency × community reach)

| Priority | State | Students | Regulation | Next Deadline | Score | Rationale |
|----------|-------|----------|-----------|---------------|-------|-----------|
| **🥇 1** | **New York** | ~65K | Highest in US | **June 30** (Q4 report + assessment) | 500 | IHIP + 4 quarterly reports + annual assessment + 900hrs. Probation/truancy for missed reports. LEAH partnership channel. |
| **🥈 2** | **Pennsylvania** | ~55K | Very high | **June 30** (evaluator) / **Aug 1** (affidavit) | 400 | Portfolio + evaluator + testing grades 3/5/8. Notarized affidavit annually. CHAP partnership. |
| **🥉 3** | **Virginia** | ~60K | High | **Aug 1** (progress) / **Aug 15** (NOI) | 320 | Double summer deadline. Probation → forced cessation for non-compliance. HEAV convention. |
| **4** | **North Carolina** | 179,900 | Moderate | Rolling 12-month | 225 | Largest homeschool population in US. DNPE notification + annual testing. NCHE (45K sq ft book fair). |
| **5** | **Florida** | 143,431 | Moderate | Anniversary of NOI | 225 | Second largest population. Portfolio + evaluation confusion. FPEA evaluator directory. |

### Why This Order

**NY and PA ship first** because:
1. **June 30 is 9 weeks away.** Parents in these states are entering panic season RIGHT NOW.
2. Highest compliance burden = highest willingness to pay for relief.
3. Combined ~120K students with mandatory portfolio/report obligations.
4. Hitting the deadline creates urgency-driven virality: "I found this tool that generates your quarterly report automatically."

**VA ships next** because August 1 and August 15 deadlines create a second urgency wave.

**NC and FL ship for volume** — 323K combined students, moderate regulation, but sheer market size justifies expansion.

### State-Specific Document Requirements

| Document | NY | PA | VA | NC | FL |
|----------|:--:|:--:|:--:|:--:|:--:|
| Notice of Intent / IHIP | ✅ IHIP | ✅ Affidavit | ✅ NOI | ✅ NOI to DNPE | ✅ NOI |
| Quarterly reports | ✅ 4/year | ❌ | ❌ | ❌ | ❌ |
| Portfolio | ✅ (eval option) | ✅ Required | ❌ | ❌ | ✅ Required |
| Attendance/hours log | ✅ 900/990 hrs | ✅ 900/990 hrs | ❌ | ❌ | ✅ 180 days |
| Standardized test | ✅ (option) | ✅ Grades 3/5/8 | ✅ 4th stanine | ✅ Annual | ✅ (option) |
| Evaluator review | ✅ (option) | ✅ Required | ❌ (test-based) | ❌ | ✅ (option) |
| Transcript | ❌ | ❌ | ❌ | ❌ | ❌ |

---

## Feature Map: MVP vs Full Scope

### 🟢 MVP (Ship in 3 weeks — what earns $1K MRR)

| Feature | Description | Why MVP |
|---------|-------------|---------|
| **State-aware onboarding wizard** | "What state? How many kids? What ages?" → personalized compliance checklist | First impression. Instant value. Converts "I don't know what I need" into "here's your list." |
| **Compliance dashboard** | Per-child checklist showing: what's filed, what's due, what's overdue. Green/yellow/red status. | The core "anxiety reducer." Replaces spreadsheets and sticky notes. |
| **Deadline calendar + reminders** | State-specific deadlines auto-populated. Email/push reminders 30/14/7 days before. | Fear-driven retention. "You have 14 days to submit your Q4 report." |
| **IHIP generator (NY)** | Fill in subjects, materials, hours → export state-compliant IHIP as PDF | NY's #1 compliance document. Templates match NYC DOE format. |
| **Quarterly report generator (NY)** | Pull logged activities by subject, calculate hours, enter grades/narrative → PDF | NY-specific but highest pain point. 4x/year = 4x engagement. |
| **Affidavit generator (PA)** | Pre-filled notarized affidavit template with family/curriculum details → PDF | PA's annual filing. Due Aug 1. |
| **NOI generator (VA/FL)** | Pre-filled Notice of Intent → PDF | Simple but saves 30+ minutes and removes "am I doing this right?" anxiety. |
| **Activity log** | Quick daily entry: date, subject, description, hours. Photo upload optional. | Foundation for all document generation. Must be dead simple — <30 seconds per entry. |
| **Hours tracker** | Running total of instructional hours per subject, per child, vs state minimum. | NY/PA require 900-990 hours. Visual progress bar toward goal. |
| **PDF portfolio export** | Compile activity log + uploaded work samples into organized, dated PDF by subject. | The evaluator-ready output. Core deliverable for PA and FL families. |
| **Auth + billing** | Clerk auth, Stripe billing, free/essential/family tiers. | Revenue infrastructure. |

### 🟡 Phase 2 (Month 2-3 — drives $5K MRR)

| Feature | Description | Why Phase 2 |
|---------|-------------|-------------|
| **AI photo descriptions** | Upload photo of student work → AI generates educational description + auto-tags subject | The "delight" feature. Saves 2-3 minutes per entry. Differentiator vs all competitors. |
| **AI portfolio narratives** | AI generates per-subject narrative summaries for evaluator review | Turns raw activity logs into evaluator-ready prose. Huge time saver. |
| **Evaluator-ready formatting** | Auto-organize portfolio into the exact shape evaluators want: chronological, by subject, showing growth | Research confirms evaluators want: dated samples, growth evidence, 2-3 samples/subject/month. |
| **NC compliance module** | DNPE notification template + annual test tracker | Unlocks 179K student market. |
| **FL compliance module** | Evaluation choice guide + evaluator directory integration | Unlocks 143K student market. |
| **Referral program** | "Give a friend 1 month free, get 1 month free" | Viral loop. Homeschool moms recommend tools to each other constantly. |
| **Blog/SEO content engine** | Auto-publish "[State] homeschool requirements 2026" guides | Long-tail organic traffic. Adjutant writes these. |

### 🔵 Phase 3 (Month 4-6 — retention + expansion)

| Feature | Description |
|---------|-------------|
| **Transcript generator** | GPA calculator, course list, credit hours, standard transcript PDF. For high schoolers approaching college. |
| **Multi-year records** | Archive and retrieve prior years. PA requires 2-year retention. |
| **MA compliance module** | Unique curriculum pre-approval workflow. District-specific requirements. |
| **SC/GA/WA modules** | Expand to fast-growing states. |
| **Co-op management tools** | Group attendance, shared field trip logging, multi-family reporting. |
| **Evaluator marketplace** | Connect families with verified evaluators in their state. Commission on bookings. |
| **Weekly digest email** | "This week: 22 hours logged, 3 subjects covered, you're 68% through your year." Retention hook. |

### ⚪ Full Scope (6-12 months — platform play)

| Feature | Description |
|---------|-------------|
| **All 50 states** | Full compliance engine nationwide. |
| **Lesson planning** | Integrate curriculum scheduling (compete with Homeschool Planet). |
| **Curriculum marketplace** | Recommend/sell curricula based on state requirements + style preference. |
| **AI tutor integration** | Connect AI tutoring (Khan Academy style) with automatic activity logging. |
| **Student portal** | Let older kids view assignments, mark complete. (Triggers COPPA considerations for <13.) |
| **Mobile native apps** | iOS + Android native (PWA first, native for retention). |
| **HSLDA integration** | Official partnership for state requirement data. |
| **College application package** | Portfolio + transcript + activity resume formatted for college admissions. |

---

## User Personas

### Persona 1: Sarah the Structured Planner

**"I just need to know I'm covering everything and that my records will hold up."**

| Attribute | Detail |
|-----------|--------|
| Age | 35-42 |
| Family | Married, 2-3 kids (grades 1-8), suburban |
| Income | $85K-$120K household |
| Education | Bachelor's degree |
| Homeschool style | Traditional/classical hybrid, boxed curriculum with supplements |
| Experience | 3rd year homeschooling |
| Why she homeschools | Academic quality + values alignment |
| Device | Laptop after bedtime (8:30-10 PM), iPhone during day for quick checks |
| Discovers tools via | Blog reviews, convention vendor halls, 2-3 trusted Facebook groups |
| Top frustration | Time management across 3 grade levels |
| Compliance emotion | Moderate anxiety — wants to do it right but finds paperwork tedious |
| Will pay | $8-12/mo if it replaces her spreadsheet and reduces compliance stress |
| Needs from HomeFolio | Weekly grid view, completion percentages, clean checklists, reliable document generation |
| Churn risk | Onboarding takes >15 minutes, or tool feels cluttered |

### Persona 2: Jess the Overwhelmed Newcomer

**"I just need someone to tell me what my state requires. I don't know what I don't know."**

| Attribute | Detail |
|-----------|--------|
| Age | 30-38 |
| Family | Married or single parent, 1-2 kids (grades K-5), urban/suburban |
| Income | $45K-$75K |
| Education | Some college |
| Homeschool style | Still figuring it out — currently school-at-home, drifting eclectic |
| Experience | <18 months. Did not plan to homeschool. |
| Why she homeschools | Pulled kids due to safety concerns, bullying, or bad teacher |
| Device | Primarily phone. Googles everything. Plans day-to-day. |
| Discovers tools via | Facebook groups (lurker), YouTube "day in the life" videos |
| Top frustration | Doesn't know what she doesn't know. Self-doubt is constant. |
| Compliance emotion | Terrified. "Am I going to get in trouble?" |
| Will pay | Only after trusting the tool via free tier. Then $8/mo gladly. |
| Needs from HomeFolio | Wizard onboarding, be told what to do, minimal choices, "you're on track" reassurance |
| Churn risk | Too many options visible at once, feels stupid, no immediate value |

### Persona 3: Maria the Neurodivergent Advocate

**"My kid learned more building a Lego robot than any worksheet. I just need to prove it to the state."**

| Attribute | Detail |
|-----------|--------|
| Age | 32-45 |
| Family | Married, 2-4 kids, at least one with ADHD/autism/dyslexia, suburban/rural |
| Income | $60K-$100K |
| Education | Bachelor's degree. May be neurodivergent herself. |
| Homeschool style | Eclectic, Charlotte Mason or unschooling influence. Rejects grade-level boxes. |
| Experience | 2-5 years |
| Why she homeschools | School system failed her kids. IEP wasn't followed. Advocacy. |
| Device | Laptop + tablet. Likes visual tools. Plans in micro-bursts. Late-night phone scrolling. |
| Discovers tools via | Neurodivergent homeschool Facebook groups, Reddit, Instagram |
| Top frustration | Kids don't fit grade-level boxes but state expects grade-level reporting |
| Compliance emotion | Minefield — fears assessments will trigger scrutiny |
| Will pay | $10-15/mo for a tool that genuinely understands flexible learning |
| Needs from HomeFolio | Retroactive logging, freeform activities, no grade-level assumptions, drag-and-drop, dark mode |
| Churn risk | Tool assumes linear progression, feels rigid, no accommodation for organic learning |

### Persona 4: Dana the Large-Family Veteran

**"I don't need a tutorial — I need a tool that handles six kids and prints a transcript a college will accept."**

| Attribute | Detail |
|-----------|--------|
| Age | 38-50 |
| Family | Married, 4-6 kids ages 4-16, rural/exurban, single income |
| Income | $75K-$130K |
| Education | Bachelor's or higher. Deeply religious (evangelical or Catholic). |
| Homeschool style | Classical or Charlotte Mason. Well-established curriculum. Older kids semi-independent. |
| Experience | 8+ years. Co-op leader. Advises newer families. |
| Why she homeschools | Lifestyle — religious instruction, family cohesion, academic excellence |
| Device | Desktop for serious planning (Sunday evenings). Phone for quick reference. |
| Discovers tools via | Convention vendor halls, trusted friends, private group email lists |
| Top frustration | Scale. Records for 5+ kids in binders, shoeboxes, scattered Google Docs. |
| Compliance emotion | Low anxiety (she knows the system) but high annoyance (tedious at scale) |
| Will pay | $12-20/mo for a tool that handles her whole family + college transcripts |
| Needs from HomeFolio | Bulk operations, multi-student views, transcript generator, power-user efficiency |
| Churn risk | Tool feels patronizing, learning curve doesn't pay off, company seems unstable |

---

## Design Guides

### Global Design Principles

**1. Calm authority.** HomeFolio is not another source of anxiety. It's the calm, competent friend who says "you're doing fine — here's what's next." Progress bars, green checkmarks, "on track" labels. Never use alarming language or red error states for non-critical items.

**2. Progressive disclosure.** Show the simple version first. Power features reveal on demand. Jess sees a checklist. Dana sees the same checklist but can expand into bulk operations and transcript settings.

**3. Mobile-first, desktop-complete.** Most quick interactions happen on phones (activity logging, checking status). Deep planning and document generation happen on desktop/laptop after bedtime. Both must be excellent.

**4. State-aware everything.** The moment a user selects their state, the entire product adapts — terminology, required subjects, hour requirements, deadlines, document templates. The user should never see requirements from another state.

**5. Respect expertise.** Don't explain what a seasoned homeschooler already knows. Provide contextual help for newcomers (tooltips, optional onboarding) without forcing veterans through tutorials.

---

### Design Guide A: "The Reassurer" (for Jess the Newcomer)

**Design philosophy:** Hand-holding without condescension. Every screen answers: "Am I doing this right?"

**Color palette:**
- Primary: Soft sage green (#7CB49E) — calm, natural, reassuring
- Secondary: Warm cream (#FDF6EC) — background warmth
- Accent: Soft gold (#D4A853) — achievement, progress, warmth
- Text: Charcoal (#2D3436) on light backgrounds
- Success: Muted green (#68B984)
- Warning: Warm amber (#F0A500) — never red
- Background: Off-white (#FAFAF7)

**Typography:**
- Headings: Inter or DM Sans — friendly, modern, highly readable
- Body: 16px minimum on mobile, 14px on desktop. 1.6 line-height.
- Never all-caps except button labels

**Layout patterns:**
- **Onboarding wizard**: 4-step flow with progress dots. Step 1: "What state are you in?" (map picker). Step 2: "How many students?" (add names + grades). Step 3: "What's your homeschool style?" (friendly cards — not required, helps personalization). Step 4: "Here's your compliance checklist" (instant personalized value).
- **Dashboard**: Single-column mobile, two-column desktop. Top card: "Your next deadline" with countdown and green/amber status. Below: per-child compliance progress rings. Bottom: quick-add activity log.
- **Compliance checklist**: Expandable accordion by requirement. Each item has: status icon (✅ done, 🟡 in progress, ⚪ not started), description in plain English (not legalese), "What does this mean?" expandable helper, action button ("Generate this document").
- **Activity logging**: Big "+" button always visible. Tap → enter subject (dropdown with state-required subjects pre-populated), description (1 line), hours (number pad), optional photo. Save in <30 seconds.
- **Document generation**: Wizard-style. "We'll generate your [document name]. Here's what we need from you." Pre-fill everything possible from existing data. Preview before export. "Download PDF" big green button.

**Emotional design cues:**
- Progress rings that fill up — visual dopamine
- "You're on track" badge on dashboard when all deadlines are green
- Weekly accomplishment summary: "This week: 24 hours logged, 5 subjects covered ✨"
- Micro-celebrations: confetti animation when a compliance milestone is completed (optional, can disable)
- Gentle language: "Looks like you haven't logged any math this week — no worries, here's how to catch up" not "WARNING: Math hours below requirement"

**Sample screen: Dashboard (mobile)**
```
┌─────────────────────────────┐
│  🏠 HomeFolio               │
│                              │
│  ┌────────────────────────┐  │
│  │ 📅 Next Deadline       │  │
│  │ NY Quarterly Report    │  │
│  │ Due June 30 · 67 days  │  │
│  │ Status: 🟢 On Track    │  │
│  └────────────────────────┘  │
│                              │
│  👧 Emma (Grade 3)          │
│  ████████████░░░  78%       │
│  612 / 900 hours             │
│                              │
│  👦 Liam (Grade 1)          │
│  ██████████░░░░░  65%       │
│  585 / 900 hours             │
│                              │
│  ┌────────────────────────┐  │
│  │ ✅ IHIP Filed          │  │
│  │ ✅ Q1 Report Submitted │  │
│  │ ✅ Q2 Report Submitted │  │
│  │ ✅ Q3 Report Submitted │  │
│  │ 🟡 Q4 Report (due 6/30)│  │
│  │ ⚪ Annual Assessment   │  │
│  └────────────────────────┘  │
│                              │
│         [ + Log Activity ]   │
│                              │
└─────────────────────────────┘
```

---

### Design Guide B: "The Power Tool" (for Dana the Veteran)

**Design philosophy:** Maximum information density with zero wasted clicks. She knows what she's doing — get out of her way.

**Color palette:**
- Primary: Deep navy (#1B2A4A) — authoritative, professional
- Secondary: Clean white (#FFFFFF) — crisp, no-nonsense
- Accent: Teal (#0EA5E9) — actionable elements, links, buttons
- Text: Near-black (#1A1A2E) on light, white on dark
- Success: Clear green (#22C55E)
- Warning: Orange (#F97316)
- Background: Cool gray (#F8FAFC)
- Table stripes: Lightest blue-gray (#F1F5F9)

**Typography:**
- Headings: Inter Semi-Bold — clean, professional, dense
- Body: 14px, 1.5 line-height — tighter for information density
- Monospace for hours/grades: JetBrains Mono or similar

**Layout patterns:**
- **Dashboard**: Multi-child overview as a data table. Columns: Student, Grade, Hours (bar), Subjects covered, Next action, Status. Sortable, filterable. Click student name → drill into details.
- **Bulk activity log**: Log the same activity (field trip, group read-aloud) across multiple children at once. Select children → enter activity → apply to all.
- **Multi-child calendar view**: Week grid showing all children's activities color-coded by student. At-a-glance "who did what today."
- **Transcript builder**: Course entry form — course name, credit hours, grade, year. Auto-calculates GPA (weighted/unweighted). Preview as official-looking transcript. Export PDF with school name, address, parent signature line.
- **Document batch export**: Select multiple documents → generate all as a zip. "Export all Q4 documents for all children."
- **Settings as configuration, not tutorial**: Minimal onboarding. State selector and student entry, then straight to dashboard. No wizard — she'll figure it out.

**Keyboard shortcuts** (desktop):
- `N` — new activity
- `S` — switch between students
- `D` — jump to today on calendar
- `E` — export current view

**Sample screen: Multi-child overview (desktop)**
```
┌──────────────────────────────────────────────────────────────────────┐
│  HomeFolio  │  Dashboard  │  Calendar  │  Documents  │  Transcripts │
├──────────────────────────────────────────────────────────────────────┤
│                                                                      │
│  2025-2026 School Year · Pennsylvania          [+ Add Student] [⚙]  │
│                                                                      │
│  ┌────────┬───────┬────────────────────┬──────────┬────────────────┐ │
│  │Student │ Grade │ Hours              │ Subjects │ Status         │ │
│  ├────────┼───────┼────────────────────┼──────────┼────────────────┤ │
│  │Hannah  │  10   │ ████████████░ 814  │ 8/8      │ 🟢 On track   │ │
│  │Caleb   │   8   │ ██████████░░ 723   │ 8/8      │ 🟢 On track   │ │
│  │Miriam  │   5   │ █████████░░░ 685   │ 7/8      │ 🟡 Missing PE │ │
│  │Elijah  │   3   │ ████████░░░░ 612   │ 8/8      │ 🟢 On track   │ │
│  │Ruth    │   1   │ ███████░░░░░ 540   │ 6/8      │ 🟡 Music, Art │ │
│  │Baby Noa│  Pre-K│      — n/a —       │   —      │ Not tracked   │ │
│  └────────┴───────┴────────────────────┴──────────┴────────────────┘ │
│                                                                      │
│  Upcoming: Evaluator review due Jun 30 (38 days)                     │
│  Action needed: Miriam needs PE documentation · Ruth needs Art/Music │
│                                                                      │
│  [ Bulk Log Activity ]  [ Generate All Documents ]  [ Export All ]   │
│                                                                      │
└──────────────────────────────────────────────────────────────────────┘
```

---

### Design Guide C: "The Flexible Canvas" (for Maria the Advocate)

**Design philosophy:** Organic, visual, non-judgmental. Her kids don't learn in straight lines — the tool shouldn't assume they do.

**Color palette:**
- Primary: Warm violet (#7C6DAF) — creative, calming, non-institutional
- Secondary: Soft peach (#FDDCB5) — warm, organic
- Accent: Dusty rose (#D4817F) — gentle action cues
- Text: Warm gray (#4A4458) on light
- Success: Soft lavender (#B8A9D6) — celebration without pressure
- Background: Warm off-white (#FBF8F4)
- Cards: White with subtle shadow, rounded corners (12px)
- Dark mode: Deep purple-black (#1A1625), muted violet accents

**Typography:**
- Headings: Nunito or Quicksand — rounded, friendly, non-institutional
- Body: 16px, generous line-height (1.7). Breathing room.
- Handwriting-style accent font for labels: optional Caveat or similar

**Layout patterns:**
- **Dashboard**: Timeline/feed view instead of grid. Shows recent activities as cards in reverse chronological order — like a social media feed of learning moments. Each card: photo (if attached), AI-generated description, subject tag, date, hours.
- **Activity logging**: "What did we learn today?" free-text prompt. Optional subject tagging (suggestions from AI based on description). Photo upload with AI auto-description. Retroactive logging: pick any past date from calendar picker. No required fields except date.
- **Compliance overlay**: Gentle, non-intrusive. Small badge in corner: "You're covering 6 of 8 required subjects this month." Tap to see which subjects need attention. Never blocks the main flow.
- **Freeform activity types**: Pre-built categories PLUS "custom" with user-defined labels. "Nature walk," "Lego engineering," "cooking chemistry" — all valid. AI maps these to state-required subject categories behind the scenes.
- **Subject mapping flexibility**: When AI auto-tags "baking cookies" as "Math" (fractions) and "Science" (chemistry), user can accept, change, or add subjects. The tool suggests; the parent decides.
- **Growth view**: Side-by-side comparison of work samples from beginning of year vs now. Visual evidence of progress for evaluators — auto-generated from earliest and latest entries per subject.
- **Dark mode**: Full dark mode with warm violet tones. Essential — Maria is often using this at 11 PM on her phone.

**Emotional design cues:**
- No grades unless the parent opts in. Default is narrative/descriptive.
- "Every day of learning counts" — no "behind" language ever.
- Celebrate variety: "You covered 12 unique activities this week across 6 subjects 🌿"
- Organic metaphors: growth, seasons, gardens — not factory/assembly-line language

**Sample screen: Activity feed (mobile, dark mode)**
```
┌─────────────────────────────┐
│  🏠 HomeFolio          🌙   │
│                              │
│  ┌────────────────────────┐  │
│  │ 📸 [photo of Lego bot] │  │
│  │                        │  │
│  │ Kai built a motorized  │  │
│  │ Lego robot with gear   │  │
│  │ ratios and programmed  │  │
│  │ it to navigate a maze  │  │
│  │                        │  │
│  │ 🏷 Engineering · Math  │  │
│  │ ⏱ 2.5 hrs · Apr 24    │  │
│  │            [Edit tags]  │  │
│  └────────────────────────┘  │
│                              │
│  ┌────────────────────────┐  │
│  │ 📸 [nature walk photo] │  │
│  │                        │  │
│  │ Identified 4 native    │  │
│  │ wildflower species on  │  │
│  │ our creek hike. Drew   │  │
│  │ field guide sketches.  │  │
│  │                        │  │
│  │ 🏷 Science · Art       │  │
│  │ ⏱ 1.5 hrs · Apr 23    │  │
│  └────────────────────────┘  │
│                              │
│  ┌ Subject coverage ──────┐  │
│  │ This month: 7/8 ✨     │  │
│  │ Tap to see details     │  │
│  └────────────────────────┘  │
│                              │
│    [ + What did we learn? ]  │
│                              │
└─────────────────────────────┘
```

---

### Design Guide Synthesis: How They Coexist

The key insight: **these aren't three separate apps.** They're three views of the same data, selected by user behavior and preferences.

```
Same data layer (activities, hours, documents, compliance rules)
                    │
          ┌─────────┼──────────┐
          │         │          │
    Checklist     Timeline    Table
      View         View       View
   (Jess)       (Maria)     (Dana)
```

**Implementation approach:**
1. **Onboarding sets the default view** based on answers: new + anxious = checklist view. Experienced + many kids = table view. Eclectic/unschooling = timeline view.
2. **User can switch anytime** via a view toggle (three icons: ☑️ 📱 📊).
3. **All three views read from and write to the same activity log and compliance engine.**
4. **Theming**: Light mode default (Jess/Dana). Dark mode toggle (Maria). Accent color follows the selected view's palette, or user can customize.

**Shared elements across all views:**
- Onboarding wizard (can be skipped by veterans)
- State compliance engine (adapts all views)
- Document generators (same output regardless of view)
- Activity log entry (same form, different presentation)
- Deadline reminders (same schedule, different urgency styling)
- PDF export (same templates)

---

## MVP Technical Architecture

```
┌─────────────────────────────────────────────────┐
│                   Frontend                       │
│  Next.js 14+ App Router · Tailwind · shadcn/ui  │
│  PWA (installable, works offline for logging)    │
│  Three view modes: Checklist / Timeline / Table  │
└──────────────────────┬──────────────────────────┘
                       │ API Routes
┌──────────────────────┴──────────────────────────┐
│                   Backend                        │
│  Next.js API Routes · TypeScript                 │
│  Clerk (auth) · Stripe (billing)                 │
│                                                  │
│  ┌──────────────┐  ┌──────────────────────────┐  │
│  │ Compliance   │  │ Document Generator        │  │
│  │ Engine       │  │                           │  │
│  │ YAML/JSON    │  │ PDF templates (React-PDF) │  │
│  │ per-state    │  │ AI narratives (GPT-4o)    │  │
│  │ rules        │  │ Photo descriptions        │  │
│  └──────────────┘  └──────────────────────────┘  │
│                                                  │
│  ┌──────────────────────────────────────────┐    │
│  │ PostgreSQL (Hetzner)                     │    │
│  │ users, students, activities, documents,  │    │
│  │ compliance_state, file_refs              │    │
│  └──────────────────────────────────────────┘    │
│                                                  │
│  ┌──────────────────────────────────────────┐    │
│  │ Object Storage (Hetzner/S3-compatible)   │    │
│  │ Uploaded photos, generated PDFs          │    │
│  └──────────────────────────────────────────┘    │
└─────────────────────────────────────────────────┘
```

---

## Quick Profitability Levers

| Lever | Impact | Effort |
|-------|--------|--------|
| **Launch before June 30** | Captures NY/PA panic season. Urgency-driven signups. | Build in 3 weeks. |
| **Free tier is genuinely useful** | Compliance checklist + deadline reminders at $0 → word-of-mouth growth | Low marginal cost |
| **$8/mo Essential hits the sweet spot** | Below Homeschool Moment ($12), above Homeschool Panda ($5), right at Homeschool Hall ($8) | Price validates immediately |
| **AI features are premium-only** | Free = manual logging. Paid = photo AI + narrative generation. Clear upgrade path. | AI cost is ~$0.02/user/mo |
| **Annual prepay discount** | $72/yr vs $96/yr ($8×12). 25% discount incentivizes commitment, reduces churn. | Cash flow boost |
| **NY quarterly reports = 4x engagement** | Q1, Q2, Q3, Q4 report generation brings users back every quarter. Natural retention. | NY-specific but high-value |
| **Evaluator season upsell** | May-June: "Generate your evaluator-ready portfolio in one click." Convert free → paid. | Timing-based marketing |
| **Back-to-school filing push** | July-August: "Generate your IHIP/NOI/Affidavit before the deadline." Second annual peak. | Seasonal campaign |
