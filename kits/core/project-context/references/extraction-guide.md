# Extraction guide

Reference for `project-context`. What each type of source usually holds, where it goes, and what to watch for. Take only what the document says; this list tells you where to look, not what to expect.

## By source

| Source | Look for | Goes to | Watch for |
|---|---|---|---|
| BD or sales handover | Client background, problem, promised features and dates, contacts, known concerns, competitors replaced | CTX-01, CTX-02, CTX-03, CTX-04 | Verbal promises with no document behind them; estimates presented as commitments; personal remarks about client staff |
| Business case | Goal, expected benefit, success measures, alternatives rejected, sponsor | CTX-01, CTX-03; rejected alternatives as decisions for RAID | Financial figures stay out. A benefit without a measure becomes a question |
| Contract, SOW | Scope and annexes, exclusions, deliverables, milestones, acceptance procedure and time limits, change process, warranty, support, liability-related obligations, IP and data clauses, client obligations | CTX-02, CTX-04, CTX-05, CTX-07; client obligations as dependencies for RAID | Annexes that override the body; deemed acceptance after a number of days; "including but not limited to"; documents incorporated by reference that you were not given; signed or draft |
| Proposal, quotation | Solution outline, assumptions, exclusions, effort basis | CTX-02, CTX-06; assumptions for RAID | Usually superseded by the contract. Check whether the contract incorporates it |
| Meeting notes, e-mail threads, chat exports | Decisions with date and decider, answers, new requests, deadlines | The matching section; decisions for RAID | Who said it and whether they may decide it; later messages that reverse earlier ones; requests recorded as if agreed. Minutes are someone's summary: verify decisions, dates and commitments against the transcript or recording (`discussion-guide.md`, section 2) |
| Stakeholder list, organization chart | Names, organizations, roles, who approves what | CTX-03; people and roles for configuration | One person in two roles; approver missing on the client side; people who have left |
| Existing specification, RFP, user manual | Capabilities, users, terms, NFRs, current system behavior | CTX-02 as candidates, CTX-06, CTX-07, CTX-08 | Describes the old system or the wish list, not the agreed scope. Detailed requirements stay in the source for `prd-writer`; link to them |
| Technical documents, architecture | Integrations, platforms, environments, data, owners of other systems | CTX-06, CTX-07; dependencies for RAID | Credentials and internal addresses; outdated diagrams |
| Tracker or board overview | Existing epics, statuses, releases, people, naming | CTX-04, CTX-06; tools and schedule for configuration | Read-only. Backlog items are not scope by themselves. Do not copy tickets into the context |

## Granularity

- The context stays at the level a sponsor would recognize: "Customers book an appointment online", not its fields and validations. Point to the source for detail.
- One item holds one fact that can be confirmed or rejected by itself. Split "web and mobile app with offline mode" into three.
- Aim for a document that can be read in ten minutes. If a section grows past about 25 items, group them by capability and link to the source.

## Phrases that need a question

| In the source | Ask |
|---|---|
| "etc.", "and similar", "all necessary", "including but not limited to" | What is the complete list for this release? |
| "Fast", "secure", "user-friendly", "modern" | What measurable result will be accepted? |
| "As discussed", "as agreed earlier" | Where is that recorded, and who agreed? |
| "Phase 2", "later", "nice to have" | Deferred, or out of scope of this contract? |
| "The client will provide..." | Who, what exactly, and by when? |
| "ASAP", "end of quarter", "before the holidays" | Which date, and what happens if it is missed? |

## Example

Handover: "They want booking on web and app, live before Tet. I told them SMS reminders are no problem." SOW clause 3.1: "Web application for appointment booking." Clause 3.4: "Mobile applications are excluded."

| ID | Item | Status | Source | Confirmed by |
|---|---|---|---|---|
| CTX-02.1 | Customers book an appointment in a web application | Proposed | CTX-09.1, "Needs"; CTX-09.2, clause 3.1 | PM pending; PO pending |
| CTX-02.2 | Conflict: mobile app requested in the handover, excluded in the SOW | Open | CTX-09.1, "Needs"; CTX-09.2, clause 3.4 | PM pending; PO pending |
| CTX-02.3 | SMS reminders promised by BD, not in the SOW | Open | CTX-09.1, "Needs" | PM pending; PO pending |

For open questions: is the mobile app in scope through a change request, or excluded as the SOW says? Who confirms SMS reminders, and on what commercial basis? Which date is meant by "before Tet", and is it a contract date?

For RAID: risk that the client expects a mobile app and SMS reminders that the SOW does not cover.
