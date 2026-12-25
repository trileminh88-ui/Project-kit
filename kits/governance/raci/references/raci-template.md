# RACI template

Reference for `raci`. One file at `paths.raci`.

## 1. Layout

```markdown
# RACI: <project name>

## Matrix

| ID | Activity | pm | po | ba | dev-lead | qa | client-approver | Status | Source | Note |
|---|---|---|---|---|---|---|---|---|---|---|

Warnings:
- <Blocker or Warning, row, what is missing>

## Stakeholders

| ID | Name | Part | Rows | Last change | Status | Source |
|---|---|---|---|---|---|---|

## Stand-ins

| Role | Away when | Reminder after | Asked instead | Agreed by | Status | Source |
|---|---|---|---|---|---|---|

## Stand-in periods

| Role | From | To | Covered by | For | Named by | Status |
|---|---|---|---|---|---|---|

## Contract access

| Person | May read | Allowed by | Date | Status | Source |
|---|---|---|---|---|---|

## Changes

| Date | Row | A before | A after | Reason | Confirmed by |
|---|---|---|---|---|---|
```

- Role columns: every role in the marker `roles_in_use`, spelled as its role ID, `client-approver` last. A sponsor or commercial contact has no column; name them in `Note`.
- A section without rows keeps its heading and the line "None recorded." On `internal` work without private documents, leave `## Contract access` out.
- An older file without these columns or sections stays valid. Show what would be added, and add it after a yes.
- `Status`: `Proposed`, `Confirmed`, `Open` (the reason goes into `Note`), `Retired <date>`. Nothing else in the cell.

## 2. Letters

| Cell | Meaning |
|---|---|
| `R` | Does the work or prepares the document. One or more |
| `A` | Decides and answers for the result. Exactly one |
| `A/R` | The same role does both |
| `C` | Is asked before the decision; the answer is awaited |
| `I` | Is told after the decision |
| `A (Name)` | Used when several people hold the role; the same for `A/R (Name)` |

## 3. Starting proposal

Everything here is `Proposed` with the source `Kit default` until confirmed. A contract, SOW, approved context or the user's own words win. `client` and `internal` are the values of the marker `project.work_type`; where only one `A` is given, it is the same for both.

**Used by the kit.** Gates and skills find the approver by these names.

| Activity | `A` | `R` | `C` | `I` | Decides about |
|---|---|---|---|---|---|
| Scope approval | `client`: pm, or client-approver where the contract says so. `internal`: po | pm, po | ba, dev-lead | qa | Context sections CTX-01 to CTX-03, CTX-06, CTX-07, CTX-09; gates G1 and G5 |
| Delivery plan approval | pm | pm | po, dev-lead, qa | ba, developer | Plan sections, CTX-04 |
| Commercial terms | pm | pm | - | - | CTX-05, who may read contract material |
| PRD approval | po | ba | pm, dev-lead | qa, designer | Analysis, PRD and its breakdown, CTX-08 |
| US/AC approval | po | ba | dev-lead, qa, designer | pm, developer | Epics, stories, acceptance criteria |
| Change request approval | The role that approves scope | pm | po, dev-lead | ba, qa | Change requests. The client signs as the contract requires |
| Test strategy approval | pm | qa | po, dev-lead | ba | Test strategy |
| UAT sign-off | `client`: client-approver. `internal`: po | qa | pm, ba | dev-lead | Acceptance |
| Release go/no-go | release-manager | qa | pm, po, dev-lead | client-approver, support | Gates G2 and G3, bugs accepted for a release |
| Production deployment | release-manager | devops | dev-lead | pm, qa, support | Gate G4 |
| Client communication | pm | pm | po | dev-lead, ba, qa | Communication plan. On `internal` work: communication with the stakeholders |
| Stakeholder changes | pm | pm, po | - | dev-lead, ba, qa | Which part a new, changed or leaving stakeholder takes. The text of CTX-03 itself is approved with the scope |
| Tracker updates | pm | Every role that owns tickets | - | - | How the board is kept |

**Optional**, when the sub-kit is enabled or the user asks:

| Activity | `A` | `R` | When |
|---|---|---|---|
| Code review and merge | dev-lead | dev-lead, developer | `dev` |
| UI specification approval | po | designer | `design` |
| Handover acceptance | support | release-manager, dev-lead | `maintenance` |

Rules:
- Leave out roles that are not in use. When that removes the `A`, the row is `Open`: suggest a role that is in use, with the reason, and ask. Common suggestions are pm for release-manager, dev-lead for devops (as `R`) and pm for po, but the PM decides.
- When a source says that the client approves something without naming who, the row is `Open` with a question. Do not fill in pm.
- When the commercial decision is taken by somebody outside the roles, pm keeps the `A` for bringing in that decision, and `Note` names the person as a reference.
- Project activities come from sources: data migration, security review, legal check, training. Name them as a decision or result ("Migration result accepted").

## 4. Contract access

Contract, SOW, prices and payment terms are read by the PM only, unless the `A` of commercial terms allows somebody else. One row per additional person: what they may read (document or clauses, no content), who allowed it and when. The PM needs no row, except when the PM is not the `A` of commercial terms: then ask that person to confirm the PM's access too.

The permission does not move any file. Contract files stay outside the shared repository, and the person who holds them hands them over. Withdrawing a permission: `Status: Retired <date>`; remind the holder to remove the access as well.

Everyone else gets what was confirmed for the shared context: scope, dates, acceptance and the change process, without amounts.

## 5. Approval events and checksum

| `section` | Approver |
|---|---|
| `raci#matrix`, `raci#stand-ins` | The PM. The other people whose yes was needed are named in `Source` or `Agreed by` |
| `raci#contract-access` | The `A` of commercial terms |
| `communication#matrix`, `communication#escalation` | The `A` of client communication |

One event covers the rows with `Status: Confirmed` in that section at that moment. Rows that are `Proposed` or `Open` are not covered and may still change. Every later change of a confirmed row needs a new event. Stakeholders, stand-in periods and changes have no event of their own.

The checksum covers the header row and the confirmed rows of the section. Calculate it after the final write:

```bash
awk -v h="Matrix" '
  /^## / { s = ($0 ~ "^## " h "[ \t\r]*$"); n = 0; next }
  s && /^\|/ { n++; sub(/[ \t\r]+$/, ""); if (n == 1 || /\| *Confirmed *\|/) print }
' docs/governance/raci.md | sha256sum | cut -c1-12   # macOS: shasum -a 256
```

Use the heading of the section: `Matrix`, `Stand-ins`, `Contract access`, and in the file at `paths.communication` `Communication matrix`, `Escalation table`. Replace the path with the marker path. Without a shell, leave `checksum` empty; never estimate it. The result `e3b0c44298fc` means that the section was not found.

**Who was the `A` on a given day** is answered by the matrix and `## Changes`: go back from today's row through the later changes. An approval is judged by the `A` of its own date.
