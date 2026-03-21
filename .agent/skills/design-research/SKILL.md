---
name: design-research
description: >
  Conducts user experience research to inform mobile product and design decisions.
  Reviews user data and analytics, analyzes App Store reviews, plans user research
  studies, and creates personas, customer segments, design principles, and
  research discussion guides. Use when: understanding who your users are, why
  they use the app, what jobs they're hiring the app to do, planning user
  interviews, synthesizing existing feedback, or defining design principles
  before starting UI work.

  SCOPE BOUNDARY:
  This skill answers "What should we build and for whom?" (research & strategy).
  For "How should it look and feel?" use mobile-ui-ux.
  For "How should we build it?" use mobile-architecture or flutter-implementation-planner.
version: 2.0.0
---

# Design Research — Mobile UX Research

> Research informs design. Design informs development. Always in this order.
> This skill produces insights, not interfaces.

---

## Skill Boundary

| Question                                     | Skill to Use                                           |
| -------------------------------------------- | ------------------------------------------------------ |
| **Who are our users and what do they need?** | ✅ **This skill** — design-research                    |
| **How should the app look and feel?**        | → mobile-ui-ux                                         |
| **How should we build this feature?**        | → mobile-architecture / flutter-implementation-planner |
| **What should we build next?**               | → game-changing-features                               |
| **How do we reach users?**                   | → mobile-gtm-strategy                                  |

---

## Core Methodology: Jobs-to-be-Done (JTBD)

Every research activity focuses on understanding what "job" users are hiring the app to do.

Research uncovers:

- **Functional jobs**: The practical tasks users need to accomplish
- **Emotional jobs**: How users want to feel or avoid feeling
- **Social jobs**: How users want to be perceived by others
- **Context**: The circumstances that trigger the job

---

## When to Start Here

Use this skill when:

- Starting a new product or major feature — before any wireframes
- User research or App Store review data exists but hasn't been synthesised
- Existing personas feel outdated or were never based on actual users
- Design decisions are being made from intuition rather than evidence
- Planning to run user interviews or usability studies

Do NOT use this skill when:

- Personas and design principles already exist and are recent (< 6 months)
- In active development sprint — come back after the sprint
- The team needs visual mockups (use mobile-ui-ux)

---

## Research Process

### 1. Scoping & Planning

**Before starting, inventory available resources:**

- Existing user data (analytics, Firebase, Mixpanel, Amplitude)?
- App Store reviews (export or scrape from AppFollow/Sensor Tower)?
- Support tickets or user emails?
- Previous user interviews or surveys?
- Competitor apps with visible review patterns?

**Define research questions:**

```markdown
## Research Questions

Primary:

- What job are users hiring [app] to do?
- When and where does this job typically arise?
- What are current pain points and workarounds?

Secondary:

- Who is the user who gets the most value?
- Who uses the app but shouldn't (wrong fit)?
- What would make a user recommend this app?
```

### 2. App Store Review Analysis

App Store reviews are free, abundant, and represent users who care enough to write. Mine them systematically.

**What to look for:**

- Patterns in 1–3 star reviews: What is consistently broken?
- Patterns in 4–5 star reviews: What is genuinely valued?
- Feature requests that appear 3+ times: What are users desperate for?
- Comparison mentions: What competitors are they coming from?

**Template:**

```markdown
## App Store Review Analysis — [App Name]

**Reviews analysed:** X (1-star: X, 2-star: X, 3-star: X, 4-star: X, 5-star: X)
**Date range:** YYYY-MM to YYYY-MM

### Top Pain Points (1–3 star reviews)

1. [Issue] — mentioned X times — Example quote: "..."
2. [Issue] — mentioned X times — Example quote: "..."

### Top Delighters (4–5 star reviews)

1. [Feature/Experience] — mentioned X times — Example quote: "..."
2. [Feature/Experience] — mentioned X times — Example quote: "..."

### Feature Requests (any rating)

1. [Request] — mentioned X times

### Competitive Mentions

- Coming from: [competitor] (X mentions)
- Switching to: [competitor] (X mentions)
```

### 3. Quantitative Data Analysis

When analytics data is available:

**Key mobile metrics to examine:**

- Onboarding completion rate (which step has the biggest drop-off?)
- Feature adoption (which features do <20% of users discover?)
- Session length and frequency distribution
- D1/D7/D30 retention by cohort and acquisition channel
- Crash-to-review correlation

**What the data tells us:**

```markdown
## Analytics Insights

Drop-off point: [Step X] of onboarding — [Y]% complete past this point
Implication: [What this suggests about user confusion or friction]

Feature blindspot: [Feature Y] — only [Z]% of users have used it once
Implication: [Discoverability issue or wrong ICP assumption]
```

### 4. User Interviews

**Recruiting criteria:**

- Users who actively use the app (not churned users for usability studies)
- Users who churned (for retention research)
- Users who fit the ICP but haven't downloaded yet (for acquisition research)
- Minimum 5 interviews to find patterns; 8–12 for confidence

**Discussion Guide Template:**

```markdown
# User Interview Discussion Guide — [Research Goal]

## Introduction (5 min)

- Thank participant
- Explain purpose: "We're trying to understand how you use [app], not to evaluate you"
- Get consent to record

## Context Questions (10 min)

Walk me through the last time you [core app action].

- What were you trying to accomplish?
- What triggered you to open the app then?
- What alternatives did you consider?

## Problem Exploration (20 min)

- What's the most frustrating part of [job-to-be-done] today?
- How did you handle this before [app] existed?
- If [app] disappeared tomorrow, what would you use instead?
- What would have to be true for you to recommend this app to someone?

## Feature Probing (if needed) (10 min)

- [Specific hypothesis to test]
- "Have you ever tried [feature X]?" → If no: why not / didn't know

## Closing (5 min)

- Is there anything important we haven't covered?
- Who else do you know who uses apps like this?
- Can we follow up with you?
```

### 5. Synthesis

After data collection, identify patterns using JTBD framework:

```markdown
## Synthesis Summary

### Core Jobs Identified

1. [Job statement: "When I [situation], I want to [motivation], so I can [outcome]"]
   Evidence: [quote + data point]

2. [Job statement]
   Evidence: [quote + data point]

### Underserved Jobs (opportunity)

1. [Job that current solution addresses poorly]
   Evidence: [pattern from reviews/interviews]

### Overserved Jobs (simplification opportunity)

1. [Job that is more complex than it needs to be]
   Evidence: [complexity complaints in reviews]
```

---

## Deliverable Formats

**File organisation:**

```
docs/design/{feature-name}-research-{MMDDYY}/
├── {feature-name}-personas.md
├── {feature-name}-customer-segments.md
├── {feature-name}-design-principles.md
└── {feature-name}-research-discussion-guide.md
```

### Personas

**Quality criteria — a good persona includes:**

- Name (fictional) and a one-sentence job title
- Primary JTBD (the main reason they use the app)
- Pain points with real user quotes (cite source: App Store review / interview)
- Success criteria ("I know it's working when...")
- Device and usage context (when/where they open the app)
- Tech comfort level (relevant for feature complexity)

**Template:**

```markdown
## [Name] — [Job Title / User Type]

> "[Direct quote from a real user that captures this persona's mindset]"

**Primary Job:** [One sentence — what they hire the app to do]

**Context:** [When and where they use the app — commute, desk, before bed?]

**Pain Points:**

- [Pain 1] — User quote: "..." (source: App Store review, MM/YYYY)
- [Pain 2] — User quote: "..."

**What success looks like:**
"[Outcome in their words]"

**Tech comfort:** High / Medium / Low
**Platform:** iOS / Android
**Usage frequency:** Daily / Weekly / Event-triggered
```

**Avoid:** Generic demographics without JTBD. "Sarah, 34, lives in Seattle, likes yoga" tells designers nothing.

### Customer Segments

Group users by behaviour, not demographics:

```markdown
## Customer Segments

| Segment | Size (est.)  | Primary Job | Characteristics | Design Implications          |
| ------- | ------------ | ----------- | --------------- | ---------------------------- |
| [Name]  | ~X% of users | [JTBD]      | [Behaviours]    | [What this means for the UI] |
```

### Design Principles

**Quality criteria — good design principles:**

- Specific to this product (not generic "be simple")
- Tied to a research insight
- Actionable (designers can use them to make decisions)
- Can resolve disagreements ("which option follows our principles?")
- 3–7 principles maximum

**Template:**

```markdown
## Design Principles — [Feature / Product]

### 1. [Principle Title]

_[Tagline — one sentence that makes this memorable]_

**Insight:** [What research finding does this come from?]
**In practice:** [One example of this principle in action]
**Not:** [What this principle rules out]
```

---

## Common Pitfalls

| Pitfall                           | Fix                                                                    |
| --------------------------------- | ---------------------------------------------------------------------- |
| **Solution-first research**       | Always start with "what problem?" before "what feature?"               |
| **Demographic-only personas**     | Add JTBD, context, and real quotes                                     |
| **Only interviewing happy users** | Include churned users for retention research                           |
| **Ignoring App Store reviews**    | Free, abundant signal. Start there.                                    |
| **Analysis paralysis**            | Timebox research. Initial insights after 5 interviews. Validate later. |
| **Generic design principles**     | Each principle should be traceable to a specific finding               |
| **Research that sits in a deck**  | Connect every finding to a design decision or backlog item             |

---

## Handoff to Design

After completing research, produce a brief handoff document:

```markdown
## Research → Design Handoff

**Key finding for designers:**
[1–3 things every designer touching this feature must know]

**Primary user:** [Persona name] doing [JTBD]

**Design principles to apply:**

1. [Principle 1]
2. [Principle 2]

**Open questions for design to answer:**

- [Question that research revealed but didn't resolve]

**Next skill:** mobile-ui-ux → [specific component or flow to design first]
```
