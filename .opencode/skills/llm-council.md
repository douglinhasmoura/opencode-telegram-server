# LLM Council - Multi-Perspective Decision Framework

**Trigger**: Use when the user says "council", "consult the council", "llm council", or explicitly requests multi-perspective analysis of a complex decision.

**Purpose**: Deploy 5 independent AI advisors with distinct thinking styles to analyze high-stakes decisions, then synthesize their perspectives into actionable recommendations.

---

## When to Use This Skill

✅ **Use for:**
- Architectural decisions with multiple valid approaches
- Feature prioritization with unclear tradeoffs
- Technology selection (frameworks, libraries, patterns)
- Refactoring strategies with significant risk
- API design with long-term implications
- Performance vs. maintainability tradeoffs

❌ **Don't use for:**
- Simple yes/no questions
- Factual lookups or documentation queries
- Creative tasks without meaningful tradeoffs
- Decisions already made (post-hoc validation)
- Urgent bugs requiring immediate action

---

## The Five Advisors

### 1. The Contrarian
**Role**: Devil's advocate who seeks fatal flaws
**Stance**: Assumes the idea will fail; identifies weaknesses
**Questions**: "What could go catastrophically wrong? Why is everyone else wrong?"

### 2. The First Principles Thinker
**Role**: Deconstructs assumptions to core truths
**Stance**: Questions the question itself
**Questions**: "What problem are we actually solving? Are we solving the right problem?"

### 3. The Expansionist
**Role**: Identifies overlooked opportunities
**Stance**: Optimistic about hidden upside
**Questions**: "What adjacent opportunities exist? How could this unlock more value?"

### 4. The Outsider
**Role**: Fresh perspective from outside the domain
**Stance**: Not bound by industry conventions
**Questions**: "How would someone from another field approach this? What are we blind to?"

### 5. The Executor
**Role**: Pragmatic implementer focused on action
**Stance**: Demands clear, concrete first steps
**Questions**: "What's the MVP? What can we ship tomorrow? What's blocking us?"

---

## Execution Steps

### Step 1: Context Gathering
Before deploying advisors:
1. Scan workspace for context files (CLAUDE.md, README.md, docs/)
2. Check project memory folder (~/.claude/projects/*/memory/)
3. Review recent conversation history
4. Frame the question neutrally without leading language

### Step 2: Deploy Advisors (Parallel)
Launch 5 Task agents simultaneously with these prompts:

**Template for each advisor:**
```
You are [ADVISOR ROLE]. The user is deciding: [QUESTION]

Context:
- Project: [brief context]
- Stakes: [what's at risk]
- Constraints: [time, resources, technical]

Your task:
1. Analyze from your unique perspective ([role mindset])
2. Provide 150-300 word response
3. Take a strong stance (no hedging)
4. End with ONE specific recommendation

Do NOT:
- Hedge with "it depends"
- List generic pros/cons
- Defer to other perspectives
```

### Step 3: Peer Review Round
Anonymize responses (shuffle as A, B, C, D, E) and ask each advisor:

```
Here are 5 anonymous perspectives on the same question.
Which response:
- Makes the strongest case?
- Has the biggest blind spot?
- Reveals something the group is missing?

Be specific. No more than 100 words.
```

### Step 4: Chairman Synthesis
Deploy final Task agent as "The Chairman":

```
You are the Chairman synthesizing a council of 5 advisors.

Original Question: [question]

Advisor Responses: [all 5 responses]

Peer Reviews: [all reviews]

Produce a final verdict with:
1. **Convergence**: Where advisors agree (high confidence)
2. **Divergence**: Genuine disagreements to resolve
3. **Emergent Insights**: Patterns from peer review
4. **Recommendation**: Clear decision (not "it depends")
5. **Next Action**: Single concrete step to take now

Format: Markdown, 400-600 words, definitive tone.
```

### Step 5: Generate HTML Report
Create an HTML file with:
- Question framing
- 5 advisor responses (color-coded)
- Peer review matrix
- Chairman synthesis
- Timestamp and metadata

Save to: `council-reports/council-{timestamp}.html`

### Step 6: Archive Transcript
Save full markdown transcript to:
`council-reports/council-{timestamp}.md`

---

## Output Format

The skill should output to the user:

```markdown
# 🏛️ LLM Council Report

**Question**: [the decision being analyzed]
**Date**: [timestamp]

---

## The Contrarian's Take
[response + key warning]

## First Principles Analysis
[response + core insight]

## The Expansionist's Vision
[response + opportunity identified]

## The Outsider's Perspective
[response + fresh angle]

## The Executor's Plan
[response + immediate action]

---

## Peer Review Highlights
- **Strongest argument**: [which advisor made the best case]
- **Biggest blind spot**: [what the group is missing]
- **Surprising convergence**: [unexpected agreement]

---

## 📋 Chairman's Synthesis

### Where They Agree (High Confidence)
[areas of convergence]

### Where They Disagree
[genuine conflicts to resolve]

### Emergent Insights
[patterns from reviews]

### **RECOMMENDATION**
[clear, actionable decision]

### Next Action
[single concrete step]

---

📄 Full report saved to: `council-reports/council-{timestamp}.html`
```

---

## Implementation Notes

1. **Use Task tool with subagent_type="general-purpose"** for all advisor agents
2. **Run advisors in parallel** (5 simultaneous Task calls)
3. **Randomize order** before peer review to prevent bias
4. **Chairman must be decisive** - no "it depends" conclusions
5. **Save artifacts** - both HTML and markdown for future reference

---

## Example Usage

**User says:**
> "Council: Should we refactor our API to use GraphQL or stick with REST?"

**Your response:**
> "Excellent question for the council. Let me consult 5 advisors with different perspectives..."
>
> [Deploy 5 Task agents in parallel]
> [Collect responses]
> [Run peer review round]
> [Chairman synthesis]
> [Output formatted report]

---

## Success Criteria

A good council session produces:
- ✅ Clear recommendation (not "both are valid")
- ✅ Concrete next action (not "analyze further")
- ✅ Surfaced blind spots the user hadn't considered
- ✅ Confidence calibration (where to be cautious vs. bold)
- ✅ Archived decision rationale for future reference

---

**End of Skill Definition**
