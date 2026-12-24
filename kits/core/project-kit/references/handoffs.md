# Handoffs between people

Reference for `project-kit`. The handoff block at the end of a reply tells the user what comes next. When the next step belongs to another person, that is not enough: the receiver has to be told and has to say that they took it. This file defines how.

| Where | What it holds |
|---|---|
| State log (Git), `handoff` events | The record: what was handed over, in which version, to whom, and the answer |
| Tracker ticket | The notification: assignee and one comment that points to the record |

The documents stay in the repository and are never copied into the ticket. If ticket and state log disagree, the state log wins and the ticket is corrected.

## When to send one

- The next step is done by **another person**. Same person, `solo` mode, or one agent passing work to the next: the handoff block in the reply is enough.
- The content is ready for the receiving skill: its precondition in `references/skill-contracts.md` is met. Something unapproved is handed over only when the sender says so and why; the event then lists it under `open`.
- One handoff has one receiver and one purpose. A PRD that goes to the BA for stories and to the PM for the plan is two handoffs.
- Items for RAID, open questions and the glossary go to their owning document as before. They need a handoff only when a named person must act on them.

## States

```text
sent → accepted            the receiver has the work
     → returned            the receiver cannot start; the reason goes back to the sender
     → withdrawn           the sender takes it back before an answer
```

- Silence is not an acceptance, and neither is a ticket that was only opened or moved by an automation.
- After `returned`, the sender fixes the cause and sends a new handoff that names the old one in `replaces`.
- Accepting means "I have what I need to start". It does not approve the documents and does not mean the work is done.

## Event

`paths.state_log`, file name as in `references/marker-schema.md`: `<YYYYMMDD>-<HHMMSS>-<person-slug>-handoff.yml`. The file name of the `sent` event identifies the handoff. Events are never edited; every answer is a new event.

```yaml
type: handoff
on: YYYY-MM-DD
by: ""                       # sender on sent and withdrawn, receiver on accepted and returned
status: sent                 # sent | accepted | returned | withdrawn
# sent
from_role: po
to: ""                       # person name from people
to_role: ba
items: []                    # kit IDs, e.g. [PRD-01, PRD-01/REQ-01]
documents: []                # paths relative to the repository root
commit: ""                   # commit that contains this version of the documents
skill: ""                    # receiving skill
ask: ""                      # what the receiver should do, one sentence
answer_by: null              # YYYY-MM-DD, only when a person set it
open: []                     # known gaps handed over knowingly, with the reason
tickets: []                  # ticket keys that carry the notification; empty when there is none
replaces: ""                 # file name of an earlier handoff this one replaces
# accepted, returned, withdrawn
answers: ""                  # file name of the sent event
reason: ""                   # required on returned and withdrawn
evidence: ""                 # conversation, or the link to the ticket comment
```

## Send

1. **Find the receiver.** The RACI `R` for the receiving activity, else the person in `people` with the role of the receiving skill. None or several: ask. Never pick one silently.
2. **Check the content**: the precondition of the receiving skill, approvals and their checksums, open questions that touch the items.
3. **Find the ticket**, read-only, through `tools.tracker`:
   - the items already have tickets: use those
   - they have none (usual before stories exist, for example PRD to BA): propose one new ticket of the type in `work_items.ticket_types.handoff`. When that is empty, ask which type the team uses
4. **Show everything in one preview**: the event, the commit that will be pushed, and for each ticket the assignee and the exact comment. One yes covers exactly this list.
5. **Write in this order**, so that a notification never points to something the receiver cannot open:
   1. pull, then commit and push the documents to the branch the team shares. When documents go through a pull request, wait for the merge and use the commit on the shared branch, because a squash merge replaces the earlier one
   2. create or update the ticket: assignee and comment
   3. write the `sent` event with the ticket keys, commit and push it
6. **Report** who was notified and where. If a step failed, say which one. Without a ticket or a pushed event the handoff is reported as "not delivered", never as sent.

Before posting, look for a comment on the ticket for the same items and commit, so that a retry does not notify twice.

Comment template (language of the ticket):

```text
Handoff: <sender> (<role>) → <receiver> (<role>)
Items: <IDs>
Documents: <link to each document at the commit>
Please: <ask>
Known gaps: <or "none">
Reply "accepted", or "returned" with the reason.
```

When people outside the team can read the ticket, the comment holds only IDs, links and the ask. Known gaps that are internal stay in the event.

## Answer

The receiver answers in the ticket or in a conversation with the kit.

1. Show the handoff, the documents at its `commit`, and what changed since then.
2. Check with the receiver: the documents open, the precondition holds, the items are clear enough to start. Report what is missing; the receiver decides.
3. Write the `accepted` or `returned` event after the receiver's yes. An answer found in the ticket counts when the receiver's own account wrote it: record the comment link as `evidence`. An unclear answer ("ok, looking") is asked back, not interpreted.
4. After confirmation, commit and push the event, and add a short comment to the ticket when the answer was given elsewhere. On `returned`, assign the ticket back to the sender. Ticket status changes follow the team's own workflow and are proposed, not assumed.

Only a person sends, answers or withdraws. An agent may prepare the event and the comment.

## Follow up

- **Route** shows the current user's handoffs first: waiting for their answer, returned to them, then sent by them without an answer, each with its age. A handoff waiting for the user comes before new work that needs the same documents.
- **A receiving skill** that starts on documents with an unanswered handoff to the current user asks for the answer first. It does not refuse to work.
- **Overdue** is judged only against `answer_by` or a response time in the communication plan. Without either, show the age and let people judge. Escalation follows the escalation table.
- **Changed after the handoff**: when a document differs from the handed-over `commit` in an item listed, the sender sends a new handoff for the change. It lists only what changed and names the old one in `replaces`.

## Trackers

The tracker, project and type names come from the marker. The kit works with any tracker its connector can write to.

| Tracker | Points to check |
|---|---|
| Jira | Comments can be restricted to a role or group; use that when a client reads the project |
| Taiga | User stories, tasks and issues are separate kinds, and tasks belong to a user story. A handoff before stories exist is usually an issue. Issue types are defined per project |
| Trello, Plane, GitHub or GitLab Issues, Azure DevOps | Assignee or member plus a comment |
| No tracker, or no write access | Write the event with `tickets: []` and give the user the comment text to send in the team's channel. The receiver answers with the kit |
