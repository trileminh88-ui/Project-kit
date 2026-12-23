# Document templates

Reference for `project-kit`. Templates for the documents that `project-kit` creates or delegates. Sub-kit skills own the templates of their own documents.

Every section and item has a stable ID. Never reuse a deleted ID. Each item shows `Status` and `Source`.

**Project context** (`docs/context/context.md`, `CTX-xx`). The expected approver is the `A` of the linked RACI activity. When `project-context` is installed, its `references/context-template.md` gives the item layout (`CTX-xx.y`), the minimum content per section and the approval checksum; the sections and approvers are the same.

| ID | Section | Content | Approver from RACI |
|---|---|---|---|
| CTX-01 | Overview | Problem, goal, business value, client, project type | Scope approval |
| CTX-02 | Scope | In scope, out of scope, deferred | Scope approval |
| CTX-03 | Stakeholders | People, side, roles, decision rights | Scope approval |
| CTX-04 | Timeline and delivery | Phase, milestones, key dates, delivery plan | Delivery plan approval |
| CTX-05 | Commercial basis | Contract or SOW type, CR process, acceptance terms. Summary and location only | Commercial terms |
| CTX-06 | Product and platforms | Products, platforms, environments, integrations | Scope approval |
| CTX-07 | Constraints and NFRs | Confirmed constraints and non-functional requirements | Scope approval |
| CTX-08 | Glossary seed | Business terms found in sources | PRD approval |
| CTX-09 | Sources | `# | Source | Type | Date | Location | Confidential (Y/N) | Notes` | Scope approval |

**RAID log** (`docs/governance/raid.md`): one table per type, ID prefixes `RSK`, `ASM`, `ISS`, `DEP`, `DEC`.

- Risks: `ID | Risk | Impact (H/M/L) | Likelihood (H/M/L) | Owner | Mitigation | Next review | Status | Source`
- Assumptions: `ID | Assumption | Owner | Validate by | Status | Source`
- Issues: `ID | Issue | Impact | Owner | Due | Status | Source`
- Dependencies: `ID | Dependency | On whom / what | Needed by | Owner | Status | Source`
- Decisions: `ID | Decision | Decided by | Date | Rationale | Source`

**RACI** (`docs/governance/raci.md`, `RACI-xx` rows): rows are activities, columns are role IDs, cells are `R`, `A`, `C`, `I` or empty. Start with: scope approval, delivery plan approval, commercial terms, PRD approval, US/AC approval, change request approval, test strategy approval, UAT sign-off, release go/no-go, production deployment, client communication, tracker updates. Add project-specific activities from sources. Below the table list warnings: missing A, two A, no R, role without a person.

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
