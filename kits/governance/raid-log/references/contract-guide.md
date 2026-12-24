# RAID items from a contract

Reference for `raid-log`. Where contracts, SOWs, annexes and proposals usually hold something that belongs in the RAID log. The table says where to look, not what to expect: an item is written only when the clause is there.

## Before reading

- Contract material is read only for the PM, or for a person whom the `A` of commercial terms allowed to see it. For anybody else, stop and name the PM.
- Check in CTX-07 whether AI may be used on the client's material. While that is open, say so once and let the PM decide.
- When `project-context` has already reviewed the document clause by clause, start from its review file and its handoff, and open the document only for the clauses that matter. Do not run a second review.
- Signed or draft? From a draft or a proposal, everything stays `Proposed` and says so.

## Where to look

| Clause | Possible item |
|---|---|
| Delivery dates, milestones, delay | `RSK` schedule. Penalties: name the clause, never the amount |
| What the client provides: data, access, people, answers, approvals | `DEP` with the date the clause gives. No date: `To be set` and a question |
| Response time of the client | `DEP`; `RSK` when nothing says what happens if it is missed |
| Acceptance: duration, deemed acceptance, criteria | `RSK` when criteria are vague or missing; a reminder before the deadline as action |
| Scope: exclusions, "including but not limited to", documents that are referred to but not at hand | `RSK` scope, and a question. What sales promised and the contract lacks: `RSK` |
| Stated assumptions and preconditions | `ASM`, with who validates it |
| Change process | `RSK` only when work already runs without it |
| Payment tied to milestones | `RSK` commercial that names the milestone, no amounts |
| Data protection, security, data location, audit | `DEP` or `RSK` compliance; who does it is a question when not stated |
| Intellectual property, licenses, third-party software | `RSK` legal, or `DEP` on the license holder |
| Warranty, support, service levels | `RSK` handover when nobody is assigned |
| Termination, exclusivity, subcontractors, key people | `RSK` people or commercial, only when the project plans something the clause restricts |
| Choices already fixed in the contract (platform, method, supplier) | `DEC`, decided by the contract parties, source is the clause |

An obligation as such is not a risk. It becomes one when something in this project makes it doubtful; name that reason.

## By kind of project

| Kind | Look first at |
|---|---|
| Fixed price | Scope wording, exclusions, acceptance, client obligations, change process |
| Time and material | Budget limit and its warning point, availability of named people, who sets priorities, reporting duties |
| Retainer or support | Service levels, response times, what counts as included, handover at the end |
| `work_type: internal` | No contract step. Business case, commitments to other departments, budget period, supplier contracts the PM shares |

The kind comes from CTX-05. When it is not stated, ask.

## Steps

1. List the candidates with clause number, type, item text and why it matters in this project. Vague clauses become questions for the person responsible for the contract, not interpretations.
2. The PM goes through the list, at most ten at a time, and decides per item: add, change, drop, or keep out of the shared log.
3. Write the confirmed items as in `SKILL.md`, section 6. `Source` names document and clause ("SOW clause 4.2"). The text describes the situation without amounts and without quoting the clause.

This is a reading aid, not legal advice. What a clause means legally is answered by the person or lawyer responsible for the contract.

## A new annex or version

1. Compare with the version before, clause by clause: new, changed, removed.
2. Find the items whose `Source` names a changed clause, and propose per item: keep, update, close, or new.
3. A change to approved scope, dates or terms goes to `cr-assessment` and `project-context`. The log records only the threat or the dependency that follows from it.
