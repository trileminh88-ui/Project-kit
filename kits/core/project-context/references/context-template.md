# Context template

Reference for `project-context`. Layout of the context document at the marker path `paths.context`. The sections and approvers are the ones defined in the `project-kit` templates; this file adds the item layout and the minimum content.

## Item IDs

- A section is `CTX-01` to `CTX-09`. An item is `CTX-<section>.<number>`, for example `CTX-02.4`. Numbers run through the whole section, including its subsections, and are never reused.
- An insight is `INS-xx`, in its own table after CTX-09. It is outside the CTX sections, so adding one never touches an approved section.
- Cite a source as its CTX-09 item plus the location: `CTX-09.2, clause 4.1`. Without clause numbers or headings, use page, paragraph and opening words: `CTX-09.2, p. 3, para. 2 "The supplier shall..."`. Cite the user as `User, YYYY-MM-DD`.

## Layout

```markdown
# Project context: <project name>

## CTX-01 Overview

Approval: Proposed

| ID | Topic | Description | Status | Source | Confirmed by |
|---|---|---|---|---|---|
| CTX-01.1 | Problem | ... | Proposed | CTX-09.1, section 2 | PM <name>, YYYY-MM-DD; PO pending |

## CTX-02 Scope

Approval: Approved by <name>, YYYY-MM-DD

### In scope

| ID | Item | Status | Source | Confirmed by |
|---|---|---|---|---|

### Out of scope

### Deferred

### Undecided

## Insights

Not evidence. Nothing here is agreed scope.

| ID | Insight | Basis | Concerns | Limits | Decision |
|---|---|---|---|---|---|
| INS-01 | ... | <title, link, date read> or <CTX items> | CTX-02.4 | ... | Pending |
```

Every section starts with its `Approval:` line: `Proposed`, or `Approved by <name>, YYYY-MM-DD`. A section with nothing in it yet keeps its heading, the approval line and one `Open` item that says what is missing.

## Sections

| ID | Section | Columns after `ID` (then `Status`, `Source`, `Confirmed by`) | Minimum content | Approver (RACI `A` of) |
|---|---|---|---|---|
| CTX-01 | Overview | Topic, Description | Problem, goal, business value and how it will be measured, client or owner, project type (new, replacement, enhancement), end users | Scope approval |
| CTX-02 | Scope | Item, in the subsections In scope, Out of scope, Deferred, Undecided | At least the main capabilities in scope, explicit exclusions, deliverables other than software (training, data migration, documentation, support) | Scope approval |
| CTX-03 | Stakeholders | Name, Organization (internal, client, vendor), Project role, Decision rights, Needs from the project (what they must decide, receive or provide) | The person who approves scope, the person who signs acceptance, main contact on each side. A role without a known person is an `Open` item. Optional, as references only: sponsor and commercial contact, when known | Scope approval |
| CTX-04 | Timeline and delivery | Milestone or topic, Date, Fixed by (contract, client, internal) | Start, target go-live, contract milestones, reason behind any fixed date. Link to the delivery plan once it exists | Delivery plan approval |
| CTX-05 | Commercial basis | Topic, Summary | Contract type, signed or not, acceptance terms, change request process, warranty or support terms, where the original is held and by whom. On `internal` work (marker `project.work_type`) instead: business case, objectives, success metrics, how the budget is approved. No amounts | Commercial terms |
| CTX-06 | Product and platforms | Item, Type (product, platform, environment, integration, existing system), Description | Products, target platforms, systems to integrate or replace with their owner, environments | Scope approval |
| CTX-07 | Constraints and NFRs | Category, Constraint | Legal and compliance, security, data location, performance, availability, accessibility, languages, technology imposed by the client, permission to use AI on client material (SHOULD). Categories nobody has addressed form one `Open` item listing them | Scope approval |
| CTX-08 | Glossary seed | Term, Meaning in the source | Business terms, abbreviations, and words the sources use in different senses | PRD approval |
| CTX-09 | Sources | Source, Type, Date, Location, Confidential (Y/N), Notes | Every source, including those not read | Scope approval |

CTX-09 rows describe documents, so they have no `Status`, `Source` or `Confirmed by` column. Notes show the review coverage of the source.

Minimum content that does not apply (for example no contract on an internal project) is recorded as one item saying so, with its source. It is not left out.

## Approval checksum

The checksum in an `approval` event lets verify detect approved text that was edited later. It covers the text between the section's `Approval:` line and the next `## ` heading, with trailing spaces and blank lines removed: first 12 hex characters of its sha256. It includes the `Confirmed by` column. Calculate it after the final write:

```bash
awk -v s="CTX-02" '
  /^## /        { on = ($2 == s); next }
  !on           { next }
  /^Approval:/  { next }
  { sub(/[ \t\r]+$/, "") } NF { print }
' docs/context/context.md | sha256sum | cut -c1-12   # macOS: shasum -a 256
```

Replace the path with `paths.context`. For approval of a single item, hash its table row alone, without trailing spaces. CTX-09 grows with every new source, so its approval event has no checksum. Without a shell, leave `checksum` empty; never estimate it.
