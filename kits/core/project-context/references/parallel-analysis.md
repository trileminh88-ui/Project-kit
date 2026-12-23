# Parallel analysis

Reference for `project-context`. How the PM and the PO analyze the same sources at the same time, each with their own agent, and how the two results become one context.

## 1. Same rights

In this skill the PM and the PO have the same rights: both may load sources, run every mode, see the same sources and review tables, ask for research, answer questions, draft proposals and start the merge. Neither works on a reduced view.

- What stays different is only what needs **both**: business parts need the PM and the PO (`references/confirmation-guide.md`, section 2). Either may also comment on or question any other clause; an objection keeps the item `Open`.
- The same rights here do not change the RACI (one `A` per activity), the config owners in the marker, or who may see a confidential original. If one of them cannot open a source, say so at the start: the comparison is not equal until both can read it. Access is granted by the person who holds the source, not by this skill.

## 2. Before starting

1. Register all sources in CTX-09 once, commit, and let the user push, so that both work with the same source numbers. If this has not happened, do it first.
2. Agree which sources are analyzed in parallel. Contract or SOW, brief and handover are worth two readings; a stakeholder list usually is not.

## 3. Each person's analysis

- Each person works in their own review file: `paths.sources` + `reviews/CTX-09.<x>-<person-slug>.md`. Nobody writes to `paths.context` during the parallel part, so the two never conflict in Git.
- The file has the clause review table (`references/confirmation-guide.md`, section 1) plus a `Decision` column: `Confirmed`, `Corrected: <wording>`, `Rejected: <reason>`, `Cannot decide` or empty.
- New items have no CTX number yet. Write the target section (`CTX-02, new`). Numbers are given at the merge.
- The review file is committed. For a confidential source, leave out the quoted text and give the clause number, or page, paragraph and at most five opening words. Never write amounts.
- **Read independently.** When the other person's file exists, say so, but do not show its readings or use them before this person's review is finished. Two independent readings find more than one reading confirmed twice.

## 4. Merge

Either person starts it when both reviews are finished, or with one review when the other person will confirm later. Pull first. Compare clause by clause; when the two split the text differently, align the rows by position in the source.

| PM and PO | Result |
|---|---|
| Same reading, both confirmed | One item, `Confirmed`, both names |
| Same reading, one has not decided | `Proposed` with the missing person `pending` when their confirmation is needed; otherwise `Confirmed` |
| Same meaning, different wording | Propose one wording; both accept it, or it stays pending |
| Different readings | One `Open` item with both readings and names. Discuss it together first; if they do not agree, escalate or ask the client (`references/confirmation-guide.md`, section 4) |
| Only one of them found it | Show it to the other person as a new row to confirm |
| One rejected it, the other confirmed it | Treated as different readings |
| Different questions or insights | Keep all, merge duplicates |

1. Never pick a reading, average two answers or prefer one role.
2. Show the merge result: agreed, different, found by one only, pending. Differences come first.
3. Continue with "Review and approve" in `SKILL.md`. One person writes the merged result to `paths.context`, after the check for changes by others.
4. Add to the notes of the CTX-09 row: `Merged <date> from reviews by <names>`. Keep the review files; they show who read what.

If the context changed on the remote since the pull, stop and rebuild the merge. Never overwrite the other person's work.
