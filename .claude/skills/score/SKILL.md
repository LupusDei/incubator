---
name: score
description: Evaluates and scores a business proposal on 5 dimensions, creates a linked Adjutant proposal for lifecycle tracking, and updates the proposal's frontmatter with the scoring results.
---

# Score

Evaluate a business proposal and score it across 5 dimensions. This is the fourth stage of the Incubator pipeline: DISCOVER > RESEARCH > PROPOSE > **SCORE** > WAREHOUSE. The skill reads the full proposal, performs a critical assessment, creates a linked Adjutant proposal, scores it via the Adjutant MCP server, and updates the proposal file's frontmatter.

## Usage

```
/score <proposal-path-or-domain>
```

**Arguments:**
- `<proposal-path-or-domain>` — Either a file path to the proposal (e.g., `knowledge/proposals/freshstack.md`) or a domain string (e.g., `vertical-farming`) to look up in the index.

**Examples:**
```
/score knowledge/proposals/freshstack.md
/score vertical-farming
```

## Instructions

### Step 0: Parse Arguments and Find the Proposal

1. If the argument looks like a file path (contains `/` or ends in `.md`), use it directly. Verify the file exists. If it does not, report the error and stop.

2. If the argument is a domain string, read `knowledge/index.json` and find the entry where:
   - `type` is `"proposal"`
   - `domain` matches the argument (case-insensitive)

   If exactly one match is found, use its `path` field. If zero matches are found, report the error and stop. If multiple matches are found, list them and ask the user to specify.

3. Read the full proposal file. Parse both the YAML frontmatter and the markdown body.

4. Verify the proposal has a `status` of `draft` or `under_review`. If the proposal is already `scored`, `accepted`, `archived`, or `rejected`, warn the user and ask whether to re-score. If they decline, stop.

### Step 1: Evaluate the Proposal on 5 Dimensions

Read the entire proposal carefully. For each dimension below, assign an integer score from 0 to 100. Be a **harsh but fair critic** — scores should reflect genuine assessment, not cheerleading. Most honest scores will land between 30 and 75. A score above 80 should be rare and reserved for exceptionally well-supported proposals.

#### Dimension 1: Market Validation (maps to Adjutant's `historicalSuccess`)

Evaluate how well-supported the market claims are:
- Are TAM/SAM/SOM figures backed by cited research, or are they handwaving?
- Do the customer personas feel real and specific, or generic?
- Is there evidence of actual demand (signals, surveys, existing spending)?
- Are growth projections grounded in data or wishful thinking?

**Scoring guide:**
- **0-20**: No market data. Claims are unsupported assertions.
- **20-40**: Some figures cited but sources are weak, old, or missing. Personas are generic.
- **40-60**: Market sizing is present with some sourcing. Personas are reasonable. Some gaps.
- **60-80**: Strong market data with credible sources. Clear demand evidence. Specific personas.
- **80-100**: Exceptional — primary research, multiple corroborating sources, validated demand.

#### Dimension 2: Feasibility (maps to Adjutant's `codebaseAlignment`)

Evaluate whether this can actually be built with the proposed resources:
- Is the tech stack appropriate for the problem?
- Is the timeline realistic given the effort level and team size?
- Are build-vs-buy decisions sensible?
- Are there critical dependencies that could block progress?
- Does the cost analysis add up?

**Scoring guide:**
- **0-20**: Proposal is technically infeasible or wildly underestimates effort.
- **20-40**: Significant feasibility concerns — timeline too aggressive, missing key capabilities, or cost estimates unrealistic.
- **40-60**: Feasible but with notable gaps — some technical unknowns, tight timeline, or optimistic cost assumptions.
- **60-80**: Solid feasibility — realistic timeline, appropriate tech choices, honest cost estimates.
- **80-100**: Exceptionally well-planned — clear technical path, conservative estimates, contingencies built in.

#### Dimension 3: Spec Clarity (maps to Adjutant's `specClarity`)

Evaluate whether the proposal is specific enough to act on:
- Are costs broken down concretely, or just rough estimates?
- Are milestones specific with clear deliverables and durations?
- Are risks enumerated with concrete mitigations, or vague hand-waves?
- Could an engineer start building from this spec?
- Are open questions identified honestly?

**Scoring guide:**
- **0-20**: Vague, high-level idea with no actionable detail.
- **20-40**: Some structure but major sections are thin or use placeholder language.
- **40-60**: Reasonable detail in most sections. Some areas need more specificity.
- **60-80**: Well-specified. Clear milestones, concrete costs, specific risks and mitigations.
- **80-100**: Implementation-ready. Every section is detailed, quantified, and actionable.

#### Dimension 4: Risk Assessment (maps to Adjutant's `riskAssessment`)

Evaluate the quality of risk identification and mitigation. **Higher score = lower risk / better risk management:**
- Are the right risks identified (market, technical, execution, regulatory)?
- Are severity ratings honest?
- Are mitigations concrete and actionable, or "we'll figure it out"?
- Are there obvious risks that are NOT mentioned?
- Is there a go/no-go gate or kill criteria?

**Scoring guide:**
- **0-20**: No risk analysis, or risks are dismissed without thought.
- **20-40**: Some risks listed but mitigations are vague. Major blind spots.
- **40-60**: Reasonable risk coverage. Most mitigations are concrete. Some gaps.
- **60-80**: Thorough risk analysis with credible mitigations. Go/no-go criteria present.
- **80-100**: Exceptional — comprehensive risk register, quantified impact, tested mitigations.

#### Dimension 5: Reviewer Consensus (maps to Adjutant's `reviewerConsensus`)

Your judgment call — would a reasonable, business-minded reviewer agree this is a viable opportunity worth pursuing?
- Does the overall narrative hold together?
- Is the opportunity compelling relative to the effort and capital required?
- Would you put your own time or money into this?
- Are the open questions manageable, or do they represent fundamental unknowns?

**Scoring guide:**
- **0-20**: Fundamentally flawed. Would not recommend to anyone.
- **20-40**: Interesting kernel but too many problems. Needs major rework.
- **40-60**: Viable with reservations. Some sections need strengthening.
- **60-80**: Solid opportunity. Would recommend with caveats.
- **80-100**: Compelling. Clear path to value. Would enthusiastically recommend.

### Step 2: Check for Low-Score Warnings

After scoring all 5 dimensions, check if any dimension scored **below 40**. For each dimension below 40, prepare a specific warning explaining:
- What is weak about that dimension
- What concrete improvements would raise the score
- Whether this weakness is a potential deal-breaker

### Step 3: Create Adjutant Proposal

Use the `create_proposal` MCP tool with the following parameters:
- **title**: The proposal's `title` from its frontmatter
- **description**: A 2-3 sentence summary of the proposal, followed by: `\n\nFull proposal: <file-path-relative-to-repo-root>`
- **type**: `"product"`
- **project**: `"incubator"`

Capture the returned proposal UUID from the response.

### Step 4: Score the Adjutant Proposal

Use the `score_proposal` MCP tool with the following parameters:
- **proposalId**: The UUID returned from Step 3
- **historicalSuccess**: The Market Validation score from Step 1
- **codebaseAlignment**: The Feasibility score from Step 1
- **specClarity**: The Spec Clarity score from Step 1
- **riskAssessment**: The Risk Assessment score from Step 1
- **reviewerConsensus**: The Reviewer Consensus score from Step 1

### Step 5: Update the Proposal Frontmatter

Edit the proposal file's YAML frontmatter:
1. Set `status` to `scored`
2. Set `adjutant_proposal_id` to the UUID returned from Step 3

Do NOT modify any other frontmatter fields or the body content.

### Step 6: Rebuild the Knowledge Index

Run the index builder to reflect the updated proposal status:

```bash
scripts/build-index.sh
```

Verify the script exits successfully.

### Step 7: Report Results

Output a structured summary:

```markdown
## Score Report: <proposal title>

**Adjutant Proposal ID**: <UUID>
**File**: <file path>

### Dimension Scores

| Dimension            | Score | Adjutant Field      |
|----------------------|-------|---------------------|
| Market Validation    | XX    | historicalSuccess   |
| Feasibility          | XX    | codebaseAlignment   |
| Spec Clarity         | XX    | specClarity         |
| Risk Assessment      | XX    | riskAssessment      |
| Reviewer Consensus   | XX    | reviewerConsensus   |

**Overall Average**: XX

### Warnings
<List any dimensions that scored below 40, with specific concerns and improvement suggestions. If none, state "No critical warnings.">

### Overall Assessment
<2-4 sentences summarizing the proposal's strengths and weaknesses. Be direct and honest. State whether this proposal should advance, needs rework, or should be shelved.>
```

## Key Principles

- **Harsh but fair**: Your job is to find weaknesses, not to validate the author's optimism. A low score with honest feedback is more valuable than a high score that ignores problems. Most proposals should score between 30 and 75 on most dimensions.
- **Evidence over narrative**: A compelling story with no data scores lower than a dry proposal with solid numbers.
- **Specificity in feedback**: When a dimension scores low, explain exactly what is missing and what would improve it. Vague criticism is as useless as vague proposals.
- **Dimension independence**: Score each dimension on its own merits. A proposal can have excellent market validation but terrible feasibility, or vice versa.
- **Adjutant linkage is mandatory**: Every scored proposal must have a linked Adjutant proposal. This enables lifecycle tracking through the General's pipeline.
- **Schema compliance**: After updating frontmatter, the proposal must still conform to `schemas/proposal.schema.md`. Only modify the `status` and `adjutant_proposal_id` fields.
- **Idempotent re-scoring**: If a proposal has already been scored, warn the user but allow re-scoring if they confirm. Create a new Adjutant proposal for the re-score (do not attempt to update the old one).
