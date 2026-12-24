# Proposals, actions and follow-up

Reference for `raid-log`. How an item gets from a discussion into the log, how actions are followed with the PM, and how everybody keeps the same picture.

| Where | What it holds |
|---|---|
| RAID log (`paths.raid`) | The items: content, rating, owner, review date, reason. The only list of RAID items |
| Tracker | The actions: who, by when, progress. The only place for their status |
| State log | Proposals and the answer to each, one file per event |

## The RAID view

Built each time somebody asks for it ("show the RAID"), from the log, the open proposals and the tracker, read at that moment. It is shown in the conversation, not stored: a saved copy would be a second list.

| ID | Item | Rating | Owner | Actions (from the tracker) | Due or review | Needs from the PM |
|---|---|---|---|---|---|---|

1. First what needs the PM: proposals to answer, decisions waiting, overdue items and actions, items without owner. Then High, Medium, Low. Finished items only on request.
2. At most 15 rows, then the counts of the rest. Filters: type, owner, rating, release, kit ID, "changed since <date>".
3. Say when the tracker was read. When it cannot be read, show the ticket keys and say that their status is unknown.
4. Everyone on the team may ask for the view and sees the same rows, proposals and rejections included. What was kept out for confidentiality is not hinted at.

The PM picks a row, discusses it with the team or the agent, and decides. The result comes back to the log with who decided, when, and a link to the discussion. Without a result the item stays as it is.

## Items from discussions

**In a conversation with the agent.** When the user mentions something that fits a type in `SKILL.md`, section 4, offer once, at a natural point: "This sounds like a risk: <one sentence>. Propose it to the RAID log?" No answer means no. Do not interrupt for every remark, and do not offer again what was declined.

**From a thread, transcript or minutes.** Only a source the user names or hands over. Never read private conversations or search channels for candidates. First show this summary, complete, before anything is proposed:

1. Summary of the discussion
2. What was agreed
3. Where people still differ
4. Type of each item
5. Who has to confirm it
6. Tickets to create
7. Next step

**With a keyword.** A message that starts with `RAID:` (or `Risk:`, `Assumption:`, `Issue:`, `Dependency:`, `Decision:`) marks what the team wants kept. Used on its own, it is one candidate. Used at the end of a discussion ("RAID: collect this thread"), it covers that thread only, up to that message: show the summary above, one line per item with its type. The keyword asks for a proposal; it does not approve anything, and messages without it are not collected.

A thread bot in the team chat uses the same keyword and the same summary. Until the project has one, somebody pastes or links the thread to the agent.

A point nobody agreed on is a candidate item or a question, not a decision. Decisions and dates from minutes are checked against the transcript or recording when there is one.

## Proposals and the PM's answer

The PM's own items are confirmed in the conversation and go straight into the log. An item from anybody else goes through the queue:

1. The proposer confirms the wording. Write one `raid-proposal` event with `status: open`; commit and push after their yes. Nothing is written to the log, and the item has no ID yet.
2. The PM sees it in the view, compares it with existing items and answers: accept, accept with changes, merge into an existing item, or reject with a reason. Anything unclear goes back to the proposer as a question; the proposal stays open.
3. On acceptance write the item to the log, then the closing event with the IDs. On rejection only the closing event. The proposer always gets the answer and the reason.

**Decisions.** The PM checks and records them; the person with the right decides (`decision-guide.md`). A product decision of the PO is valid with the PO's yes. When the PM sees a conflict with scope, contract or dates, it stays `Proposed` and is escalated, not overruled.

**Urgent.** A threat rated High or an issue that already hurts users or data: draft the message to the PM at once instead of waiting for the next review.

**Confidential.** Contract terms, amounts and what the repository's readers may not see are not written into a proposal, because everybody can read it. Tell the user to give it to the PM directly.

```yaml
type: raid-proposal            # file name: <YYYYMMDD>-<HHMMSS>-<person-slug>-raid-proposal.yml
on: YYYY-MM-DD
by: ""                         # proposer; on a closing event the person who answered
status: open                   # open | accepted | rejected | withdrawn
# open
item: risk                     # risk | assumption | issue | dependency | decision
change: new                    # new | update | close
target: ""                     # RAID ID, on update and close
text: ""                       # the item in one or two sentences
affects: []                    # kit IDs
suggested: ""                  # rating, owner, action, dates
source: ""                     # who said it, where, when; link when there is one
# closing event
closes: ""                     # file name of the open event
recorded_as: []                # RAID IDs, on accepted
reason: ""                     # required on rejected and withdrawn
```

Events are never edited. An `open` event without a closing event is waiting. The proposer may withdraw it.

## Actions

1. For each confirmed item that needs work, suggest one to three actions: what, who, by when, and which part of the risk it removes. Say what the suggestion is based on. "No action, review on <date>" is a valid suggestion.
2. The PM picks. An action with an owner and a date becomes a ticket (type `task`) in the tracker after the PM confirms the shown list; it records the RAID ID in `kit_id_field`. Write the ticket key into `Mitigation` or `Action`. Search for an existing ticket first.
3. RAID items themselves do not become tickets: one item with two statuses gets out of step. A team that wants them on its board can link to the log.
4. Without a tracker, the action stays in the cell with owner, date and `done` or `open`.

## Follow-up with the PM

At each review, and whenever the PM asks: read the tickets of the active items and suggest one next step per item.

| What the tracker or the log shows | Suggest |
|---|---|
| Action done | Ask whether the risk is really smaller: lower the rating, close, or add an action. A finished ticket does not close an item |
| Action overdue, or nothing changed since the last review | Reminder to its owner (draft), new date with a reason, other owner, or escalation |
| Same action overdue at two reviews in a row | Escalation by the table in the communication plan |
| Ticket closed without result, or deleted | New action, or accept the risk by a `DEC` |
| Active item rated High without any action | Suggest actions |
| Trigger has occurred | The risk becomes an issue |

The PM chooses; then the log and the tickets are updated. The agent does not chase people on its own: a message goes out only after the PM saw the text and the receivers.

## Rhythm

Proposed starting point. The PM decides; the agreed rhythm is a row of the communication matrix ("RAID review"), not a setting of this skill.

| When | What |
|---|---|
| Weekly, 15 to 30 minutes, best before the client progress meeting | High and overdue items, waiting proposals and decisions, late actions |
| On an event: a risk occurs, new High item, dependency missed, contract annex, approved change request | Only the items concerned |
| Monthly, and before each phase gate | The whole log, Low included |

Twice a week during UAT and shortly before a release; every two weeks in maintenance or in a quiet, small project. `Next review` proposed by rating: High 1 week, Medium 2 weeks, Low 1 month, never later than the date by which something must be done.

A scheduled run may prepare the view and report it (`weekly-status`, see the automation options of `project-kit`). It reads only: no answers to proposals, no changes, no messages to others.

## Keeping everyone informed

After the PM's changes are pushed, draft one short notice: what is new, changed or closed (IDs), what each named person has to do, link to the log at the commit.

- **To whom**: owners of the changed items, owners of the documents and tickets they affect, and the proposer. Not everybody for everything.
- **How**: a comment on the affected tickets, or the team channel named in the communication plan. The PM confirms text and receivers; one yes covers the shown list.
- People and agents take their picture from the log on the shared branch, not from the notice, a chat or an agent's memory. Every skill reads the current log before it relies on a RAID item.
