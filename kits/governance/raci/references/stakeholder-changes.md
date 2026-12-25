# Stakeholder changes

Reference for `raci`. What happens when somebody joins the project, gets another part in it, or leaves, so that the RACI and the communication plan are updated then and not when an approval gets stuck.

## What triggers it

| Event | Seen by | Order |
|---|---|---|
| A stakeholder is added, changed or removed in CTX-03 | `project-context` | Its handoff names `raci` as the next step for these items |
| A person or role changes in the marker `people` | `project-kit update` | CTX-03 first when the person is not listed there, then `raci` |
| A name nobody knows appears: a new meeting attendee who decides or objects, a new sender of requests, a new signature, a new owner in the RAID log | The skill that reads the source | It returns the name, side and source for `project-context`. Being mentioned once is not enough to become a stakeholder: ask the PM |
| Somebody says it: "the client has a new legal contact", "Lan leaves in March" | `raci` | Write nothing until the person is in CTX-03; offer that step first |

**Safety net.** `/project-kit` (status), verify and the check of this skill compare CTX-03 and `people` with `## Stakeholders` in the RACI file. Who has no row there, or a row older than their last change, is a pending stakeholder change and is shown to the PM. This way a change is noticed even when a skill was skipped or a document was edited by hand. The comparison runs when somebody uses the kit; there is no background watcher.

## Joins

Ask in one message, at most five questions, each with a suggested answer and its reason. Leave out what CTX-03 or a source already says.

1. What does the person decide, and does that take an `A` from somebody? (section 5 of `SKILL.md`: the holder has to agree)
2. What do they do (`R`)? What must they be asked before (`C`)? Start with little: `I` or a report is often enough.
3. Which meetings and reports do they get (`COM`)? Who tells them, by which channel?
4. Are they part of an escalation path (`ESC`), and do they agree to a response time?
5. Do they need contract material, or can they stand in for somebody?

Then:
- Show what already waits for this person: open rows, questions and decisions that name their role or "not named".
- A person with a kit role needs an entry in `people` first (config owner). A person without a kit role, such as legal, finance or a client department, gets no column. Their part is written in `## Stakeholders`, for example `C for Scope approval`, and the row names them in `Note`. An `A` always needs a kit role: propose `client-approver` for the client's side.
- Offer a short introduction for them: what the project is, what is expected of them, whom to ask. The PM sends it.
- "No part for now" is a valid result. Write the row with it, so that the question is not asked again.

## Changes part, or is replaced

Compare the old and the new part, and go through the same five questions for the difference only. A replacement does not inherit rights silently: list the rows of the previous person, and confirm each `A` for the new one. On the client's side this needs a source.

## Leaves

1. Ask for the last day only.
2. List everything that names the person: `A` and `R` rows, `COM` and `ESC` rows, stand-ins, contract access, open approval requests, RAID items and tickets they own (read-only).
3. Every `A` needs a new holder before the last day. Until then the row stays, with a Warning. After that day without a new holder it is `Open`, which is a Blocker.
4. Contract access is retired on the last day. Account rights go to the administrator through the handoff.
5. An `A` or key task without a successor is a risk candidate for `raid-log`.
6. The row in `## Stakeholders` stays, with `Left <date>` as part. Approvals given before remain valid.

## The table

```markdown
## Stakeholders

| ID | Name | Part | Rows | Last change | Status | Source |
|---|---|---|---|---|---|---|
| CTX-03.5 | Mai | C for Scope approval (data protection) | RACI-01, COM-02 | 2027-02-01 | Confirmed | Tuan, 2027-02-01 |
```

- One row per CTX-03 person, also for those known since init. `ID` is the CTX-03 item; name, organization and decision rights stay there and are not repeated here.
- `Part`: roles with a letter ("po, see matrix"), a part without a column, `No part for now`, or `Left <date>`.
- `Last change`: the day this row was gone through. The row is pending again when the CTX-03 item or the marker entry changed after it (`git log` on the files, or the approval and history events).
- A new person whose part is not settled gets a row with `Status: Open`.
- The PM confirms the rows. They are part of the RACI file but have no approval event: the rows they point to do.
