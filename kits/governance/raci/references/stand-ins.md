# Stand-ins

Reference for `raci`. Who confirms when the person with the `A` cannot, so that work goes on and it stays visible who decided.

## When a role counts as away

1. The person says so, or the PM says so for a known absence.
2. The person has agreed to a response time, and it has passed without an answer.

| Role | Starting proposal |
|---|---|
| `po` | Away after 4 working hours without an answer to an approval request; one reminder after 2 working hours. Covers PRD, breakdown and US/AC |
| Other internal roles | Only when they or the PM say so. A time limit when that person agrees to one |
| `pm` | Only when the PM says so, or when the PM agreed to a time limit |

A config owner enters the PO's time at init, and the PO has to agree; until then the row is `Proposed` and no time limit applies. Each project may choose another value.

**Counting working hours.** From the moment the request reached the person (ticket, comment or message with its time), in the project's time zone, only within `schedule.working_hours` on `schedule.working_days`, without the holidays that apply to that person's side. Show the count: "asked Monday 15:00, day ends 18:00: 3 h; Tuesday 09:00 to 10:00: 1 h; limit reached Tuesday 10:00". When working hours or the time of the request are unknown, the limit cannot be calculated: ask, and use only rule 1 until then.

The reminder is a courtesy: the kit drafts it when somebody asks for the status, and a reminder that was not sent does not move the limit. Say in the report when none was sent.

An "I will look at it tomorrow" is an answer: the person is not away. The PM may ask them to name a time.

## Who is asked instead

| Away | Goes to |
|---|---|
| Any internal role | The PM. The PM confirms instead, or names a person who can judge it, for example another developer for a code review |
| `pm` | The person the PM named in advance (`Asked instead` in the row `pm`). Nobody named: the request waits, and the row is a Warning |
| `client-approver` | Nobody on our side. The client names its own stand-in; until then follow the escalation row "client answer overdue" |

Limits:
- A stand-in decides only what is asked, for the time of the absence. The `A` in the matrix does not change.
- A stand-in does not approve their own work when somebody else can. When there is nobody else, say so in the report.
- What a contract or law reserves to a named person or side is not covered.
- A stand-in for the PM gets no access to contract material by that. The `A` of commercial terms allows it separately.
- An agent never stands in for anybody, and never decides that somebody is away without showing the basis.
- When both the PM and the person named for the PM are away, the request waits.

## Recording it

The approval event names both people:

```yaml
type: approval
on: 2027-02-16
by: "Tuan"                                   # the person who confirmed
section: requirements#PRD-01
checksum: "..."
stands_in_for: "Jade (po)"                   # the A of the activity
stand_in_basis: "no answer: asked 2027-02-15 15:00, limit 4 working hours reached 2027-02-16 10:00"
```

`stand_in_basis` is one of `said away`, `period <from> to <to>` or `no answer: ...` with the count. When the PM named somebody else, add `, named by <PM>`. Never the reason for an absence. In a document, the approval line reads `Approved by Tuan for Jade (away), 2027-02-16`.

The approval is valid when the `A` or the stand-in rule fits on that day. It does not expire when the person returns. If they disagree, the document changes as usual, with a new approval; work that already started on it is handled like any change of an approved source.

## Planned absence

"I am off from 1 to 5 March":

1. Ask only for the days and what is due in that time. Do not ask why.
2. List the approvals expected in the period, from the plan, open requests and the tracker when it can be read.
3. The PM confirms who covers. For expertise the PM does not have, suggest a person and what they would cover.
4. Write the row in `## Stand-in periods`, with an end date. An unknown end is `To be set` and is asked again at the next check.
5. A date in the plan that depends on the absent person is a risk candidate for `raid-log`.
