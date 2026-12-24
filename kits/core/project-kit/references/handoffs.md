# Work items and handoffs

Reference for `project-kit`. The team sees its work in the tracker: what is waiting, who works on what, what is done. A handoff is a step on that board: one item is finished, the next one is created or found, and its owner takes it. **When** a step may be handed over, and the check before anyone starts, are in `ready-rules.md`.

| Where | What it holds |
|---|---|
| Tracker | Work items: owner, status, backlog, progress, handoff comments and answers. Its own log is the record of who did what and when. The only source for progress reports |
| Repository | The content: requirements, decisions, plans, reports, and approvals in the state log |

Nothing is kept twice. Documents carry no progress status, and the ticket carries links, not a copy of the text. An approval is still an `approval` event in the state log: moving a ticket to done does not approve a document.

## Work items

Every piece of work with an owner and a result has one item in the tracker.

| Work | Item | Result it links to |
|---|---|---|
| Context, analysis, PRD, delivery plan and other documents | One item per document, type `ticket_types.document` | The document |
| Epic, user story | One item each, types `epic` and `story`. The text stays in the repository when `work_items.stories` is `repo` | `EP-xx`, `US-xx` |
| Engineering task, test case, bug | As set in `work_items` | Kit IDs in `kit_id_field` |

**When items are created**
- at the moments in `ready-rules.md`, never earlier: no story item before its PRD and breakdown are approved
- when a kit skill starts a document that has no item
- when a breakdown or the delivery plan is approved: one item per approved epic or story, as `draft`. A `draft` item is planned work that nobody executes yet
- at a handoff, when the next piece of work has no item yet

**How**
1. Search the tracker first, by kit ID and then by title. An existing item is reused. Several matches: ask.
2. Draft what is missing: type, title, parent or link, owner, status, kit ID, link to the document, and for approved sources the state log file of the approval. A story that is not written yet has no `US` number: record the parent (`PRD-01`, `EP-02`) and add the number when the story is written.
3. Show the whole list, new and changed items apart. One yes covers exactly this list. Unknown owners stay empty; never pick one silently.
4. Create, read back, and report the ticket keys. After a failure, search again before retrying, so that nothing is created twice.

**Status.** The kit uses five stages, defined in `ready-rules.md`: `draft`, `ready`, `in_progress`, `review`, `done`. `work_items.status_names` maps them to the names on the team's board; ask once, never guess. The board needs to tell `draft` from `ready`; when it has one column for both, agree on a label for `ready`. The team's own workflow and required fields win. A document item is `done` only when the document is approved. A story item is `done` when the story is delivered, not when its text is approved.

## Handoff

Send one when the next step belongs to another person. For the same person, or in `solo` mode, move the item and go on.

1. **Check the finished work** against its row in `ready-rules.md`. When the source is not approved, there is no handoff: say what is missing. Gaps that do not touch the receiver's work are named in the comment.
2. **Choose the item.**

   | Situation | Item |
   |---|---|
   | The same thing moves on (story `US-04` from BA to development to QA) | Same item: new owner, status `ready` or the column the team uses for the next role |
   | The result starts other work (PRD to stories, analysis to PRD) | Finished item to `done`. Next item found or **created**, linked to the finished one, status `ready` or `draft` as the row says |

   Several items for one receiver (six stories of one PRD) are one handoff: each item gets its owner, and the comment goes once, on the parent epic or the first item, and lists the others.
3. **Find the receiver**: the RACI `R` for the next activity, else the person in `people` with that role. None or several: ask.
4. **Show one preview**: the documents to push, items to create, status and owner changes, and the exact comment. One yes covers exactly this list.
5. **Write in this order**, so that the receiver can open what the item points to:
   1. pull, then commit and push the documents to the branch the team shares. When they go through a pull request, wait for the merge and use the commit on the shared branch, because a squash merge replaces the earlier one
   2. create or update the next item: owner, status, link, comment
   3. move the finished item to `done`
6. **Report** the ticket keys and what each person has to do. When a step failed, say which one, and do not call the handoff sent.

Comment on the next item (language of the ticket):

```text
Handoff: <sender> (<role>) → <receiver> (<role>)
Result: <kit IDs, link to each document at the commit>
Approved: <state log file, approver, date>
Please: <what to do>
Known gaps: <or "none">
To accept, move this item to <in_progress name>. To return it, comment the reason and assign it back.
```

When people outside the team can read the tracker, leave out internal gaps and remarks.

## Answer

| Answer | In the tracker |
|---|---|
| Accepted | The receiver moves the item to `in_progress`, or comments that they take it. A comment on a handoff of several items accepts all of them; they are started one by one |
| Returned | The receiver comments the reason and assigns the item back; it returns to `draft`, and the finished item is reopened when its document has to change |
| No answer | Still waiting. Silence, or a move made by an automation, is not an acceptance |

- Accepting means "I have what I need to start". It approves nothing.
- The kit can prepare the check for the receiver: the documents open, the ready check passes, what changed since the handed-over commit. The receiver decides, and the kit updates the item after their yes.
- A document that changes after the handoff: `ready-rules.md`, "When a source changes".
- Only a person hands over, accepts or returns. An agent may prepare the list and the comment.

## Follow up and progress

- **Route** reads the tracker read-only and shows first what waits for the user: items to accept, items returned to them, then items they handed over without an answer, with their age.
- A receiving skill that starts on an item nobody accepted yet asks for that first. It does not refuse to work.
- **Progress** (status, weekly status, release reports) is counted from the tracker at that moment: items per stage and type, per release or sprint, waiting for acceptance, returned, overdue. Name the date and the filter used. Do not estimate a percentage from documents, and do not store the numbers as facts in the repository; a report is a dated snapshot.
- Overdue is judged only against a due date on the item or a response time in the communication plan. Without either, show the age.
- When the tracker cannot be read, say so and give no progress figure.

## Trackers

System, project, type names and statuses come from the marker. The kit works with any tracker its connector can write to.

| Tracker | Points to check |
|---|---|
| Jira | Status changes follow the project's workflow; a transition may be missing or need fields. Comments can be restricted to a role or group |
| Taiga | User stories, tasks and issues are separate kinds, and a task belongs to a user story. Ask which kind the team uses for document work, so that it shows on the board they look at |
| Trello, Plane, GitHub or GitLab Issues, Azure DevOps | Owner, list or status, comment |

**No write access**: give the user an import file (CSV) for new items and the comment text; the handoff counts as sent when the user says the item exists.

**No tracker** (`management.system: git-only`): only then the state log records handoffs, as `handoff` events, file name `<YYYYMMDD>-<HHMMSS>-<person-slug>-handoff.yml`. Events are never edited; an answer is a new event. The sender tells the receiver in the team's channel.

```yaml
type: handoff
on: YYYY-MM-DD
by: ""                       # sender on sent and withdrawn, receiver on accepted and returned
status: sent                 # sent | accepted | returned | withdrawn
to: ""                       # receiver, on sent
items: []                    # kit IDs, on sent
documents: []                # repository paths, on sent
commit: ""                   # version handed over, on sent
ask: ""                      # what to do, on sent
answers: ""                  # file name of the sent event, on every answer
replaces: ""                 # on sent: earlier handoff that this one replaces
reason: ""                   # on returned and withdrawn
```
