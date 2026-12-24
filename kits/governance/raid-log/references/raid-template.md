# RAID log template

Reference for `raid-log`. One file at `paths.raid`, with these sections in this order. A section without items keeps its heading and the line "None recorded."

```markdown
# RAID log: <project name>

Last review: <YYYY-MM-DD, or "none yet">

## Risks

| ID | Risk | Category | Impact | Likelihood | Response | Mitigation | Trigger | Owner | Next review | Status | Source | State |
|---|---|---|---|---|---|---|---|---|---|---|---|---|

## Assumptions

| ID | Assumption | If wrong | Owner | Validate by | Status | Source | State |
|---|---|---|---|---|---|---|---|

## Issues

| ID | Issue | Impact | Action | Owner | Due | Status | Source | State |
|---|---|---|---|---|---|---|---|---|

## Dependencies

| ID | Dependency | On whom / what | Needed by | Owner | Status | Source | State |
|---|---|---|---|---|---|---|---|

## Decisions

| ID | Decision | Decided by | Date | Rationale | Status | Source | State |
|---|---|---|---|---|---|---|---|

## Decision details

### DEC-xx <title>
```

IDs: `RSK-01`, `ASM-01`, `ISS-01`, `DEP-01`, `DEC-01`, each type with its own sequence.

## Status and State

Two columns, two questions.

| Column | Question | Values |
|---|---|---|
| `Status` | Is the entry agreed? | `Proposed`: drafted, not confirmed. `Confirmed`: the PM confirmed it, or for a `DEC` its decision maker. `Open`: contradictory or incomplete, with a question |
| `State` | Where does it stand? | See below |

| Type | Still running | Finished |
|---|---|---|
| Risk | `Active` | `Occurred` (names the `ISS`), `Closed` |
| Assumption | `Active` | `Valid`, `Invalid` |
| Issue | `Active` | `Resolved`, `Accepted` (names the `DEC`) |
| Dependency | `Active` | `Met`, `Missed` (names the `ISS`) |
| Decision | `Pending`, `In force` | `Superseded` (names the new `DEC`), `Expired`, `Rejected` |

- A new item starts as `Active`, a decision as `Pending`. A `DEC` is `In force` only when its `Status` is `Confirmed`.
- A finished state carries its date and a reason or link in the same cell: `Closed 2027-02-10: API access received (DEP-01)`, `Occurred 2027-02-10 → ISS-02`.
- `Accepted` issues are not finished for the users: they stay in the known issues of the release until the fix is released, then become `Resolved`.
- Finished rows stay where they are.

## Rating

Impact and likelihood are `H`, `M` or `L`. Use the project's own scale when the context or plan defines one.

| Impact | Likelihood H | Likelihood M | Likelihood L |
|---|---|---|---|
| H | High | High | Medium |
| M | High | Medium | Low |
| L | Medium | Low | Low |

Say in one phrase why, as part of the risk or the source: "H: moves the contract date". Impact is measured on scope, dates, cost, quality, users or compliance, whichever is worst. No amounts. An issue has an impact only.

**Response**: `Avoid` (change the plan so that it cannot happen), `Reduce` (make it less likely or less harmful), `Transfer` (someone else carries it, by agreement), `Accept` (live with it; for a risk rated High this is a `DEC`).

## Categories

Scope · Schedule · People and capacity · Client dependencies · Third parties and integrations · Data and security · Legal and compliance · Technology · Commercial · Handover.

For `internal` work, read "Client dependencies" as dependencies on other departments. A commercial risk describes the situation and points to the contract clause, without amounts.

## Owner, dates, source

- **Owner**: one named person who follows the item, not a team or a role. `To be named` counts as a gap from the first review on.
- **Dates**: `YYYY-MM-DD` in the project's time zone. `Needed by` comes from the plan or a source.
- **Source**: a kit ID with its location (`CTX-04.3`), a document with clause or page, a person with date, a ticket key. Several sources are separated with `;`.
- **Action, Mitigation**: what will be done. When it is a ticket, the ticket key is enough; its progress stays in the tracker.

## A log without a `State` column

Earlier kit versions drafted the log without `State`, `If wrong` and `Action`, and decisions without `Status`. On the first write, show the change once and, after the yes, add the missing columns:

- `State` is `Active` for every risk, assumption, issue and dependency, unless the row says that it is finished.
- A decision gets the status it has evidence for: `Confirmed` when the right person decided and the source shows it, otherwise `Proposed`.
- Other new cells are `To be set`. No other text changes, and IDs stay.
