# Discussion guide

Reference for `project-context`, Discussion mode. How a team discussion becomes a proposal to the client, and how the approved result enters the context. The usual case is the timeline and its milestones; the same steps serve other decisions that the team agrees first and the client approves (release grouping, UAT dates, a scope option).

## 1. Stages

| Stage | What exists | Where it is recorded | Moves on when |
|---|---|---|---|
| 1. Discussed | Options, arguments, objections | Discussion summary, in the conversation | Every point is agreed and verified, or listed as open |
| 2. Team agreed | One agreed option with its conditions | Proposal file, state `Team agreed` | The PM and the PO confirmed that the summary is what the team agreed |
| 3. Proposed to client | The client version of the proposal | Proposal file, state `Sent <date>` | The PM sent it. The skill never sends |
| 4. Client approved | The client's answer | Answer registered in CTX-09; items written to CTX-04 (or the section concerned) as `Confirmed` | - |
| Rejected or changed | The client's answer | Proposal file, state `Rejected` or `Changes asked`, with the source | Back to stage 1 with the client's points |

Until stage 4 the context does not carry the proposed dates as facts. CTX-04 has one `Open` item: "Milestones not agreed with the client; proposal in CTX-09.x".

## 2. The discussion as input

Taking part, permissions, recap, verification against transcript or recording, and the internal review are in `references/meeting-guide.md`. This guide starts from its result. A chat thread is its own original: cite author, date and time.

Build the discussion summary, one row per point:

`Point | Options raised (by whom) | Conditions and dependencies | Objections | Outcome: Agreed / Not agreed / Not discussed | Quote | Verified`

## 3. What counts as agreement

- Agreement is explicit: the people responsible for the point said yes, or the person with the decision right closed it and nobody's objection was left unanswered.
- These are not agreement: silence, "should be fine", "let's see", a topic change, the loudest or last opinion, or the agent's own calculation.
- For a timeline, the people who do the work must have agreed to their part (development, QA, design, whoever applies). A missing party is a named gap: "QA not present; UAT preparation not confirmed".
- Read the summary back and ask the PM and the PO to confirm each `Agreed` row. Both may correct any row; rows on business priority or release content need both, the others at least the PM. Points not agreed stay open, with the people who have to decide.
- The agent may add insights (a holiday in the period, a missing buffer, a dependency nobody mentioned), labeled `Insight` as in `references/confirmation-guide.md`. An insight is not a vote and does not change the agreed option.

## 4. Proposal file

Write it to `paths.sources` as `proposal-<topic>-<YYYY-MM-DD>.md`, and register it in CTX-09 with type `Internal proposal`. It stays `Draft` until the PM and the PO confirmed the agreement and every row is verified. A new round is a new file; the old one is marked superseded.

```markdown
# Proposal: <topic>

State: Draft | Team agreed | Sent YYYY-MM-DD | Client approved YYYY-MM-DD | Changes asked | Rejected
Agreed by: <names, date, source>

| # | Milestone | Proposed date | Depends on | Agreed by | Source | Verified |
|---|---|---|---|---|---|---|

## Conditions
What must be true for these dates to hold, including what the client must provide and by when.

## Not agreed yet
```

Check before it goes to the client, and show the result to the PM:

1. Dates are in order, and each one was said or agreed by a person. A calculated date shows the calculation.
2. Compare with the contract dates and CTX-04. A date later than the contract is not a normal proposal: it needs an amendment or a change request (`cr-assessment`).
3. The file contains no prices, internal concerns, names of who objected, or remarks about the client.

Then draft the **client version**: milestones with dates, what the client must provide, conditions, and one clear request: "Please confirm these milestones by <date>." Leave out internal sources and insights that the PM did not choose to include. The PM sends it, or explicitly confirms the sending.

## 5. The client's answer

1. The approval counts when it comes from the person with the decision right (CTX-03) and is in a source. Register it in CTX-09. For a verbal yes, recommend a written confirmation.
2. A partial or conditional yes ("OK, but UAT one week later") is `Changes asked`, not an approval. Take it back to the team.
3. On approval, show the items to be written and let the PM confirm. Write them to CTX-04 as `Confirmed`, one item per milestone, `Fixed by: client`, source = the client's approval and the proposal, `Confirmed by` = the PM and the client approver with dates. Close the `Open` item.
4. If CTX-04 is already approved, the rules for changing an approved section apply (`SKILL.md`, section 5).
5. Hand off: the decision with its rationale and rejected options as a `DEC` (to `raid-log`), the dates for the marker `schedule` (to `project-kit update`, config owner), the milestones for DEL-03 (to `project-kit plan`), and client obligations as dependencies.
