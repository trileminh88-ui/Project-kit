# Communication guide

Reference for `raci`. One file at `paths.communication`.

## 1. Layout

```markdown
# Communication plan: <project name>

## Communication matrix

| ID | What | Purpose | Audience | Prepared by | Approved before sending by | Channel | Frequency or trigger | Status | Source |
|---|---|---|---|---|---|---|---|---|---|

## Escalation table

| ID | Trigger | Level | From | To | Respond within | Channel | If no answer | Status | Source |
|---|---|---|---|---|---|---|---|---|---|

## Rules
```

- `Audience` names people or CTX-03 items. "Everybody" is not an audience.
- `Channel` is the kind and name of the channel, such as "project channel in the team chat". No meeting links, phone numbers or private addresses.
- `Status` as in the RACI file. An older file with other headings keeps its rows; headings are aligned after a yes, because the checksum looks for them.

## 2. Communication matrix

Starting rows, all `Proposed`. Leave out what the project does not need; a small team needs few.

| What | Purpose | Usual trigger | Ask |
|---|---|---|---|
| Internal team sync | Work, blockers | To be agreed | How often, who has to be there |
| RAID review | High and overdue items, proposals, late actions | Weekly, before the client progress meeting | Day, who takes part besides the PM |
| Client progress meeting | Progress, risks, decisions needed | To be agreed | Who comes from the client |
| Status report | Progress in writing | To be agreed | Who reads it, and what they decide with it |
| Meeting recap | Decisions and actions in writing | After each meeting | Who checks it before it goes out |
| Request for approval | Get a decision | A document is ready | Who receives it, by which channel, in which form the yes is valid |
| Change request | Agree a change | Each change | Who signs on each side |
| Release and UAT announcement | People know what changes and when | UAT start and end, release | Who must know before, who after |
| Incident notice | Warn, then inform | A security, data or production incident | Who informs the client; what the contract requires |

For each row: does somebody decide or act because of it? If not, suggest leaving it out or joining it with another. When two rows reach the same people in the same week, suggest one.

On `internal` work, read "client" as the stakeholders who decide about the product, and leave out rows without a reader.

## 3. Escalation table

One row per level. Cover at least these triggers when they can occur:

| Trigger | From | First question |
|---|---|---|
| PM and PO cannot decide or disagree | PM or PO | Who decides above both? |
| A client answer is overdue | PM | Who is next on the client's side, and from which day? |
| Scope or contract dispute | PM | Who is responsible for commercial terms? |
| A date from the contract or plan is at risk | PM | Who has to know first, inside and at the client? |
| Blocker or Critical bug | QA, dev lead | Who stops or continues the work? |
| Security or data incident | Whoever finds it | Who is told first, at any time of day? |

- `To` is one person, or a role held by exactly one. A sponsor or commercial contact from CTX-03 may be named.
- `Respond within` is agreed by the person in `To`. Until then `To be agreed`, and the row stays `Open`. Give the unit: working hours or hours. An incident usually needs hours of the clock; ask.
- `If no answer` names the next level or person, never "assume yes". The last level says what happens to the work meanwhile.
- A trigger can be seen ("no answer 2 working days after the request"), not felt ("client unhappy").
- An internal approval that waits for an absent person is not an escalation row. It follows `## Stand-ins` in the RACI file, so that the time is kept in one place.

**Using it.** Name the row and the person, and draft the message: what is stuck, since when, the decision needed, the options, and what waits. Facts only, no blame. A person sends it. An escalation inside the team never goes into a client channel.

## 4. Rules

At least: who may speak to the client on scope, dates and money (the `A` of client communication, plus the people that person names); the language used with the client; what stays internal; and that a yes in chat counts only after it was recorded by the approver in the kit. Rules the user did not give are proposals.

## 5. Keep it alive

At each phase change, and when a person joins or leaves, go through the rows that name a changed role. Ask whether each meeting and report is still used. Retire rows nobody misses.
