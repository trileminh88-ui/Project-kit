# Confirmation guide

Reference for `project-context`. How the clauses of a source are confirmed with people, what happens when nobody can decide, and how insights are kept apart from evidence. The same rules apply to every document: contract, SOW, brief, proposal, handover, meeting notes.

## 1. Clause review table

One row per clause or passage. Every part of the document has a row.

| Column | Content |
|---|---|
| Clause | The document's own number. Without numbers or headings: `P1`, `P2`, ... in reading order, with page and paragraph |
| Quoted text | The words that carry the meaning, quoted. Commercial figures as `[amount]` |
| What it says | A plain restatement that adds nothing. If the text allows more than one reading, write `Unclear` and list the readings |
| CTX item | The items it would create or support, or `Not used` with the reason |
| Confirm | `PM`, or `PM + PO` (section 2) |
| Question | Only when something is unclear, missing or in conflict |
| Insight | Only when there is one, starting with `Insight:` and its `INS` number |

`P` numbers are working labels. In the context, cite what a reader can find: `CTX-09.2, p. 3, para. 2 "The supplier shall..."`.

## 2. Who confirms

| Content | PM | PO |
|---|---|---|
| Contract, SOW, brief, proposal and handover clauses, all of them | Confirms | - |
| Problem, goal, business value, success measures, end users (CTX-01) | Confirms | Confirms |
| What a capability means for the business, priority, deferred items (CTX-02) | Confirms | Confirms |
| Existing business process and systems from the users' side (CTX-06) | Confirms | Confirms |
| Business rules, legal or operational constraints of the business (CTX-07) | Confirms | Confirms |
| Business terms (CTX-08) | Confirms | Confirms |
| Stakeholders, dates, commercial basis, technical constraints, sources | Confirms | - |

- The PM and the PO have the same rights to analyze, question and correct any clause. The table shows whose confirmation an item **needs**. They may work at the same time: `references/parallel-analysis.md`.
- Take the PM and PO from the marker `people`. In `solo` mode the user confirms both parts. If the project has no PO, the PM confirms the business parts and the report says that no PO reviewed them.
- Roles decide who is asked. They do not replace RACI: the approver of a section is still the RACI `A`.
- When the PO is not in the conversation, write `PO pending` and prepare a short list for them with quotes and questions. They confirm later in Confirm mode. If the PM passes on the PO's answer, record `PO <name>, YYYY-MM-DD, relayed by <PM name>`.
- An item with any `pending` entry stays `Proposed` or `Open`.
- An agent or an automated run never confirms. It returns the table.

## 3. Running the confirmation

1. Go source by source, contract or SOW first. Show at most ten clauses per batch.
2. Every clause is visible with its quote before it is confirmed. Clear clauses in a batch may be confirmed together ("1 to 6 are right"). A clause marked `Unclear`, in conflict or with a question is answered on its own.
3. For each clause the person can: confirm, correct (record their wording, source `User, <date>` next to the clause), reject (`Not used`, with the reason) or say they cannot decide (section 4).
4. A correction that goes against the text of a signed document is a conflict, not a correction. Keep both and treat it as section 4.
5. If the PM and the PO disagree, record both answers and escalate.
6. Silence, "looks fine" about the whole document, or a yes to another question is not a confirmation of a clause. Unanswered clauses stay pending.

`Confirmed by` in the context holds one of: `PM <name>, <date>` · `PM <name>, <date>; PO <name>, <date>` · `PM pending` and/or `PO pending` · `Escalated to <name or role>, <date>` · `Client to confirm, <date>`.

## 4. When the PM or PO cannot decide

| Situation | Route |
|---|---|
| Internal matter: what BD promised, commercial risk, resources, PM and PO disagree | Escalate to the RACI `A` for that activity, or to the sponsor or commercial contact when CTX-03 lists one. Otherwise ask the PM whom to go to |
| Meaning of a contract clause, the client's wish, process, data, deadline or obligation | Confirm with the client, through the contact who has the decision right (CTX-03) |
| Both | Escalate internally first, then ask the client |

1. Use the escalation table of the communication plan (`paths.communication`) for the person, channel and response time. When it has no row for the case, suggest the route and the person and report the missing row in the handoff. The PM or PO decides. When the response time has passed, name the next level. The item stays `Open`.
2. Draft the message. To the client: the quoted clause, the possible readings and one clear question. No internal discussion, no remarks about BD, no insight presented as a requirement, no suggestion that the project already chose a reading.
3. Never send it. The user sends it, or confirms the sending explicitly.
4. The answer counts when it is in a source: register the e-mail, minutes or message in CTX-09 and cite it. A verbal answer is recorded as `User, <date>, relayed from <name>` and the report recommends a written confirmation.
5. If the answer changes the meaning of a signed clause, say that it may need a written amendment or change request.

## 5. Insights

An insight is anything the sources do not state: a research result, common practice, a likely reading, a risk seen from experience. It helps the PM and PO decide. It is never evidence for what the project agreed.

- Keep insights in the table `## Insights` at the end of the context document (`references/context-template.md`) and label them `Insight` wherever they are shown.
- **Basis.** Research: title, publisher, link and date read; prefer primary sources (law text, vendor documentation, standards). Reasoning: name the CTX items it is drawn from. If there is no basis, do not write it. Never cite a page you did not open.
- Say how sure it is and where it may not apply (country, version, date). Legal and tax insights carry the note that the responsible expert must confirm them.
- **Search in general terms.** Never put the client's name, people, contract text, figures or other project details into a search or an external tool.
- An insight changes nothing by itself. The PM or PO decides: `Adopted` (a new or changed item, source `Decided by <name>, <date>, from INS-xx`), `Ask client`, `Rejected` or `Noted`. If adopting it adds scope beyond the contract, it is a change request candidate.
- If research is not available in the session, say so and continue without it. Do not write from memory what should have been looked up.
