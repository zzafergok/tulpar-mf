---
name: mobile-product-leadership
description: >
  Technical and product leadership framework for a 2–10 person mobile application
  team. Covers sprint planning, OKR cascade generation, technical debt management,
  code review culture, DORA metrics, market analysis, vision setting, and team
  scaling. Use when: sprint planning, technical debt prioritisation, OKR alignment,
  code review process, deployment process, team scaling, junior developer mentorship,
  engineering metrics, 1-on-1s, retrospectives, technology selection, architecture
  decisions, competitive analysis, or product roadmapping.
version: 2.0.0
---

# Mobile Product Leadership

> Technical and product leadership for a 2–10 person mobile app team:
> small but productive, growing but not complex.
> Covers both engineering management and product strategy in one place.

---

## Scope and Expectation Setting

This guide is for small teams that have shipped, or are about to ship, a mobile application. The technical lead typically both manages and writes code. Protect the balance: if more than 30% of the week is consumed by meetings and process tasks, something needs to be cut.

---

## 1. Weekly Rhythm

**Monday — Sprint Planning (45 min)**
Work for the next two weeks is ordered by priority. Effort estimated in hours, not story points. Dependencies and blockers identified before development begins.

**Wednesday — Technical Sync (30 min)**
Active development issues, blockers, and architectural decisions. Not a progress report — purpose is to resolve disagreements and remove blockers.

**Friday — Brief Week Review (20 min)**
Completed work reviewed. Unexpected technical debt or estimation divergences noted. Retrospective action items checked.

**Biweekly — Retrospective (45 min)**
Two questions: "What went well and should we repeat?" and "What should we change?" No more than three action items — any more will go unimplemented.

---

## 2. OKR Cascade (Company → Product → Team)

OKRs align the entire team to business goals. Cascade from top down, but build from the bottom up with team input.

### Cascade Framework

```
Company OKR
└── Product OKR (contributes to company goal)
    └── Team OKR (engineering/design/QA level)
        └── Individual Sprint Goals
```

### OKR Quality Checklist

**Objectives** must be:

- Qualitative and inspiring (not a metric)
- Achievable within the quarter
- Meaningful to the mobile product

**Key Results** must be:

- Measurable (number, percentage, date)
- Owned by a specific person or team
- Challenging but attainable (70% hit rate is healthy)

### Strategy Templates by Focus Area

**Growth Strategy:**

- O: Become the go-to app for [target segment]
- KR1: DAU grows from X to Y
- KR2: App Store rating reaches 4.5+
- KR3: D30 retention improves from X% to Y%

**Retention Strategy:**

- O: Make users unable to imagine their day without the app
- KR1: D7 retention improves from X% to Y%
- KR2: Session length increases by Z%
- KR3: Push notification opt-in rate reaches X%

**Revenue Strategy:**

- O: Reach sustainable unit economics
- KR1: LTV:CAC ratio reaches 3:1
- KR2: Trial-to-paid conversion reaches X%
- KR3: Annual plan uptake reaches X% of new subscribers

**Operational Strategy:**

- O: Ship faster without breaking things
- KR1: Lead time (commit → production) under 3 days
- KR2: Change failure rate below 15%
- KR3: MTTR for critical bugs under 4 hours

---

## 3. Technical Debt Management

Every piece of technical debt is assessed across two dimensions: **impact** (how much it slows development or generates defects) and **effort** (how long to fix).

| Impact / Effort | Low Effort                                  | High Effort                                     |
| --------------- | ------------------------------------------- | ----------------------------------------------- |
| **High Impact** | Fix this sprint                             | Add to backlog, address with next major feature |
| **Low Impact**  | Fix when touching the file (boy scout rule) | Defer or remove from consideration              |

Sprint capacity must reserve **15–20% for technical debt**. When this allocation is not maintained, debt accumulates to the point of becoming critical.

**Mobile-specific debt to watch:**

- Outdated Flutter/Dart SDK versions blocking new features
- Deprecated package versions (especially Riverpod, GoRouter, Dio)
- Navigation patterns that don't support deep linking
- Missing `dispose()` calls causing memory leaks
- Hardcoded strings blocking localisation

---

## 4. Code Review Culture

Code review is a knowledge-sharing environment, not a quality gate.

### Rules for the Reviewer

Every comment is labelled with one of three categories:

- **🚫 Blocking** — Must change before merge: security vulnerability, memory leak, incorrect business logic
- **💡 Suggestion** — Could improve but doesn't block: readability, alternative approach
- **❓ Question** — Asked for understanding, no blocking effect

When blocking comments exceed five, the PR is likely too large — discuss with author rather than resolve through review.

**Flutter-specific blocking items:**

- Missing `dispose()` on `AnimationController`, `StreamSubscription`, `TextEditingController`
- `setState()` called after `dispose()`
- Network calls inside `build()` method
- `const` constructors absent where applicable
- Platform-specific code without proper guards (`Platform.isIOS`)

### Rules for the PR Author

- Every PR serves a single purpose
- Changes exceeding 400 lines should be split
- Every PR description includes: what changed, why it changed, how it was tested
- A PR without a description is not ready for review

---

## 5. DORA Metrics (Adapted for Small Mobile Teams)

| Metric                          | Small Team Target           | Alarm Signal           |
| ------------------------------- | --------------------------- | ---------------------- |
| Deployment Frequency            | 1+ production push per week | Fewer than 1 per month |
| Lead Time (commit → production) | Under 3 days                | Over 2 weeks           |
| MTTR (detection → resolution)   | Under 4 hours for critical  | Over 1 day             |
| Change Failure Rate             | Under 15%                   | Over 30%               |

**Mobile-specific additions:**

- App Store review time: Track average, plan releases accordingly (typically 24–48 hrs)
- Crash-free rate: Target 99.5%+ (monitor via Firebase Crashlytics or Sentry)
- TestFlight → Production lag: Under 1 week for validated builds

---

## 6. Developer Experience

**Local setup target:** From `git clone` to running app in under 20 minutes.

```bash
git clone [repo]
cd [project]
make setup   # flutter pub get, build_runner, env setup
flutter run -t lib/main_development.dart
```

**CI/CD pipeline minimum (runs on every PR):**

- `flutter analyze`
- `flutter test`
- Debug build verification
- Total runtime under 5 minutes

**Production deployment additions:**

- Integration tests
- TestFlight / Internal Track distribution
- Manual approval gate before App Store submission

---

## 7. Market and Competitive Analysis

### Competitor Review Framework

For each competitor, examine four areas:

1. **App Store positioning** — Title, subtitle, first three screenshots. What is their primary message?
2. **Review pattern analysis** — Most frequently mentioned positives and negatives. These reveal product gaps you can exploit.
3. **Keyword overlap** — Which terms do they rank for? Where are they weak?
4. **Update frequency** — Last 6 months of release notes. What are they prioritising?

### Feature Prioritisation: RICE Framework

```
Score = (Reach × Impact × Confidence) / Effort

Reach:      Number of users affected per quarter
Impact:     massive=3x / high=2x / medium=1x / low=0.5x / minimal=0.25x
Confidence: high=100% / medium=80% / low=50%
Effort:     Person-months
```

**Value vs Effort Matrix for mobile features:**

```
              Low Effort    High Effort
High Value    QUICK WINS    BIG BETS
              [Do Now]      [Plan Carefully]

Low Value     FILL-INS      TIME SINKS
              [Maybe]       [Avoid]
```

---

## 8. Product Vision and Roadmap

### Vision Statement Template

```
For [target user] who [has this problem],
[App name] is a [category] that [key benefit].
Unlike [primary alternative], our product [differentiator].
```

### Roadmap Horizon Planning

- **Now (0–6 weeks):** Sprint-level, committed, detailed
- **Next (6–12 weeks):** Quarter-level, directional, high confidence
- **Later (12+ weeks):** Annual bets, exploratory, subject to change

**Communicate roadmap changes proactively.** Users, stakeholders, and team members need advance notice for deprioritisation decisions.

---

## 9. Team Communication

### 1-on-1 Meetings (Every 2 weeks, 30 min)

Not progress reports. Reserved for:

- Developer's blockers and career goals
- Team comfort and discomfort signals

Two standard questions every time:

1. "What is slowing you down most?"
2. "Is there something you'd like to work on in the coming month?"

### Asynchronous Communication as Default

Every architectural decision, tool selection, and process change recorded in writing — ADR, README update, or channel pin. A developer returning from leave should be able to catch up on decisions made in their absence.

### Decision Documentation

```markdown
## Decision: [Title]

**Date:** YYYY-MM-DD
**Context:** Why we needed to decide
**Decision:** What we chose
**Rationale:** Why we chose it over alternatives
**Consequences:** What changes, what trade-offs we accept
```

---

## 10. Growth and Hiring

The first response to capacity pressure is always to increase output with the existing team. Hire when:

1. Current team consistently operating above 90% capacity
2. This situation has persisted for more than two sprints

**Onboarding a junior developer:**

- Weeks 1–4: Read code, understand tests, observe PRs, small bug fixes only
- Week 5+: Independently completable small features with a designated senior reviewer
- This is responsible onboarding, not gatekeeping

---

## Pre-Delivery Checklist

**Sprint Planning**

- [ ] All items estimated in hours
- [ ] Dependencies identified
- [ ] 15–20% capacity reserved for tech debt

**OKR Review**

- [ ] Each KR is measurable with a specific number
- [ ] Each KR has a named owner
- [ ] Cascade from company → product → team is visible

**Code Review**

- [ ] Comments labelled (blocking/suggestion/question)
- [ ] PR size under 400 lines or split justified
- [ ] Flutter-specific checks completed

**Competitive Intelligence**

- [ ] Competitor App Store positioning reviewed last quarter
- [ ] RICE scores updated for new feature requests
- [ ] Roadmap communicated to stakeholders
