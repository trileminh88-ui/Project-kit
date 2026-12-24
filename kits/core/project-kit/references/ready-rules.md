# Ready rules

Reference for `project-kit`. When work may be handed over, what is created at that moment, and how a person or an agent checks that an item may be worked on. How the handoff itself is done: `handoffs.md`.

**Main rule: nobody executes work whose source is still a draft.** The next item becomes `ready` only when its source is approved. This holds for people and agents.

## Stages

| Stage | Meaning | Who works on it |
|---|---|---|
| `draft` | The source is not approved yet: an unapproved scope, a story whose text or AC are not approved | Only the author of the source. Others may read, comment and estimate |
| `ready` | The source is approved and the entry condition below is met | The owner may start |
| `in_progress` | The owner accepted and works on it | The owner |
| `review` | The result waits for a review or an approval | The reviewer or approver |
| `done` | The result is approved or accepted. A story: delivered | Nobody |

A new item starts as `draft`. It moves to `ready` through the handoff, never because somebody dragged it there: a stage in the tracker is a signal, the approval in the state log is the proof.

## Moments

"Approved" means an `approval` event whose text has not changed since. Rows of a later wave are the target; the skill confirms or amends its row when it is built.

| # | When this happens | From → to | Created or made ready | Not allowed before | Wave |
|---|---|---|---|---|---|
| 1 | Scope CTX-02 approved | PM → BA, PO | Analysis item `ready` when an existing process or system is affected. PRD items `ready` when no analysis is needed, otherwise `draft` | Approving an analysis or a PRD. Describing the as-is and drafting are allowed | 1 |
| 2 | Analysis approved and ready for the PRD | BA → PO | PRD item `ready` | A PRD offered for approval | 1 |
| 3 | PRD approved | PO → PM | Delivery plan item `ready` | A plan that promises this PRD | 1 |
| 4 | PRD **and** its breakdown approved | PO → BA | One `draft` item per approved epic, or per story when there are no epics. The BA starts writing | Any epic or story file or item for this PRD | 1 |
| 5 | Epic approved | BA → BA | One `draft` item per approved story | Story files or items for this epic | 1 |
| 6 | Story text and AC approved | BA → dev lead, QA, designer | Story item `ready`. Items for task breakdown, test design and, for a user interface, UI specification | Tasks, code, test cases, final screens | 1 (sending), 3 to 5 (receiving) |
| 7 | Delivery approach DEL-01 approved | PM → QA | Test strategy item `ready` | Test cases without an approved strategy | 4 |
| 8 | Tasks confirmed, phase is `delivery` | Dev lead → developer | Task items `ready`, each naming its approved `US` and `AC` | Coding | 3 |
| 9 | Code finished | Developer → dev lead | Task item in `review` | - | 3 |
| 10 | Review passed and the build is on the test environment | Dev lead → QA | Test run `ready`, naming the build. The same for a retest | Running tests | 3 |
| 11 | Bug confirmed, with the `AC` or test case it breaks | QA → developer | Bug item `ready`. Without an `AC` it is a question to the BA or a change request, not a bug to fix | Fixing | 4 |
| 12 | Change request approved | PM → PO, BA, dev, QA | Affected documents are changed and approved again first; see "When a source changes" | Work on the new behavior | 2 |
| 13 | Gate G2 passed | QA → acceptor (`work-types.md`) | UAT or internal acceptance `ready` | Acceptance | 4 |
| 14 | Acceptance signed off, report says go | QA → release manager | Release note and G3 `ready` | Release | 4, 6 |
| 15 | Gate G4 passed | Release manager → support | Handover `ready` | Maintenance work | 7 |

Risks, decisions and open questions may be handed over at any time.

## Ready check

The skill or agent that is about to work on an item runs this check each time it starts, also when the item was ready yesterday. All must hold:

1. The item is `ready`, or `in_progress` with the same owner.
2. It names its source: kit ID, document and the state log file of the approval.
3. In the repository, on the shared branch: that `approval` event exists, is the latest for its section, and the text is unchanged since (checksum; without one, compare with the text at the commit that added the event).
4. The approved source has no `Open` point that touches this item.
5. The entry condition of the row above holds, including the project phase.

**When one fails, stop.** Name the item, the condition that failed and who can resolve it. Do not start with the parts that look clear, do not fill the gap with a guess, and do not take another item silently. Propose moving the item back to `draft`.

- Who cannot read the repository or the state log cannot run the check, so the item counts as not ready. An agent that sees only the tracker does not execute work.
- The user cannot waive this in passing ("just start"). Either the approver approves now, for the whole source or for a smaller part that is split off, or the approver records a `DEC` that names the item and the risk; the item links to it.
- An experiment to answer a question is its own item with its own goal. Its result is not delivered as the story.

## When a source changes

An approved text that is edited loses its approval at once, whatever the tracker says.

1. List the items that depend on it, through their parent IDs, with their stage.
2. Propose moving items in `ready` back to `draft`. For items in `in_progress` or `review`, their owner and the approver decide: stop, continue with the unchanged part, or finish and correct later. Record the decision on the item.
3. Tell every owner with one comment: what changed, which approval is pending. This includes QA when test cases or acceptance items are affected.
4. After the new approval, hand over again from the matching row. Items show the new approval.
