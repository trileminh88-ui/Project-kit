# Skill contracts

Reference for `project-kit`. Each kit skill has a contract: what it reads, what it writes, when it may run and what it hands off. Route and agents use the contracts to chain skills without asking the user again for context; verify uses them to check that each skill wrote only where it may.

Contracts of planned skills are the target interface. A skill confirms or amends its row when it is built, in the same pull request.

## Rules for every kit skill

1. **Find the marker** (`project-kit` section 2). Without it, a standalone skill asks for what it needs; a "needs core" skill stops.
2. **Check the precondition.** If it is not met, say which input is missing and which skill produces it. Do not produce the output from unapproved inputs unless the user asks; then label every inherited statement `Assumption` (`project-context` and `system-analysis` use `Open` instead: they assume nothing).
3. **Read inputs from the marker `paths`**, never from hardcoded folders.
4. **Write only to its `writes` paths.** Anything else (RAID items, open questions, glossary terms found on the way) is returned as a handoff, not written.
5. **Keep IDs stable** and use the ID prefixes below. Never reuse a deleted ID.
6. **Tickets, not files, for work items.** Where `work_items` says `tracker`, the skill creates or updates tickets of the configured type through the tracker connector, after the user confirms the list. Each ticket records the kit IDs it covers in `kit_id_field`. Without a reachable connector, write an import file (CSV) in the skill's folder for the user to import, and say so. The ticket key becomes the item's ID.
7. **Record events** in the state log (marker schema reference): `approval` when someone approves a section, `history` for each write.
8. **Report new people.** A person in a source or conversation who decides, approves or has to be asked and is not in CTX-03 is returned under `For the context`. A new, changed or leaving stakeholder leads to `raci` after `project-context`.
9. **End with a handoff block** in the reply, so the user or `kit-lead` can chain the next step:

```text
Handoff
- Wrote: <paths and IDs>
- Status: <counts by evidence status>
- For RAID: <new risks, assumptions, issues, dependencies, decisions>   (to raid-log)
- For open questions: <questions>                                        (to project-kit update)
- Next: <skill> because <gate criterion or reason>
```

## ID prefixes

| Prefix | Item | Owner skill | Notes |
|---|---|---|---|
| `CTX-xx`, `Q-xx` | Context section, open question | `project-kit`, `project-context` | Fixed. Items inside a section are `CTX-xx.y`. `project-context` drafts questions; `project-kit update` assigns the `Q` ID |
| `INS-xx` | Insight in the context or the analysis: research or inference, never evidence | `project-context`, `system-analysis` | Proposed |
| `RSK`, `ASM`, `ISS`, `DEP`, `DEC` | RAID items | `raid-log` | Fixed |
| `RACI-xx`, `DEL-xx` | RACI row, delivery plan section | `raci`, `project-kit plan` | Fixed |
| `COM-xx`, `ESC-xx` | Communication matrix row, escalation row | `project-kit` at init, then `raci` | Proposed |
| `SA-xx` | Analysis item (as-is, gap, permission, data, integration), one sequence across the analysis files; parents `CTX` or `SA` | `system-analysis` | Proposed |
| `PRD-xx`, `REQ-xx` | PRD, requirement inside a PRD | `prd-writer` | Proposed |
| `EP-xx` | Epic | `epic-writer` | Proposed |
| `US-xx`, `AC-xx.y` | User story, acceptance criterion (AC IDs are scoped to their story: `US-04/AC-02.1`) | `write-user-story` | AC fixed, US proposed |
| Ticket key (for example `ABC-123`), or `TASK-xx` in the repository | Engineering task | `dev-plan` | Ticket key when `work_items.tasks: tracker` |
| Ticket key, or `TC-xx` / `BUG-xx` in the repository | Test case, bug | `qa-*` | Ticket key when `work_items` says `tracker` (the default) |
| `UAT-xx` | UAT item | `qa-uat` | Proposed |
| `CR-xx` | Change request | `cr-assessment` | Proposed |
| `REL-x.y` | Release (name from DEL-02) | `project-kit plan` | Proposed |
| `KT-xx` | Handover pack item | `knowledge-transfer` | Proposed |

Every item that implements or tests another names its parent IDs (for example a test case lists the `AC` it covers). `/project-kit trace` builds the trace from these links.

## Contracts

`writes` uses marker `paths` keys. "Approved" means an `approval` event exists for that section or item.

| Skill | Consumes | Precondition | Produces (writes) | Hands off to |
|---|---|---|---|---|
| `project-kit` | Marker, all kit documents, state log | Marker exists (init: none exists) | Marker, `context`, `open_questions`, `raid`, `raci`, `communication` drafts at init, `delivery_plan`, `trace`, `state_log` | Any skill, by next action |
| `project-context` | Sources (handover, business case, contract or SOW, notes, meeting transcripts), marker, state log | Marker exists, or called by init stage 1 (then it returns a draft with everything pending, and init writes it). PM confirms every clause, PO also the business parts; no `Assumption` items. PM and PO have the same rights and may work in parallel, each in an own review file under `sources`, then merge | `context` CTX-01 to CTX-09 and `INS-xx`, `sources` | `project-kit update` (questions, configuration), `raci` (new, changed or leaving stakeholders), `raid-log`, `cr-assessment` (approved scope, dates or terms), `project-kit plan` (client-approved milestones), `system-analysis` or `prd-writer` |
| `system-analysis` | CTX-01, CTX-02, CTX-06 to CTX-08, existing system documents, interviews, read-only access | CTX-02 approved (before that only the as-is). PM, PO and technical owner confirm; no `Assumption` items | `requirements`/analysis `SA-xx`, `INS-xx` | `prd-writer`, `raid-log`, `project-context` (systems, terms), `cr-assessment` (needs outside scope) |
| `prd-writer` | CTX-01, CTX-02, CTX-07, analysis | CTX-02 approved | `requirements`/prd `PRD-xx`, `REQ-xx` | `epic-writer` or `write-user-story`, `project-kit plan` |
| `epic-writer` | Approved PRD | PRD approved | `requirements`/epics `EP-xx` (parents `REQ`) | `write-user-story`, `project-kit plan` |
| `write-user-story` | Approved epic or PRD, sibling stories, glossary | Parent approved (or the user accepts `Assumption`) | `requirements`/stories `US-xx`, `AC-xx.y` (parents `EP` or `REQ`) | `dev-plan`, `qa-test-design`, `product-ui-spec` |
| `flow-diagram` | Stories, PRD | None | `design` diagrams | `write-user-story` |
| `glossary-builder` | All requirements, CTX-08 | None | `design` glossary | `project-kit update` (CTX-08) |
| `raid-log` | Handoff blocks, discussions and transcripts the user names, contract or SOW, action tickets (read-only), context, open questions, RACI, plan, existing RAID sheets, bugs proposed for acceptance (ticket key, severity, `AC` or test case, effect, workaround, planned fix) | Marker exists. The PM confirms items; a `DEC` is confirmed only by the person who may take it. Items from other roles are `raid-proposal` events until the PM answers. Contract material only for the PM or with the commercial `A`'s permission. An `ASM` needs a source or person behind it and never closes an `Open` item | `raid` (`RSK`, `ASM`, `ISS`, `DEP`, `DEC` with details), events `raid-proposal` and `approval` (`raid#DEC-xx`), action tickets recording their RAID ID | `project-kit` (gates use `DEC`; plan), `qa-strategy` (risks rated High), `qa-report` and `release-note` (accepted bugs), `cr-assessment` |
| `raci` | `people`, `roles_in_use`, `schedule`, CTX-02 to CTX-05, stakeholder changes, existing RACI sheets, approval requests waiting for an absent person | Marker exists. The PM confirms rows; an `A` moves only with the yes of the person who holds it or a source; the client's `A` needs a source. The `A` of commercial terms confirms who may read contract material, the `A` of client communication the communication plan. Response times are agreed by the person who responds | `raci` (`RACI-xx`, stakeholders, stand-ins, contract access, changes), `communication` (`COM-xx`, `ESC-xx`), events `approval` (`raci#...`, `communication#...`) | Every skill that needs an approver, stand-in or escalation path; `project-context` (people missing in CTX-03), `project-kit update` (people, roles, working hours), `raid-log` |
| `cr-assessment` | Approved scope, plan, the request | CTX-02 approved | `change_requests` `CR-xx` | `raid-log`, `project-kit plan`, `prd-writer` |
| `dev-plan` | Approved stories and AC, DEL-01 | Story AC approved | Task tickets (or `dev_tasks` `TASK-xx`), each recording its `US` and `AC` | Build (companion), `dev-review` |
| `dev-review` | Diff, tasks, AC, DEL-01 DoD | Task exists | Review findings in the PR or `dev_tasks` | `qa-test-design`, `cr-assessment` (missing requirement) |
| `qa-strategy` | Context, plan, RAID risks | DEL-01 approved | `qa` strategy | `qa-test-design` |
| `qa-test-design` | Approved AC, strategy | Strategy approved | Test case tickets recording their `AC` (or `qa` `TC-xx`); RTM in `qa` | `qa-execute`, Playwright Test Agents |
| `qa-execute` | Test case tickets, build | Test cases exist | Results on the test case tickets, bug tickets recording the `AC` or `TC` they break (or `qa` files) | `dev-plan` (fixes), `qa-report` |
| `qa-uat` | Approved AC, release scope | G2 criteria met except the UAT sheet | `qa` UAT sheet `UAT-xx`, sign-off record | `qa-report` |
| `qa-report` | Results, bugs, RTM | Test run exists | `qa` report with go/no-go | `release-note`, gate G3 |
| `product-ui-spec` | Stories, design system | Story exists | `design`/ui-spec | `prototype`, `write-user-story` |
| `prototype` | UI spec | UI spec exists | `design`/prototype | `qa-uat` (walkthrough) |
| `release-dashboard` | Tracker (read-only), plan, trace | Tracker connected | `release` dashboard config | Gate G4 |
| `release-note` | Release scope, trace, `qa-report` | Release in DEL-02 | `release` notes | Gate G3 |
| `tracker-migration` | Source and target trackers | User confirms both | `release` migration log | `project-kit update` (tools) |
| `cicd-pipeline` | `environments`, `branching`, CI system | `devops` enabled | `devops` pipeline design, runbooks (K4) | Gate G3 |
| `knowledge-transfer` | K1 to K7, state log, trace | Phase `release` or later | `maintenance` handover pack `KT-xx` (K8) | Gate G4, `support-triage` |
| `support-triage` | Handover pack, RAID, trace | Phase `maintenance` | `maintenance` tickets triage log | `qa-execute`, `cr-assessment`, `dev-plan` |
| `project-closure` | Everything | Phase `maintenance` | `maintenance` closure report | Gate G5 |
