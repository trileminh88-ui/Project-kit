# Decision guide

Reference for `raid-log`. How a decision gets into the log so that a gate, another skill or a new team member can rely on it.

## What is worth a `DEC`

Record it when at least one holds: it limits or changes later work, it is expensive to reverse, somebody will ask "why did we do it this way?", a rule or gate criterion is waived, or a skill asks for a `DEC`. Everyday choices inside one task stay in the task.

The approval of a document (scope, PRD, story, plan) is an `approval` event of that document, not a `DEC`.

## Who may decide

| Decision | Decided by |
|---|---|
| Product behavior, priority, what a release contains within the approved scope | PO |
| Architecture, technology, technical limits | `dev-lead`. When scope, time or cost is touched, the PM too |
| Plan, capacity, how the team works | PM |
| Approved scope, contract dates, commercial terms, acceptance | The RACI `A` of that activity, usually after a change request (`cr-assessment`) |
| Waiver of a gate criterion | The approver of that gate (`project-kit`, lifecycle gates) |
| Waiver of another kit rule | The person whose approval the rule protects |
| Go/no-go, bugs accepted for a release | RACI `A` of release go/no-go |
| Accepting a risk rated High | The RACI `A` of what the risk threatens |
| Tailoring outside the registry | The approvers named in the tailoring rules |

The RACI and the decision rights in CTX-03 win over this table. When the RACI has no `A` for the matter, the decision stays `Proposed` and the gap is reported. In `solo` mode the user decides everything that is not the client's.

When somebody stands in for the decision maker, record both: `Lan for Jade (away, agreed by Tuan)`. An agent never decides and never stands in.

**Evidence.** The yes counts when the person gives it in the current conversation, or when a source shows it: signed document, e-mail, ticket comment, or a meeting checked against transcript or recording. A decision reported by someone else is `Proposed` until its maker or a source confirms it.

## The row

- `Decision`: one sentence that says what holds from now on. For a pending decision, the question and the recommended option, marked as a recommendation.
- `Decided by`: name and role. Pending: `To be decided by <name>`.
- `Rationale`: the main reason and the rejected options, each with a few words why. Longer: "See details".
- `Source`: where the decision was taken, and the items it belongs to.

## Details (ADR)

Add a block under `## Decision details` when the decision is technical and hard to reverse (architecture, data model, integration style, authentication, platform, main library), when there were several serious options, or when the reasoning does not fit in the row.

```markdown
### DEC-07 Keep the patient record in the existing system

- Context: <the situation and the constraints that count, with IDs>
- Options:
  1. <option>: <for>, <against>
  2. <option>: <for>, <against>
- Decision: <the option and why it wins>
- Consequences: <what becomes easier, what becomes harder, what has to be done>
- Revisit when: <the event that would reopen it, or "not planned">
```

Options nobody considered are not added afterwards as if they had been. When the repository already keeps ADRs elsewhere, leave them there: the row links to the file, and no block is written.

## Waivers

A waiver is a `DEC` that names: the rule or gate criterion (for example `G2: UAT sheet prepared`), the item or release it covers, the reason, the risk that is accepted with its `RSK`, and how long it holds: a date, a release or an event. After that its `State` becomes `Expired`. It covers only what it names. "Skip it this time" from someone who is not the approver is a proposal.

## Bugs accepted for a release

1. **Input**: the release and the list of open bugs, from `qa-execute`, `qa-report` or the user. Read the tickets when a connector is available; otherwise ask for ticket key, severity, broken `AC` or test case, effect on users, workaround and planned fix.
2. **Check**: a Blocker or Critical bug fails gate G2, so accepting it is also a waiver of that criterion by the gate approver. A bug that exists because the requirement is missing or wrong goes to `cr-assessment`.
3. **Write** one `DEC` per release: "Release <x.y> goes out with <ticket keys>", decided by the `A` of release go/no-go. When a bug is added later, that is a new `DEC`.
4. **Write** one `ISS` per bug: the effect on users in one sentence, `Affects:` with the `AC`, `Action` with workaround and planned fix (release, date or "no fix planned"), `Source` the ticket key, `State: Accepted <date> (DEC-xx)`. While the `DEC` is `Proposed`, the state is `Active`. A bug that already has an `ISS` keeps it.
5. **Hand off** to `qa-report` and `release-note` as known issues. When the ticket shows that the fix is released, the next review proposes `Resolved`.

## Changing a decision

A confirmed `DEC` keeps its text. A new decision gets a new `DEC` that names the old one, and the old row's state becomes `Superseded <date> → DEC-xx`, once the new one is confirmed. The documents built on the old decision are listed in the handoff. A typing error is corrected with the decision maker's yes and a new approval event.

A decision that was considered and declined is kept as `Confirmed` with the state `Rejected <date>: <reason>`, so that the question is not opened again without new facts.

## Approval event and checksum

Each `DEC` that becomes `Confirmed` gets one `approval` event with `section: raid#DEC-xx`. `by` is the person who decided, not the person who typed it. The other RAID items have no approval event; their confirmation is in the `history` event.

The checksum covers the row without its last cell (`State`, which changes later) and the details block when there is one. Calculate it after the final write:

```bash
awk -v id="DEC-07" '
  /^## /  { d = 0 }
  /^### / { d = ($2 == id); if (d) print; next }
  $0 ~ "^\\| *" id " *\\|" { sub(/[ \t\r]+$/, ""); sub(/\|[^|]*\|$/, "|"); print; next }
  d       { sub(/[ \t\r]+$/, ""); if (length($0)) print }
' docs/governance/raid.md | sha256sum | cut -c1-12   # macOS: shasum -a 256
```

Replace the path with `paths.raid`. Without a shell, leave `checksum` empty; never estimate it. The result `e3b0c44298fc` means that nothing was found: check the ID and the path.
