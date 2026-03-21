---
name: mobile-team-lead
description: >
  Technical leadership framework for a 2–10 person mobile application team.
  Sprint planning, technical debt management, developer experience, code review
  culture, DORA metrics, engineering decisions, and team communication.
  Use when: sprint planning, technical debt prioritisation, code review process,
  deployment process, team scaling, junior developer mentorship, engineering
  metrics, 1-on-1s, retrospectives, technology selection, architecture decisions.
version: 1.0.0
allowed-tools: Read, Glob, Grep
---

# Mobile Team Lead

> Technical leadership for a 2–10 person mobile app team:
> small but productive, growing but not complex.

---

## Scope and Expectation Setting

This guide is not for large engineering organisations. It is written for small teams that have shipped, or are about to ship, a mobile application.

In small teams, the technical lead typically both manages and writes code. In this dual-track model, the most important thing to protect is the balance: if more than 30% of the week is consumed by meetings and process tasks, something needs to be cut.

---

## 1. Weekly Rhythm

A sustainable team rhythm allows decisions to flow without requiring a meeting for every question.

**Monday — Sprint Planning (45 min).** The work for the next two weeks is ordered by priority. Estimated effort is assigned to each item in hours, not story points. Dependencies and blockers are identified before development begins.

**Wednesday — Technical Sync (30 min).** Active development issues, blockers, and architectural decisions are discussed. This meeting is not a progress report. Its purpose is to resolve disagreements and remove blockers.

**Friday — Brief Week Review (20 min).** Completed work is reviewed. Unexpected technical debt or estimation divergences are noted. Any retrospective action items are checked.

**Biweekly — Retrospective (45 min).** Two questions frame the session: "What went well and should we repeat?" and "What should we change in the next sprint?" No more than three action items are agreed upon — any more will go unimplemented.

---

## 2. Technical Debt Management

Technical debt is unavoidable. The problem is not accumulating it; the problem is ignoring it.

Every piece of technical debt is assessed across two dimensions: impact (how much it slows down development or generates defects) and effort (how long it will take to fix). Debt with high impact and low effort is resolved within the current sprint. High-impact, high-effort debt is added to the backlog and addressed alongside the next major feature. Low-impact, low-effort debt is fixed when the relevant file is touched — the "boy scout rule." Low-impact, high-effort debt is deferred or removed from consideration.

Sprint capacity must reserve between 15% and 20% for technical debt and infrastructure work. When this allocation is not maintained, debt accumulates to the point of becoming critical. The practice of opportunistic cleanup — improving a file when it is already being modified for another reason — compounds into significant progress over time.

---

## 3. Code Review Culture

Code review is a knowledge-sharing environment, not a quality gate. This distinction is fundamental to team culture.

**Rules for the reviewer.** Every comment is labelled with one of three categories. A blocking comment identifies something that must change before the PR is merged: a security vulnerability, a memory leak, or incorrect business logic. A suggestion identifies something that could be improved but does not block the merge: a readability improvement or an alternative approach. A question is asked for understanding or learning purposes and has no blocking effect. When the number of blocking comments exceeds five, the PR is likely too large — this should be discussed with the author rather than resolved through review.

**Rules for the PR author.** Every PR serves a single purpose. Changes exceeding 400 lines should be split. Every PR description includes three pieces of information: what changed, why it changed, and how it was tested. A PR without a description is not ready for review.

---

## 4. DORA Metrics (Adapted for Small Teams)

DORA metrics were developed for large organisations but provide meaningful reference points for small teams as well.

| Metric                          | Small Team Target                 | Alarm Signal           |
| ------------------------------- | --------------------------------- | ---------------------- |
| Deployment Frequency            | 1+ production push per week       | Fewer than 1 per month |
| Lead Time (commit → production) | Under 3 days                      | Over 2 weeks           |
| MTTR (detection → resolution)   | Under 4 hours for critical issues | Over 1 day             |
| Change Failure Rate             | Under 15%                         | Over 30%               |

Tracking these metrics requires no complex tooling. A 10-minute weekly review is sufficient: how many times did the team deploy in the last two weeks, how many times was a deployment rolled back, and what was the average lead time?

---

## 5. Developer Experience

Poor developer experience slows down even the best developers.

**Local development setup.** When a new developer joins, they should be able to reach a working application with a single command. Failing this target unnecessarily extends onboarding time.

```bash
# Target: from repo clone to running app in under 20 minutes
git clone [repo]
cd [project]
make setup   # Install dependencies, create env file, launch emulator
```

**CI/CD pipeline.** The minimum automated process that runs on every PR includes lint and format checks, unit tests, and a debug build verification. The total runtime should not exceed five minutes. Long pipelines are bypassed; that defeats their purpose.

For production deployments, additional checks are warranted: integration tests, a test flight to TestFlight or the Internal Track, and a manual approval step.

---

## 6. Technology Selection Framework

Before adding a new library or tool, four questions are answered. The maintenance status question asks when the last commit was made, whether the issue and PR backlog is manageable, and whether the project has a sponsor or company behind it. The community size question asks about the download count on pub.dev or npm, and whether answered questions exist on Stack Overflow. The dependency cost question asks how many additional transitive dependencies are introduced and what the impact on app size will be. The alternative question asks whether the platform's native API already addresses the need, and how long it would take to write a custom implementation versus the ongoing maintenance it would require. The answers to these questions are recorded briefly in a decision document.

---

## 7. Team Communication

**1-on-1 meetings.** Held every two weeks, 30 minutes per person. These meetings are not progress reports. They are reserved for the developer's blockers, career goals, and anything they feel comfortable or uncomfortable about within the team. Two standard questions are asked every time: "What is slowing you down most?" and "Is there something you would like to work on in the coming month?"

**Asynchronous communication as the default.** In small teams, decisions are frequently made in conversation and then lost. Every architectural decision, tool selection, and process change should be recorded in writing — through an ADR, a project README update, or a channel pin. A developer returning from a week of leave should be able to catch up on decisions made in their absence. If that is not possible, documentation is insufficient.

---

## 8. Growth and Hiring

The first response to capacity pressure is always to increase output with the existing team. The right time to hire is when two conditions are met simultaneously: the current team is consistently operating above 90% of its capacity, and this situation has persisted for more than two sprints.

**Mentoring a junior developer.** A junior developer should not write production code during the first four weeks. This is not gatekeeping — it is responsible onboarding. Instead, the first four weeks are spent reading code, understanding tests, observing pull requests, and handling small bug fixes. From week five, independently completable small features are assigned. A designated senior reviewer is assigned to each feature.
