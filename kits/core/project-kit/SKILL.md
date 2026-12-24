---
name: "project-kit"
description: "Set up, update, verify and route the software-development project kit in a shared Git repository. Use for /project-kit init, update, plan (delivery roadmap), trace (requirement-to-release traceability), index (optional RAG knowledge index), handoff (pass work to another person and get their answer), verify or status, or to pick the next kit skill where a .project-kit.yml marker exists."
metadata:
  version: "0.14.1"
---

# Project Kit

Entry point and orchestrator of the kit. It owns the project marker, the repository layout, the lifecycle gates, the skill contracts and routing to the other kit skills and agents. It does not write PRDs, stories or test cases itself.

The team shares one Git repository. Each member installs the core kit plus the sub-kits for their roles, and works in the same repository.

Reference files, read when the step needs them:

| File | Content |
|---|---|
| `references/registry.yml` | The organization's list of sub-kits, skills, roles and agents, with status and version |
| `references/marker-schema.md` | Marker fields, configuration keys and owners, state log format |
| `references/lifecycle-gates.md` | Phases, gates G1 to G5, next-action rules, knowledge capture K1 to K8 |
| `references/skill-contracts.md` | Rules for every kit skill, ID prefixes, per-skill contracts and handoff block |
| `references/templates.md` | Templates for context, RAID, RACI, communication plan, delivery plan, open questions |
| `references/ready-rules.md` | When each step may be handed over, what is created then, and the check before anyone starts |
| `references/handoffs.md` | Work items in the tracker: creating them, handing over to the next person, answers, progress |
| `references/knowledge-index.md` | Optional RAG knowledge index |
| `references/automation.md` | Triggers by management system (Jira, GitHub, GitLab, Trello, ...) |
| `references/work-types.md` | What differs between client work (outsource product) and in-house product work (R&D) |
| `references/tailoring.md` | Adding private sub-kits, skills or documents beside the kit without changing its structure |

## 1. Pick the command

| Request | Command | Writes |
|---|---|---|
| `/project-kit init`, "set up the kit for this project" | Init (section 7) | Marker, folders, draft documents, state log after one confirmation; approvals follow in stage 2 |
| `/project-kit update`, new documents, people, scope, tools, kits or phase changed | Update (section 8) | Unapproved parts directly, approved parts after re-approval, configuration only by a config owner |
| `/project-kit plan`, "define the delivery plan / roadmap" | Plan (section 9) | Delivery plan, after approval |
| `/project-kit trace`, "rebuild the traceability" | Trace (section 11) | The generated trace file only |
| `/project-kit index`, "rebuild the knowledge index" | Index (section 10) | Local index only, after confirmation |
| `/project-kit handoff`, "hand this over to...", "accept" or "return" a handoff | Handoff (`references/handoffs.md`) | Work items in the tracker (created, moved, assigned), after one confirmation |
| `/project-kit verify`, "check the kit setup" | Verify (section 12) | Nothing. Report only |
| `/project-kit`, `/project-kit status`, "what should I run next" | Route (section 13) | Nothing |

If the command is unclear, ask one short question.

## 2. Activation

The kit is active only when a marker file `.project-kit.yml` with `type: software-development` exists.

- Look for the marker in the working folder, then its parents up to the repository root. In a Claude Project, look in the project files.
- Nearest marker wins. Report nested markers instead of merging them.
- No marker, or a marker with another `type`: the kit is inactive. Do not route, do not suggest init, do not create files. A personal folder or a code repository without a marker stays inactive.
- Only init runs without a marker. Update, plan, trace, index, handoff, verify and route stop and report that the kit is not initialized.
- A marker with `schema_version: 1` is from kit 0.1.x. Offer the migration in `references/marker-schema.md` through update; until then, read `approvals` and `history` from the marker.
- Standalone skills (for example `write-user-story`) run without init. When a marker exists they read it for context, paths and approvals and follow their contract. They never require it.
- When the marker enables a knowledge index (section 10), kit skills may query it before reading files. Without it, or without a shell to run the query script, skills read the repository files directly.

## 3. Guardrails

- **Roles select skills. They never grant permission.** Whatever the role, these always wait for an explicit confirmation from the user in the current conversation: sending anything to a client or external party, writing to a tracker, any release or tag action, `git push`, merging, deploying to any environment, changing CI secrets or settings, overwriting an approved section, changing the phase, deleting anything.
- **Decision rights come from RACI.** The person holding `A` for an activity is the expected approver of the sections tied to it. The kit records who approved; it does not authenticate anyone. An approval by someone else is a verify warning, not a block.
- **Configuration belongs to its owners.** Only people listed in `config_owners` change configuration keys (`references/marker-schema.md`): enabled sub-kits, people and roles, paths, tools, environments, management and automation. The person who runs init is the first config owner. When anyone else asks for a configuration change, record a `config-proposal` event and name the owners; do not edit the marker. Where the repository host supports it, init offers a `CODEOWNERS` entry so that the host enforces this rule on `.project-kit.yml`.
- **The organization defines the kit.** Sub-kits, skills, roles and agents come from `references/registry.yml`. A project enables a subset. Anything outside the registry is added only through tailoring (`references/tailoring.md`): analyzed and approved first, then built as an `x-` extension beside the kit. Tailoring never changes marker keys, layout, ID prefixes, gates, contracts or guardrails.
- **Agents work inside a write scope.** A role agent writes only to the paths of its registry entry and returns everything else as a handoff (section 14).
- **Nobody executes a draft.** Stories, tasks, code, tests and releases start only from an approved source. Before starting, every skill and agent runs the ready check in `references/ready-rules.md` against the repository; the status in the tracker alone is not enough.
- **Work items live in the tracker.** The tracker shows the backlog, who works on what and what is done, and is the source for progress reports (`references/handoffs.md`). Documents, epics and stories have an item there too; their text stays in the repository. Test cases, bugs and engineering tasks are tickets in the team's tracker (Jira, Taiga, Trello, Plane, GitHub or GitLab Issues, Azure DevOps, ...), as set in the marker `work_items`. The repository keeps the documents that define and govern them (requirements with AC, test strategy, RTM, reports). Tickets carry the kit IDs they implement or test, so trace can link them. Creating or changing tickets waits for confirmation; a batch is shown as a list first and confirmed once.
- No hardcoded project data in this skill. Project name, IDs, tracker keys, people, folders and statuses live in the marker or kit documents.
- The marker never stores secrets: no tokens, passwords, API keys or URLs with credentials. Connectors and CI secret stores handle authentication.
- Paths in the marker are relative to the repository root. Never store machine-specific absolute paths.
- Commercial documents (contract, SOW, pricing) are confidential to their owner. Do not copy them into the repository unless the `A` for commercial terms asks. By default the context records a summary and where the original lives.
- Never invent facts. Label every generated statement with an evidence status and its source:

| Status | Meaning |
|---|---|
| Confirmed | Explicitly stated in a source or by the user |
| Inherited | Taken from an approved parent document |
| Proposed | Suggested by Claude, awaiting approval |
| Assumption | Temporary interpretation that needs confirmation |
| Open | Not decided. Tracked as an open question |

- **The repository is the source of truth; a knowledge index and the trace file are derived.** An index answer is a pointer: open the cited file and confirm the text before labeling anything `Confirmed`. Never cite the index itself as a source.
- Ask at most five questions at a time, highest scope impact first. Do not ask for anything already in the sources.
- Kit documents are written in English unless the marker sets `doc_language`. Chat follows the user's language.
- Tool connections are read-only during init, update and verify. A probe reads one item at most.

## 4. Repository layout

Default layout for kit content. Every path is configurable in the marker `paths`. In an existing repository, add only the missing kit folders. Never move, rename or restructure source code.

```text
<repo>/
├── .project-kit.yml          marker (configuration only)
├── .project-kit/
│   ├── log/                  state log: approvals, history, config proposals, phase changes (one file per event, committed)
│   ├── knowledge/            knowledge index tooling (only when enabled)
│   └── index/                local index and manifest (in .gitignore, never committed)
├── .claude/                  only when kit agents are installed (section 14)
│   ├── agents/               kit-lead and role agents
│   └── hooks/                write-scope and status hooks
├── docs/
│   ├── context/              project context, open questions, source index
│   │   └── sources/          non-confidential source copies (handover, meeting notes)
│   │       ├── reviews/      clause reviews by the PM and the PO (`project-context`)
│   │       ├── meetings/     meeting recaps and their actions (`project-context`)
│   │       └── confidential/ local copies of contract, SOW, pricing (always in .gitignore)
│   ├── governance/           RAID log, RACI, communication plan, change requests
│   │   └── change-requests/
│   ├── requirements/         analysis, PRDs, epics, user stories
│   │   ├── analysis/
│   │   ├── prd/
│   │   ├── epics/
│   │   └── stories/
│   ├── design/               diagrams, glossary
│   │   ├── ui-spec/
│   │   ├── prototype/
│   │   ├── design-system/    tokens, components, DESIGN.md
│   │   └── audits/           accessibility and design reviews
│   ├── delivery/             delivery plan, roadmap, traceability.md (generated)
│   │   └── tasks/            engineering tasks, only when `work_items.tasks: repo`
│   ├── qa/                   strategy, RTM, UAT, reports, ticket import files (test cases and bugs are tracker tickets)
│   ├── devops/               pipeline design, environments, branch strategy, runbooks
│   ├── release/              release notes, dashboard config
│   └── maintenance/          handover pack, support triage, closure (wave 7)
└── src/                      source code (existing layout is kept as is)
```

- Each sub-kit writes only inside its own folders (its `writes` in `references/skill-contracts.md`). Shared files (marker, RACI) change only through `project-kit update` or the owning skill.
- If code and documents must live in separate repositories (for example the client owns the code repository), the marker sits in the documents repository and `paths.source_code` points to the code repository by name, not by local path.

## 5. Sub-kits, roles and registry

`references/registry.yml` is the single list of sub-kits, skills, roles and agents for the organization, with each item's wave, status and version. Read it instead of keeping a copy here. In short:

| Sub-kit | Skills |
|---|---|
| `core` | `project-kit`, `project-context` |
| `ba` | `system-analysis`, `prd-writer`, `epic-writer`, `write-user-story`, `flow-diagram`, `glossary-builder` |
| `governance` | `raid-log`, `raci`, `cr-assessment` |
| `dev` | `dev-plan`, `dev-review` |
| `qa` | `qa-strategy`, `qa-test-design`, `qa-execute`, `qa-uat`, `qa-report` |
| `design` | `product-ui-spec`, `prototype` |
| `release` | `release-dashboard`, `release-note`, `tracker-migration` |
| `devops` | `cicd-pipeline` |
| `maintenance` | `knowledge-transfer`, `support-triage`, `project-closure` |

- Roles and their default sub-kits are in the registry (`pm`, `po`, `ba`, `qa`, `dev-lead`, `developer`, `devops`, `designer`, `release-manager`, `support`, `client-approver`).
- The marker `enabled_kits` lists the sub-kits enabled for the project, chosen from the registry. A person uses the default sub-kits of their roles plus any listed in their `extra_kits`.
- `kit_version` in the marker records the kit release the project was set up or last updated with. Verify compares it with the registry's `kit_version` and reports a newer kit as Info.

**Companion skills.** Skills outside the kit that a sub-kit uses when they are installed. They are optional: the kit never depends on a companion's name, and a missing companion is Info only. Match by capability, not by exact name. Examples:

| Sub-kit | Capability | Example companions |
|---|---|---|
| `design` | Design system, tokens, UI build | `design-master-full`, `design-skills:design-systems` |
| `design` | UI quality and de-slop review | `no-slop-ui`, `design-skills:design-critique` |
| `design` | Accessibility audit | `design-skills:accessibility-audit` |
| `design` | UX writing, research, journeys | `design-skills:ux-writing`, `design-skills:ux-research`, `design-skills:journey-mapping` |
| `design`, `ba` | Diagrams and sketches | `sketchy` |
| `release` | Dashboard UI | `dashboard-design` |
| `devops` | Platform deploy (per hosting) | Platform skills such as `cloudflare:*` when the project deploys there |
| `dev` | Incremental build, TDD, debugging, API and frontend design, git workflow, observability | Matching skills from `addyosmani/agent-skills`, if installed |
| `dev` | Code review, simplification, security, performance | Built-ins `code-review`, `simplify`, `security-review`, and matching `addyosmani/agent-skills` skills |
| `qa` | Test automation | Playwright Test Agents (planner, generator, healer) |

Init and update detect installed companions and record them in the marker `optional_skills`. A kit skill calls a companion only for its capability and keeps the kit's own guardrails, IDs and paths.

In a kit project, do not use companion spec, plan, interview or router skills that write their own requirement or task files (for example `SPEC.md` or a `tasks/` folder). Requirements stay in `paths.requirements` and engineering tasks come from `dev-plan`.

## 6. Lifecycle, gates and contracts

The kit runs the project as a sequence of phases: `discovery`, `delivery`, `uat`, `release`, `maintenance`. Each phase ends at a gate (G1 to G5 in `references/lifecycle-gates.md`) with criteria that verify can check from the repository and the state log.

- **Gates drive the next action.** Route evaluates the gate of the current phase; the first unmet criterion is the next action, with the skill that produces it.
- **Contracts drive handoffs.** Every kit skill follows the rules and its row in `references/skill-contracts.md`: what it consumes, its precondition, what it writes and to whom it hands off. Every skill ends with a handoff block, so the user or `kit-lead` can chain the next step without re-collecting context. When the next step belongs to another person, the next work item is created or found in the tracker, handed over and accepted by its owner (`references/handoffs.md`).
- **Knowledge is captured as the project goes.** Items K1 to K8 in `references/lifecycle-gates.md` are written by the owning skills during delivery, so that maintenance (wave 7, often another team) can start from a complete handover pack. G3 and G4 require them.
- **A phase changes only through its gate**: update checks the gate, the gate approver confirms in the conversation, and a `phase-change` event is written with the new `project.phase`.

## 7. Init

Init has two stages, so that a long contract does not hold up the setup and no work is lost:

| Stage | Steps | Result |
|---|---|---|
| 1. Set up | 0 to 6, in one session | Marker, folders, registered sources and drafts in the repository, with everything unconfirmed marked as pending |
| 2. Confirm | 7, over as many sessions as needed | PM and PO confirm, sections get approved, gate G1 comes closer |

Nothing is written before step 6. Step 8 can follow either stage.

Questions marked **SHOULD** are asked once and recommended. The user may skip them: a skipped one becomes an open question with an owner, and it never blocks init or a gate.

### Stage 1. Set up

**Step 0. Detect and confirm.**
- If a marker already exists, do not re-init. Offer update or verify.
- Check that the location is a Git repository. If it is not, say so and ask whether to continue without Git.
- State the target repository and ask the user to confirm that it is a software-development project to initialize there. Always ask, even when the request was explicit. Stop on anything other than a clear yes.
- Tell the user they will be the first config owner (section 3) and ask whether anyone else should be one. When the project has a PM and a PO, suggest both, so that they can work in parallel.

**Step 1. Basics.** Ask only what the user has not already given:
1. Project name and optional short code (used as an ID prefix).
2. Client or product owner organization, work type (`client` for an outsource product under a contract, `internal` for an in-house product), and team mode (`team_mode`): `solo` (one person runs the project) or `team`.
3. Current phase: `discovery`, `delivery`, `uat`, `release` or `maintenance`. A project that starts after discovery still gets the earlier gates checked at the first verify; missing items become open questions, not blockers.
4. Timeframe: start date, target go-live or end date, fixed dates from the contract, and roadmap granularity (`week`, `sprint` with its length, or `month`), and the project time zone. Unknown values become open questions; never guess a date.
5. Where the source documents are (files, folders, links, connectors), and whether the default layout fits.

SHOULD questions, asked together in one message after the basics:
- **Who can read this repository**: `internal`, `includes-client` or `public`. When it is not `internal`, recommend an internal repository for the kit documents (section 4, last point) and exports for the client. If the user keeps one repository, internal recaps, escalation notes, commercial risks and remarks about the client are not written into it; they stay in the conversation, and the report says so.
- **Is the team allowed to use AI on the client's material** under the contract, NDA or client policy, and are there kinds of data the agent must not read (for example personal or health data, source code)? Record the answer with its source in CTX-07. While it is unknown, say so once before reading the contract, a transcript or personal data, and let the user decide.
- **Working calendar**: working days, and public or company holidays on both sides within the schedule. Used to calculate dates given in working days. Without it, a calculated date says which days were counted.

Ask the document language only if the sources are not in English.

Timeframe answers fill CTX-04 and the marker `schedule` as the team's target. A date counts as agreed with the client only when the contract or a client approval states it. Dates found later in sources that differ from them are flagged as conflicts.

**Step 2. Load sources.** Read every source the user pointed to: BD handover, business case, contract or SOW, proposal, meeting notes, stakeholder lists, existing specs, tracker overview. If `project-context` is installed, use it for extraction. Record each source in the context source list (CTX-09). Flag conflicting sources instead of choosing one. Ask whether the PM and the PO will review the contract, SOW or brief in parallel; if so, register those sources now and leave their items to the merge, so that both read them independently.

**Step 3. Assign roles and sub-kits.** Propose people → roles from the sources, then confirm.
- `team`: one person can hold several roles. Record each person's `organization` (`internal`, `client`, `vendor`) and `git_email` (the e-mail used in Git commits).
- `solo`: the user holds every internal role. Ask only who the `client-approver` is, if any.
- Propose the scope approver by work type (`references/work-types.md`); `internal` work has no `client-approver`.
- **Optional references**: if a sponsor or a person responsible for commercial terms is known on either side, list them in CTX-03 as `Sponsor (reference)` or `Commercial contact (reference)`. They are people to consult or escalate to, not kit roles: no `people` entry, no sub-kit, no RACI column, and their absence is not a finding.
- Propose the project `enabled_kits` and `roles_in_use` from the people assigned, using only sub-kits and roles in the registry. Add a custom role only when the user asks, and record it as a proposal for the registry owner.

**Step 4. Connect tools and choose how work is managed.**
- Ask where the team manages work items and where code review happens (`references/automation.md`, step 1). Record `management`.
- Confirm where each kind of work item lives (`work_items` in `references/marker-schema.md`). Default: stories as repository documents mirrored to tickets, and tasks, test cases and bugs as tracker tickets. Ask the ticket type names the tracker uses, including those for documents and epics, the board's names for draft, ready, in progress, review and done, and how a ticket records the kit IDs it covers (label, custom field or a line in the description).
- For each tool category (tracker, docs, chat, design, repository, CI, test management, meetings), record the system and the connector that reaches it. Check whether the connector is available in this session and probe it read-only. If unavailable, record `last_checked: null` and tell the user what to connect. Unknown categories stay `system: tbd`; do not guess.

Then ask, in at most five questions, what the sources have not answered:
1. Design source (for example Figma file or library) and where the design system lives, if any.
2. CI system (for example GitHub Actions, GitLab CI) and whether a pipeline already exists.
3. Environments (for example dev, UAT, production), the deploy target of each, and who approves promotion.
4. Branch strategy (for example trunk-based, GitFlow) and release tagging convention.
5. Knowledge index: `none` (default) or `rag-anything`. If enabled, which folders to index, which model provider to use, and whether to index confidential commercial documents such as contract terms (opt-in, `references/knowledge-index.md`).

Record answers in `tools`, `environments` and `branching`. Never store secrets or credentials; store only names, non-secret URLs and where secrets are managed. Detect installed companion skills (section 5) and record them in `optional_skills`.

Propose automation options for the management system from `references/automation.md`, step 2. Keep `automation.option: none` unless a config owner picks one.

**Step 5. Generate drafts.** Using `references/templates.md`:
- Project context, including the stakeholder list (CTX-03)
- RAID log, including the first risk list by category
- RACI (`solo`: a single internal column plus `client-approver`)
- Communication plan with the escalation table (`solo` internal work: only the escalation rows that apply)
- Open questions

The stakeholder list, the risk list and the communication plan start at init, even when many rows are still `Open`: they show from day one who decides, what threatens the project and whom to go to.

If `project-context`, `raid-log` or `raci` is installed, delegate that document to it and keep the IDs and statuses defined here. Everything Claude inferred is `Proposed` or `Assumption`. `project-context` is stricter: it assumes nothing, keeps insights apart, and the PM (and the PO for business parts) confirms its clauses in step 7.

**Step 6. Write the setup.** Show a short summary (marker values, people and roles, documents with counts by status, tool gaps, SHOULD questions left open) and the folders and files that will be created. One yes writes the setup; it approves no content. Then:
- add the confidential sources folder to `.gitignore` first, before any source is copied
- create the missing layout folders, including `paths.state_log`
- write `.project-kit.yml` (`references/marker-schema.md`) with `config_owners` and `kit_version` from the registry
- write the kit documents at the marker paths, every item `Proposed` or `Open`, every confirmation pending
- write one `history` event for the init
- if a knowledge index is enabled, write its tooling and add the index path to `.gitignore`
- if the repository is on GitHub or GitLab and the user agrees, add a `CODEOWNERS` entry for `.project-kit.yml` naming the config owners, and say that branch protection must require code owner review for it to be enforced
- if an automation option was approved, install it (`references/automation.md`, step 3)

Re-read the files. Offer a commit with message `project-kit: init`. Never push without confirmation, but say that the PM and the PO can work in parallel only after the setup is pushed. Setup ends here. Report what was written and what stage 2 needs, from whom.

### Stage 2. Confirm

**Step 7. Confirm and approve.** Any time after stage 1, in as many sessions as needed, by the PM and the PO together or in parallel. Nothing is lost when a session stops: the documents show what is pending.
1. Context: run `project-context` (Confirm, or Parallel and Merge). Without that skill, go through the context section by section with the user.
2. RAID, RACI and communication plan: confirm the rows, starting with the risks rated high, activities without an `A`, and escalation rows without a person.
3. When nothing in a section is pending, present it for approval: counts by status, items needing a decision, RACI warnings, open questions, and the expected approver from RACI. Approval can be per section or per item; unapproved items stay `Proposed`.
4. Write one `approval` event per approved section. Offer a commit `project-kit: confirm – <sections>`.

Until CTX-01 to CTX-03 are approved, route names the pending confirmations as the next action, and other skills treat the context as unapproved input (`references/skill-contracts.md`, rule 2).

**Step 8. Optional extras.** Offer, one line each:
- SHOULD: a kickoff agenda, internal and with the client, drafted by `project-context` (Meeting mode) from the open questions, conflicts and missing people. The PM sends the invitation.
- Kit agents for Claude Code (section 14), if the team uses Claude Code.
- A read-only dashboard page (artifact) showing context, RAID, RACI, gate progress and open questions, for stakeholders without repository access. It is a snapshot: the repository stays the source of truth, roles are never changed from the page, and the page is regenerated on update when the user asks. The user shares it themselves.

## 8. Update

Use when documents arrive, people change, scope changes, tools or sub-kits change, or the phase moves.

1. Pull or ask the user to pull the latest repository state. Read the marker, the state log, all kit documents and the new input. Re-detect installed companion skills. Identify the user (section 13, step 2).
2. List each change and classify it:

| Change touches | Action |
|---|---|
| Nothing existing | Add as `Proposed`. In an approved section, a new item is a change to that section: use the approved rows below |
| An unapproved section or item | Edit it and report the edit |
| An approved section or item | Do not edit. Show current vs proposed text and ask the expected approver to re-approve |
| Approved scope, timeline or commercial terms | Do not edit. Flag as a change request candidate and suggest `cr-assessment` |
| A configuration key (people, roles, sub-kits, paths, tools, management, automation, team mode) | Config owner: update the marker, re-check RACI (section 12, check 4). Anyone else: write a `config-proposal` event and name the config owners |
| The phase | Check the gate of the current phase (`references/lifecycle-gates.md`). If it passes, ask the gate approver to confirm, then write a `phase-change` event and update `project.phase`. If not, list the unmet criteria |
| Handoff items from another skill (RAID, open questions) | Add as `Proposed` to the owning document, or pass to `raid-log` when installed |

3. Present the change list grouped by document. Wait for approval.
4. **Check before writing.** Re-read the marker and the target files. If they changed since step 1 (another member committed), stop, show the difference and rebuild the change list. Never overwrite someone else's change. State log events never conflict, because each is a new file.
5. Write approved changes. For re-approved sections, write an `approval` event with date, approver and checksum. Write a `history` event. Offer a commit `project-kit: update – <summary>`.
6. Report changed items, items left `Proposed`, open configuration proposals, new risks, new open questions and the next action.
7. If the plan readiness gate (section 9) is now met and no plan exists, offer `/project-kit plan`.
8. If requirement, task, test or bug documents changed, offer `/project-kit trace`. If a knowledge index is enabled and indexed files changed, offer `/project-kit index`.

Never silently drop existing items. Closing a risk or answering a question is a status change with a date and source, not a deletion.

## 9. Delivery plan

Defines how the approved scope is delivered: releases, milestones, iterations and gates. Run it when the project has enough information, not at init.

**Readiness gate.** All must hold; otherwise list what is missing and stop:
- At least one approved PRD (or an approved epic map for the first release).
- CTX-02 Scope approved.
- People for `pm`, `ba` and `qa` assigned (in `solo` mode the user holds them).
- Open questions that block scope or dates are answered, or recorded as assumptions.

**Steps.**
1. Read the approved PRDs and epics, CTX-02, CTX-04, CTX-05, RAID and RACI. If the tracker is connected, read sprints and velocity read-only.
2. Use the marker `schedule` as the frame; `references/work-types.md` says whether the plan is anchored to contract dates or is a roadmap by period. Show it and ask the user to confirm or adjust it. Then ask at most five more questions: delivery approach (sprints or Kanban), team capacity, release grouping preferences, environments (UAT, production), anything still open in the schedule.
3. Draft the plan with the delivery plan template in `references/templates.md`. Every date and estimate Claude derives is `Proposed` with its rationale. Never invent capacity or velocity.
4. Check the draft against constraints:
   - Every in-scope PRD requirement maps to a release, or is explicitly deferred.
   - Dates within the marker `schedule`, CTX-04 and contract dates in CTX-05. A date past them is a change request candidate (`cr-assessment`) and a RAID risk.
   - Dependencies (`DEP`) and assumptions (`ASM`) used by the plan are linked by ID.
   - Each release has quality gates matching gates G2 and G3 in `references/lifecycle-gates.md`.
   - The plan leaves time before go-live for the handover pack (K8) when maintenance passes to another team.
5. Present a summary: releases with target dates, critical path, gaps, new risks. The `A` for delivery plan approval approves per section.
6. Check before writing (section 8, step 4), write `paths.delivery_plan`, update CTX-04 with a short summary and a link, add new risks and dependencies to RAID as `Proposed`, write approval and history events. Offer a commit `project-kit: delivery plan`.

**Changes after approval.** Re-planning follows update rules: approved sections change only with re-approval. A change that moves a contract date or adds scope goes to `cr-assessment` first. Creating sprints, milestones or releases in the tracker always waits for confirmation. After the plan is approved, offer to create the missing backlog items for its epics and stories (`references/handoffs.md`).

## 10. Knowledge index

Optional retrieval layer over project documents (backend `rag-anything`, Python package `raganything`). Rules, tooling, the `/project-kit index` steps and how skills use the index are in `references/knowledge-index.md`. Read it before enabling, building or verifying an index. Key rules: confirm before content goes to a model provider, keep confidential sources out unless the `contract_docs` opt-in is complete, never commit the index, treat every hit as a pointer to a repository file.

## 11. Trace

`/project-kit trace` rebuilds `paths.trace` (default `docs/delivery/traceability.md`): the chain from requirement to release, built from the parent IDs that each kit document records (`references/skill-contracts.md`, ID prefixes).

1. Read requirements, epics, stories, tasks, test cases, results, bugs, UAT items, change requests and the delivery plan from their `paths`. Read the tickets in the tracker (`work_items`) read-only through its connector: tasks, test cases, test results and bugs, with the kit IDs each one records. If the tracker is not reachable, build the trace from the repository only and list the missing parts as a gap.
2. Build one table: `REQ | EP | US | AC | TASK | TC | Last result | BUG (open) | REL | CR`, where tracker items show their ticket key with a link. One row per AC; a requirement with no story gets its own row.
3. Below the table list the gaps: requirements with no story or explicit deferral, stories without approved AC, AC without a test case or justification, tasks without an AC, test cases pointing to a missing AC, tickets that record no kit ID, open Blocker or Critical bugs, items in a release that are not in DEL-02.
4. The file starts with a line saying it is generated, the date and the commit it was built from, and that it must not be edited by hand.
5. Show the gap summary, write the file after confirmation and write a `history` event. Offer a commit `project-kit: trace`.

The trace is derived. If it disagrees with a source document, the source wins and the trace is rebuilt. Verify computes the same gaps without writing.

## 12. Verify

Read-only. Report findings as `Blocker`, `Warning` or `Info`, each with location and suggested fix. Do not fix anything; offer update for the fixes.

1. **Marker**: parses as YAML, `type: software-development`, `schema_version` supported, required fields present, `config_owners` not empty and each a person in `people`, `enabled_kits` and `roles_in_use` all in the registry, `schedule` dates valid and in order or tracked as open questions, SHOULD items without a value and without an open question (Info), no secrets, no absolute paths. `kit_version` older than the registry is Info.
2. **Layout**: every path in `paths` resolves; kit documents exist. Kit content outside the configured folders is Info.
3. **Approvals**: rebuild the registry from `approval` events (latest per section wins). Every event points to an existing section or item. Inline status matches the registry. A stored checksum that no longer matches means the approved text was edited after approval (Blocker). An approver who is not the RACI `A` for that section is a Warning.
4. **RACI**: `team` mode: each activity has exactly one `A` (missing or two is a Blocker) and at least one `R`; every role used has a person; every person's roles are in `roles_in_use`. `solo` mode: only check that client sign-off activities name a `client-approver` when the project is client work. Both modes: a `client-approver` on `internal` work without an exception recorded in CTX-05, or no `client-approver` on `client` work, is a Warning (`references/work-types.md`).
5. **RAID and communication**: the communication plan exists when the marker has `paths.communication`; every escalation row has a person or a held role in `To` and a response time (Warning); every client-side decision maker in CTX-03 is in the audience of at least one `COM` row (Info). Every risk and issue with `State: Active` has an owner, rating and next review or due date. Flag overdue items. Decisions have a date and decider, and each `Confirmed` one has an `approval` event `raid#DEC-xx`. `raid-proposal` events that wait longer than 14 days (Info). A log without `State` columns is from an earlier kit version (Info): `raid-log` adds them.
6. **Open questions**: each has an owner and raised date. Flag questions older than 14 days and answered questions not yet reflected in the documents.
7. **Tools and automation**: connector available in this session; optional read-only probe. Flag `last_checked: null` and `system: tbd` for categories the current phase needs, and `management.system: tbd` from `delivery` on. From `delivery` on, a work item kind set to `tracker` in `work_items` needs a reachable tracker connector (Warning) and ticket type names (Info). Installed triggers match `automation` in the marker; the write-back channel is the approved one.
8. **Sub-kits, companions and agents**: for the current user, list skills of their sub-kits that are not installed, and optional skills recorded in the marker that are no longer installed (Info). For each agent in `.claude/agents/`: it is in the registry, its write-scope hook arguments match the marker `paths` of its registry `writes` (Warning), and `.claude/hooks/kit-write-scope.sh` exists (Blocker if missing).
9. **Configuration ownership**: commits since the last verify that changed a configuration key, by someone not in `config_owners` (Warning, from `git log` on `.project-kit.yml`); open `config-proposal` events older than 14 days (Info).
10. **Gates and phase**: evaluate the gate of the current phase and list unmet criteria (Info). A `project.phase` with no matching `phase-change` event, or a phase ahead of an unmet earlier gate without a waiver `DEC`, is a Warning.
11. **Knowledge capture** (from `delivery` on): items K1 to K7 in `references/lifecycle-gates.md` that are missing or empty (Warning; Blocker for G3 and G4).
12. **Traceability**: compute the trace gaps (section 11). Gaps are Info in `delivery`, Warning in `uat` and later. A trace file older than the documents it covers is Info.
13. **Environments and CI** (when `devops` is enabled): every environment has a `hosting` value and an `approver_role` that holds `A` for release go/no-go or deployment in RACI; CI system is not `tbd` in `delivery` or later phases; no secret values in the marker.
14. **Delivery plan** (when it exists): every release has a target date, owner and gates; every in-scope PRD requirement is mapped or deferred; linked `DEP`, `ASM`, `RSK` IDs exist; no milestone past contract dates or `schedule.go_live` without a CR.
15. **Confidentiality**: contract, SOW or pricing files committed to the repository without approval from the commercial `A` (Warning).
16. **Extensions** (when the marker lists any): checks in `references/tailoring.md` (approved decision, writes only in its folder, own ID prefix, no fixed item changed).
17. **Knowledge index** (when enabled): checks in `references/knowledge-index.md` (index path in `.gitignore`, no key values, confidential opt-in complete, staleness).
18. **Work items and handoffs** (tracker readable; otherwise say the check was not done): items `ready` or `in_progress` that fail the ready check, for example an unapproved or changed source (Blocker); epic or story files and items without an approved PRD and breakdown (Warning); documents in work, approved epics and stories without an item (Warning from `delivery` on, before that Info); items `done` whose document is not approved (Warning); handed-over items nobody accepted, with their age (Info; Warning when overdue); returned items without a reaction (Warning); documents changed after the handed-over commit while the item is open (Warning); `status_names` missing (Info). `git-only`: the same from the `handoff` events.

End with a one-line verdict: `Ready`, `Ready with warnings` or `Not ready`, followed by the next action.

## 13. Route

1. Confirm the kit is active (section 2). Read the marker and the state log.
2. Identify the user: match the Git user e-mail or the name they give to `people[].git_email`. If no match, ask once. In `solo` mode, skip this. Note whether the user is a config owner.
3. Read the tracker and show the items that wait for the user or came back to them (`references/handoffs.md`, Follow up). Then show a short status: project, phase, gate progress (criteria met of total), the user's roles and sub-kits, counts of `Proposed` items and open questions, work items per stage from the tracker, open configuration proposals, tool gaps.
4. **Next action.** Compute it from the gate of the current phase (`references/lifecycle-gates.md`, "Next action"). Name the skill, the document or ID it produces, and who holds `R` for it.
5. **Map an explicit request** to a skill when the user asks for something specific:

| Request | Skill |
|---|---|
| PM and PO analyze the project inputs in parallel, merge of two reviews | `project-context` |
| Coming or finished meeting, transcript, recap, meeting actions | `project-context` (Meeting mode) |
| Team discussion on timeline or milestones to propose to the client, client approval of a proposal | `project-context` (Discussion mode), then `project-kit plan` or `update` |
| New handover, contract, SOW, meeting notes, stakeholder info | `project-context`, then `project-kit update` if people, scope or tools changed |
| As-is analysis, gap analysis, permission, data or integration checklist | `system-analysis` |
| PRD | `prd-writer` |
| Epic (skip for small features: PRD → US) | `epic-writer` |
| User story, AC, US/AC review | `write-user-story` |
| Risk, issue, assumption, dependency, decision, waiver, ADR, RAID table, risk review, action follow-up, answers to proposals, risks in a contract, bug accepted for a release | `raid-log` |
| Responsibilities, who approves what | `raci` |
| Communication plan, who informs whom, escalation path | `raci`, or `project-kit update` while it is not installed |
| Change request, scope change, bug caused by a missing requirement | `cr-assessment` |
| Test strategy | `qa-strategy` |
| Test cases, RTM | `qa-test-design` |
| Bugs, retest, regression | `qa-execute` |
| UAT sheet, client sign-off | `qa-uat` |
| Coverage, known issues, go/no-go | `qa-report` |
| Flow or swimlane diagram | `flow-diagram`, or `sketchy` for a quick sketch |
| UI spec | `product-ui-spec` |
| Prototype | `prototype` |
| Glossary | `glossary-builder` |
| Delivery plan, roadmap, release planning | `project-kit plan` |
| Traceability, coverage from requirement to release | `project-kit trace` |
| Move to the next phase | `project-kit update` (gate check) |
| Search across project documents | Knowledge index query (`references/knowledge-index.md`, step 3), then open the cited files |
| Rebuild the knowledge index | `project-kit index` |
| UI quality, accessibility, design system | `product-ui-spec` or a design companion (section 5) |
| CI/CD pipeline, environments, branch strategy, deploy flow | `cicd-pipeline` |
| Automation, triggers, weekly status, verify on pull request | `project-kit update` with `references/automation.md` |
| Engineering task breakdown from approved US/AC | `dev-plan` |
| Code review against AC and Definition of Done | `dev-review` |
| Release status dashboard | `release-dashboard` |
| Release note | `release-note` |
| Moving data between trackers | `tracker-migration` |
| Hand work to another person, accept or return a handoff | `project-kit handoff` |
| A skill, role or document type the registry does not have | Tailoring analysis (`references/tailoring.md`) |
| Handover to a support or maintenance team, knowledge transfer | `knowledge-transfer` |
| Support ticket, incident, hotfix triage after go-live | `support-triage` |
| Close the project | `project-closure` |

6. Suggest skills from the user's sub-kits first. A skill outside them is still allowed; roles never block a request.
7. If the skill's precondition (its contract) or the ready check (`references/ready-rules.md`) is not met, say which input is missing and which skill produces it.
8. If the skill is not installed, name its sub-kit and ask whether to proceed without it. Do not pretend to run it.
9. If kit agents are installed and the user wants the work done, hand it to `kit-lead` or the role agent (section 14). Otherwise run the skill in the current conversation.
10. Pass the marker path to the next skill so it can read context, paths and approvals.

## 14. Agents

For teams on Claude Code, the kit ships sub-agents that wrap the skills. The skills stay the source of behavior; an agent adds a role, a preloaded set of skills and a write scope. Agents are listed in `references/registry.yml` with their status and `writes`.

| Agent | Role | Writes |
|---|---|---|
| `kit-lead` | Coordinator: status, next action, delegation, handoff checks | Nothing (read-only) |
| `kit-ba` | Business analysis through the `ba` skills | `paths.requirements`, `paths.design`, state log |
| Planned: `kit-governance`, `kit-dev`, `kit-qa`, `kit-design`, `kit-release`, `kit-devops`, `kit-support` | One per sub-kit, added with their wave | Per registry |

- **Installed per project and committed.** `install.sh --agents` copies the agent files to `.claude/agents/` and the hooks to `.claude/hooks/`. Committing them gives every member the same agents and scopes through Git.
- **Write scope.** Each writing agent has a `PreToolUse` hook (`kit-write-scope.sh`) that blocks `Edit` and `Write` outside its folders. The hook arguments are the default `paths`; when the marker uses other paths, a config owner updates the arguments. Members must accept Claude Code's workspace trust prompt for the hooks to run. The hook is a guardrail against mistakes, not a security boundary.
- **Only people approve.** No agent writes `approval`, `phase-change` or `handoff` events, edits the marker, commits, pushes or contacts anyone. `kit-lead` returns those steps to the main conversation.
- **Delegation.** `kit-lead` delegates one task at a time with a brief (skill, inputs, precondition, write scope, handoff block) and checks the returned handoff before reporting.

## 15. Automation

The kit is user-invoked by default. Triggers that run kit checks automatically (a status line at session start, verify on every pull request, a weekly status, a reaction to Jira or GitHub issue events) depend on where the team manages work. Init asks for the management system and proposes options from `references/automation.md`; a config owner chooses. Automated runs are read-only, use at most one internal write-back channel, and never push, approve, change the phase, write to a tracker or contact a client.

## 16. Before delivery

Check: marker valid against `references/marker-schema.md`, layout folders match `paths`, every item has status and source, IDs unique and stable, approved text untouched, configuration changed only by a config owner, events written for approvals and history, RACI warnings listed, no secrets, absolute paths or unapproved confidential files, nothing pushed, sent or written to external tools. End with the handoff block (`references/skill-contracts.md`) and list open questions at the end of the reply.
