# Lifecycle gates

Reference for `project-kit`. Defines the project phases, the gate that closes each phase, and the knowledge that each phase must leave behind for handover. Route uses the gates to pick the next action; verify checks them; a phase changes only when its gate passes.

## Phases and gates

`project.phase` moves forward one step at a time. Each gate has an ID, criteria and an approver (the RACI `A` of the named activity). A criterion is met only when its evidence exists in the repository with the stated approval in the state log.

| Gate | From → to | Criteria (all must hold) | Producing skill when unmet | Approver (RACI activity) |
|---|---|---|---|---|
| G1 | discovery → delivery | CTX-01, CTX-02, CTX-03 approved · RACI has no Blocker warning · at least one PRD approved (or an approved epic map for the first release) · delivery plan DEL-01 and DEL-02 approved · `tools.tracker.system` and `management.system` not `tbd` · no Open question that blocks scope or dates | `project-context`, `raci`, `prd-writer`, `epic-writer`, `project-kit plan`, `project-kit update` | Scope approval |
| G2 | delivery → uat | Every story in the release scope (DEL-02) has approved AC · every engineering task of those stories is done and passed `dev-review` · test strategy approved · every in-scope AC is covered by a test case or justified in the RTM · no open Blocker or Critical bug · UAT sheet prepared | `write-user-story`, `dev-plan`, `dev-review`, `qa-strategy`, `qa-test-design`, `qa-execute`, `qa-uat` | Release go/no-go |
| G3 | uat → release | UAT signed off by the `client-approver` (client work) or the PO (internal) · `qa-report` verdict is go · release note drafted · every target environment has an `approver_role` · knowledge capture items K1 to K6 are in place (below) | `qa-uat`, `qa-report`, `release-note`, `cicd-pipeline`, `project-kit update` | Release go/no-go |
| G4 | release → maintenance | Go/no-go recorded as a `DEC` in RAID · production deployment confirmed by its approver · handover pack approved (K1 to K8) · support model and response times recorded in CTX-05 or CTX-07 · open issues, risks and CRs have an owner on the receiving side | `release-dashboard`, `raid-log`, `knowledge-transfer` | Production deployment |
| G5 | maintenance → closed | Closure report approved · open items transferred or closed · access and environments handed over (names only, never secrets) | `project-closure` | Scope approval |

- A gate is checked, never forced. If a criterion cannot apply (for example no UAT on an internal tool), the approver records a `DEC` that waives it, and verify accepts the waiver.
- Moving a phase writes a `phase-change` event in the state log and updates `project.phase`. Both wait for the gate approver's confirmation in the current conversation.
- A project may move back a phase (for example a failed UAT returns to delivery). Moving back needs a `DEC` with the reason and is not gated.

## Next action

Route computes the next action from the gate of the current phase:

1. Evaluate the gate criteria in the order listed.
2. The first unmet criterion is the next action. Name the producing skill, the document or ID it would create, and the person whose role holds `R` for it.
3. List at most three more unmet criteria as "after that".
4. If every criterion is met, the next action is to ask the gate approver to approve the phase change.
5. Outside the gate, also surface: overdue RAID items, `raid-proposal` events that wait for the PM, open questions older than 14 days, open `config-proposal` events, stakeholders in CTX-03 or `people` without a current row in `## Stakeholders` of the RACI file (to `raci`), and trace gaps from the last trace (missing tests, untraced stories).

A missing skill (planned, not installed) is still named, with its sub-kit and the note that it is not installed. The user may produce the document by hand.

## Knowledge capture for handover

Maintenance is a separate wave (wave 7), often run by another team. It only works if earlier phases leave the knowledge behind as they go. These items are written by the skills that own them, during delivery, not reconstructed at the end. Verify reports missing items from the `delivery` phase on (Warning), and G3 and G4 require them.

| ID | Knowledge | Where it lives | Owning skill |
|---|---|---|---|
| K1 | Why: decisions with rationale (`DEC`), including rejected options and waivers | RAID log | `raid-log` |
| K2 | What: approved scope, PRDs, epics, stories with AC, glossary | `paths.requirements`, CTX-02, CTX-08 | `prd-writer`, `epic-writer`, `write-user-story`, `glossary-builder` |
| K3 | How it is built: system context, integrations, data, architecture notes and ADRs | `paths.requirements` analysis, `paths.devops`, ADRs in RAID | `system-analysis`, `dev-review`, `raid-log` |
| K4 | How it is run: environments, deploy flow, branch strategy, runbooks, monitoring | `paths.devops` | `cicd-pipeline` |
| K5 | How it is tested: strategy, test cases, RTM, regression suite, known issues | `paths.qa` for strategy, RTM and reports; tracker for test case and bug tickets, with saved filters linked from `paths.qa` | `qa-*` skills |
| K6 | Traceability from requirement to release | `paths.trace` | `project-kit trace` |
| K7 | Who: people, roles, RACI, contacts on each side, access holders (names only) | marker `people`, RACI | `project-kit`, `raci` |
| K8 | Handover pack: index of K1 to K7, open items, support model, first-30-days plan for the receiving team | `paths.maintenance` | `knowledge-transfer` |

The handover pack (K8) is an index that links to K1 to K7. It does not copy them. When the knowledge index is enabled, it is the receiving team's starting point for queries.
