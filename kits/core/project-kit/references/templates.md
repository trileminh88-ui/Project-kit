# Document templates

Reference for `project-kit`. Templates for the documents that `project-kit` creates or delegates. Sub-kit skills own the templates of their own documents.

Every section and item has a stable ID. Never reuse a deleted ID. Each item shows `Status` and `Source`.

**Project context** (`docs/context/context.md`, `CTX-xx`). The expected approver is the `A` of the linked RACI activity. When `project-context` is installed, its `references/context-template.md` gives the item layout (`CTX-xx.y`), the minimum content per section and the approval checksum; the sections and approvers are the same.

| ID | Section | Content | Approver from RACI |
|---|---|---|---|
| CTX-01 | Overview | Problem, goal, business value, client, project type | Scope approval |
| CTX-02 | Scope | In scope, out of scope, deferred | Scope approval |
| CTX-03 | Stakeholders | Stakeholder list: people, side, roles, decision rights, what each needs from the project | Scope approval |
| CTX-04 | Timeline and delivery | Phase, milestones, key dates, delivery plan | Delivery plan approval |
| CTX-05 | Commercial basis | Contract or SOW type, CR process, acceptance terms. Summary and location only | Commercial terms |
| CTX-06 | Product and platforms | Products, platforms, environments, integrations | Scope approval |
| CTX-07 | Constraints and NFRs | Confirmed constraints and non-functional requirements | Scope approval |
| CTX-08 | Glossary seed | Business terms found in sources | PRD approval |
| CTX-09 | Sources | `# | Source | Type | Date | Location | Confidential (Y/N) | Notes` | Scope approval |

**RAID log** (`docs/governance/raid.md`): one table per type, ID prefixes `RSK`, `ASM`, `ISS`, `DEP`, `DEC`.

- Risks: `ID | Risk | Category | Impact (H/M/L) | Likelihood (H/M/L) | Response (avoid / reduce / transfer / accept) | Mitigation | Trigger | Owner | Next review | Status | Source | State`
- Assumptions: `ID | Assumption | If wrong | Owner | Validate by | Status | Source | State`
- Issues: `ID | Issue | Impact | Action | Owner | Due | Status | Source | State`
- Dependencies: `ID | Dependency | On whom / what | Needed by | Owner | Status | Source | State`
- Decisions: `ID | Decision | Decided by | Date | Rationale | Status | Source | State`

`Status` says whether the entry is agreed (`Proposed`, `Confirmed`, `Open`); `State` says where it stands (`Active` for a new item, `Pending` for a new decision). The full list of states, the rating and the decision details are in the `raid-log` skill.

First risk list at init: go through the categories scope, schedule, people and capacity, client dependencies, third parties and integrations, data and security, legal and compliance, technology, commercial, handover. Write a risk only when a source or a person gives a reason for it; rating, response and owner are proposed for the PM to confirm. A category with nothing in the sources becomes one question to the PM, not an invented risk. Commercial risks carry no amounts.

**Communication plan** (`docs/governance/communication.md`, marker path `communication`). Approver: the `A` of client communication.

- Communication matrix, `COM-xx`: `ID | What | Purpose | Audience (CTX-03 items) | Prepared by | Approved before sending by | Channel | Frequency or trigger | Status | Source`. Start with: internal team sync, RAID review (propose weekly; the PM decides), client progress meeting, status report, meeting recap, requests for approval, change requests, release and UAT announcements, incident notice.
- Escalation table, `ESC-xx`: `ID | Trigger | Level | From | To | Respond within | Channel | If no answer | Status | Source`. One row per level. Cover at least: PM and PO cannot decide or disagree, a client answer is overdue, scope or contract dispute, a date at risk, Blocker or Critical bug, security or data incident.
- Rules: who may speak to the client on scope, dates and money; the language used with the client; what stays internal.

Every `To` is a named person or a role that a person holds; optional references from CTX-03 (sponsor, commercial contact) may be named. An unknown person, channel or response time is `Open` with a question. Response times are agreed by the people who must respond; never fill in a usual value. Private phone numbers and personal e-mail addresses stay out: name the channel only.

**RACI** (`docs/governance/raci.md`, `RACI-xx` rows): rows are activities, columns are role IDs, cells are `R`, `A`, `A/R` (the same role does both), `C`, `I` or empty, followed by `Status`, `Source` and `Note`. When several people hold the role with the `A`, the cell names one: `A (Name)`. Start with: scope approval, delivery plan approval, commercial terms, PRD approval, US/AC approval, change request approval, test strategy approval, UAT sign-off, release go/no-go, production deployment, client communication, stakeholder changes, tracker updates. Add project-specific activities from sources. Keep these names: gates and skills look up the approver by them. Below the table list warnings: missing A, two A, no R, role without a person. Then the sections `## Stakeholders` (one row per CTX-03 person with their part, so that a new person without a row is noticed), `## Stand-ins` (who confirms when a role is away; for the PM, a person named in advance), `## Stand-in periods`, `## Contract access` (the PM only, unless the `A` of commercial terms allows more) and `## Changes`. The columns and the starting proposal per activity are in the `raci` skill, `references/raci-template.md`.

**Delivery plan** (`docs/delivery/plan.md`, `DEL-xx`). Approver: the `A` of delivery plan approval.

| ID | Section | Content |
|---|---|---|
| DEL-01 | Delivery approach | Sprints or Kanban, sprint length, ceremonies, environments, definition of done |
| DEL-02 | Release roadmap | `Release | Goal | PRDs / epics included | Target date | Exit gate | Status | Source` |
| DEL-03 | Milestones | `ID | Milestone | Date | Owner | Gate | Status` (contract milestones marked) |
| DEL-04 | Iteration plan | `Sprint | Dates | Planned epics / stories | Capacity | Status`. Omit for Kanban |
| DEL-05 | Scope traceability | `PRD requirement | Epic | Release | Status (planned / deferred)` |
| DEL-06 | Dependencies and critical path | Ordered chain of work and linked `DEP` IDs |
| DEL-07 | Quality gates | Per release: test strategy, AC coverage, blocker bugs, UAT sign-off, go/no-go, with owners |
| DEL-08 | Capacity and assumptions | People and availability, linked `ASM` IDs |
| DEL-09 | Plan risks | Linked `RSK` IDs and schedule buffer |
| DEL-10 | Roadmap chart | Gantt chart generated from DEL-02, DEL-03 and DEL-04 |

Roadmap chart rules:
- The tables are the source of truth. The chart is derived: regenerate it whenever DEL-02, DEL-03 or DEL-04 change, and never edit dates only in the chart. DEL-10 needs no separate approval.
- Use the marker `schedule.roadmap_unit` for the time axis unless the user asks for another.
- In the repository, embed a Mermaid `gantt` block (renders natively on GitHub, GitLab and Obsidian): one `section` per release, one bar per epic or sprint, milestones as `milestone` items, critical-path bars as `crit`, and `(proposed)` in the label of any bar with a `Proposed` date.
- For documents sent outside the team, render the same chart to PNG, or offer a dashboard page. Sending it still waits for confirmation.

**Open questions** (`docs/context/open-questions.md`, `Q-xx`): `ID | Question | Why it matters | Owner | Raised | Due | Status | Answer | Source`. Answered questions keep their row with the answer and date.
