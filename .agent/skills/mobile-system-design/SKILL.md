---
name: mobile-system-design
description: >
  Mobile application-focused system design and architectural decision framework.
  Domain discovery with EventStorming, ADR (Architecture Decision Record)
  templates, trade-off analysis, and mobile-backend integration architecture.
  Use when: designing a new feature or service, making architecture decisions,
  domain modelling, defining offline-first strategy, API design, push
  notification architecture, feature flags, A/B test infrastructure, or
  writing architecture documentation.
version: 1.0.0
allowed-tools: Read, Glob, Grep
---

# Mobile System Design

> Architecture + EventStorming + ADR — structuring and documenting architectural
> decisions for mobile applications and their backend services.

---

## When to Use This Skill

Invoke this skill in the following situations:

- Before designing a new feature or service
- At an architectural decision point (which approach and why)
- When defining an offline-first, push notification, or sync strategy
- When establishing an API contract between the backend and the mobile client
- When formalising a technical debt or refactoring decision in writing

**Core principle:** Complexity is not introduced until it is proven necessary. The simplest working solution is always the first candidate.

---

## Questions to Ask Before Starting

Make no assumptions. If any of the following are unclear, ask first:

| Question                                 | Affected Decision Area                        |
| ---------------------------------------- | --------------------------------------------- |
| Platform: iOS / Android / both?          | Offline strategy, push architecture           |
| Backend: existing API or greenfield?     | Contract design, versioning                   |
| Estimated user count (first six months)? | Scaling decisions                             |
| Is real-time data required?              | WebSocket vs polling vs SSE                   |
| Is offline use a requirement?            | Sync, conflict resolution                     |
| Team size?                               | Mono-repo vs multi-repo, ownership boundaries |

---

## Architectural Decision Process (4 Steps)

### Step 1 — Distinguish Requirements

Functional requirements describe what the application must do: "Users must be able to save notification preferences." Non-functional requirements describe how it must do it: "Preferences must be readable while offline" or "Synchronisation must complete in under three seconds." Constraints define what cannot be done: "User data must not leave the country due to data residency regulations."

### Step 2 — Evaluate Alternatives

Compare at least two options for every significant decision:

```
Decision: "Offline data synchronisation strategy"

Option A — Last-Write-Wins (LWW)
  Pros:  Simple, no conflicts
  Cons:  Risk of data loss; user changes can be silently overwritten
  When appropriate: When a single authoritative source exists

Option B — Operation-Based CRDT
  Pros:  Conflict-free merging, ideal for offline-first
  Cons:  Complex implementation, larger payload
  When appropriate: Collaborative editing, note-taking applications

Option C — Server-Authoritative Sync
  Pros:  Guaranteed consistency, straightforward to debug
  Cons:  Network dependency, latency
  When appropriate: Financial data, security-critical operations

→ Decision: Option C + optimistic UI (immediate user feedback)
```

### Step 3 — Write an ADR

### Step 4 — Review Outcomes

Every ADR is revisited four to eight weeks later to assess whether the results met expectations.

---

## ADR Template

```markdown
# ADR-[number]: [Decision Title]

**Date:** YYYY-MM-DD
**Status:** Draft | Accepted | Rejected | Superseded by ADR-XX
**Decision Maker:** [Name / Team]

## Context

[The technical or business situation that makes this decision necessary.
Assumptions and constraints are stated here.]

## Decision

[What will be done, stated definitively.
"We have decided to use X because..."]

## Alternatives Considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| A      |      |      |
| B      |      |      |

## Consequences

Positive:

- [Expected benefit 1]

Negative / Accepted Trade-offs:

- [Accepted trade-off]

## Validation Criterion

[How will we know in eight weeks that this decision was correct?]
```

---

## EventStorming for Domain Discovery

EventStorming is used to understand a domain before designing a large feature. It is accessible to the entire team, not only to architects.

### Colour Code (adapted for Mermaid)

Orange represents a domain event — something that happened in the past and cannot be undone. Blue represents a command — the action that triggered an event. Yellow represents an actor — the user or system that issued the command. Purple represents an aggregate — the business object that holds state. Pink represents a policy — the rule that connects an event to a command. Red represents a hotspot — an area of uncertainty or open questions.

### Example: Application Onboarding Flow

```mermaid
flowchart LR
  classDef event     fill:#ff9800,stroke:#e65100,color:#000
  classDef command   fill:#2196f3,stroke:#0d47a1,color:#fff
  classDef actor     fill:#ffeb3b,stroke:#f57f17,color:#000
  classDef aggregate fill:#4caf50,stroke:#1b5e20,color:#fff
  classDef hotspot   fill:#f44336,stroke:#b71c1c,color:#fff
  classDef policy    fill:#e91e63,stroke:#880e4f,color:#fff

  U[User]:::actor
  C1[Register]:::command
  E1[Account Created]:::event
  A1[User]:::aggregate
  P1[Send Welcome Email]:::policy
  C2[Verify Email]:::command
  E2[Email Verified]:::event
  H1[? When to request push permission?]:::hotspot

  U --> C1 --> E1 --> A1
  E1 --> P1 --> C2 --> E2
  E1 -.->|question| H1
```

---

## Mobile Architecture Patterns

### Offline-First Strategy Selection

Different application types call for different sync strategies. Content reading applications suit a cache-first approach, also known as Stale-While-Revalidate. Social and messaging applications work well with optimistic UI backed by an event queue. Financial and payment applications should be online-only, as security takes precedence over UX. Productivity applications such as note-taking or task management are well served by CRDT or an operation log. E-commerce shopping carts can use a local cart that syncs to the server on checkout.

### API Versioning Strategy

API versioning is critical for mobile applications because the App Store approval process means users cannot be updated instantly.

Maintain support for old clients for a minimum of six months. Adding new fields to a response is not a breaking change; deleting or renaming existing fields is. Use either URL versioning (`/v1/`, `/v2/`) or header-based versioning (`Accept: application/vnd.app.v2+json`). Provide advance warning for deprecated endpoints using the `Deprecation` and `Sunset` response headers.

### Push Notification Architecture

```
                    ┌──────────────┐
                    │  Application │
                    │   Backend    │
                    └──────┬───────┘
                           │ Register device token + user ID
                    ┌──────▼───────┐
                    │  FCM / APNs  │
                    └──────┬───────┘
           ┌───────────────┼───────────────┐
    ┌──────▼──────┐  ┌─────▼──────┐  ┌────▼──────┐
    │   Android   │  │    iOS     │  │    Web    │
    └─────────────┘  └────────────┘  └───────────┘
```

On the mobile side: re-send the token to the backend on every session start (tokens can be refreshed); handle foreground, background, and terminated states; parse the deep link payload and navigate to the correct screen; keep user notification preferences in sync between the device and the backend.

### Feature Flag Infrastructure

```dart
class FeatureFlagService {
  FeatureFlagService(this._remoteConfig);
  final RemoteConfig _remoteConfig;

  // Default values always defined — works without a network connection
  static const _defaults = {
    'new_checkout_flow':  false,
    'ai_recommendations': false,
    'dark_mode_v2':       true,
  };

  bool isEnabled(String flag) => _remoteConfig.getBool(flag);

  Future<void> initialize() async {
    await _remoteConfig.setDefaults(_defaults);
    await _remoteConfig.fetchAndActivate();
  }
}

// Widget usage
if (featureFlags.isEnabled('new_checkout_flow'))
  const NewCheckoutScreen()
else
  const LegacyCheckoutScreen(),
```

---

## System Design Validation Checklist

The following questions must be answered before any architectural decision is finalised.

**Simplicity.** Was a simpler alternative considered? Does the chosen level of complexity address a current requirement?

**Data.** Has the offline scenario been defined? Is there a conflict resolution strategy? Is personal data handled in compliance with privacy regulations, and in which layer?

**API and integration.** Has an API versioning strategy been determined? How long will old client support be maintained? Are timeout, retry, and circuit-breaker behaviours defined?

**ADR.** Has the decision been written down? Are rejected alternatives and their rationale documented? Has a validation criterion been specified?
