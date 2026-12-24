# Changelog

All notable changes to the kit. The kit version is in [VERSION](VERSION); each skill's own version is in `metadata.version` in its `SKILL.md` frontmatter. See "Versioning" in the [README](README.md#versioning).

## [Unreleased]

Wave 1 skills and the first wave 2 skill, collected here until the next kit release.

### `raid-log` 0.1.0 (new, governance)

- **One RAID table for the team**, shown on request with the action status read from the tracker at that moment; what needs the PM comes first.
- **Items from discussions and agent chats**: the agent offers to propose what it hears. Items from other roles wait as `raid-proposal` events until the PM accepts, changes or rejects them with a reason, visible to everyone.
- **Questions the statement first**: is it a risk, an issue, a known event or a question, and what is the cause in this project? Says so and rewrites it; the person or the PM has the last word.
- **`RAID: <text>`**: nobody has to know the type; the agent sorts it, says why, and checks a named type (`Risk: ...`) the same way. At the end of a discussion the keyword collects that thread only.
- **Asks for what is missing**: up to five questions per item (impact, likelihood, response, owner, trigger, ...), each with a suggested answer and its reason.
- **Actions and follow-up**: one to three suggested actions per item; the chosen ones become tickets in the tracker. The review reads them and suggests the next step. A finished ticket does not close a risk.
- **Contract scan**: where contracts, SOWs and annexes usually hold risks, dependencies and assumptions, by kind of contract; only for the PM or people allowed to see it, no amounts in the log.
- Weekly review proposed as the default, plus reviews on events and before gates. Notices to the people concerned are drafted and sent after the PM's yes.
- Keeps risks, assumptions, issues, dependencies and decisions in `paths.raid`: log new items and handoffs, record decisions, review, and a read-only check. Drafts the first list for `/project-kit init`.
- Sorts what belongs in the log and what goes to the tracker, the open questions or a change request, and links items that turn into something else (a risk that happens becomes an issue).
- An assumption needs a source or a person who may decide behind it, and never closes an `Open` item of the context, analysis or PRD.
- Decisions count only when the person with the right took them, with an `approval` event `raid#DEC-xx` and a checksum. Technical decisions get a details block (ADR). Waivers name the rule, the risk and how long they hold.
- Bugs accepted for a release: one decision per release and one issue per bug with its ticket key, handed over as known issues. The QA side follows in wave 4.

### `project-kit` 0.14.1

- Brings together 0.12.1 (RAID proposals) and 0.13.0 to 0.14.0 (work types, work items, handoffs and ready rules), which were developed in parallel.

### `project-kit` 0.12.1

- RAID template: new last column `State` (where the item stands) beside `Status` (whether it is agreed), `If wrong` for assumptions, `Action` for issues, `Status` for decisions. Logs from earlier versions stay valid; `raid-log` adds the columns after confirmation.
- New state log event type `raid-proposal`. Route, weekly status and the session-start hook show proposals that wait for the PM; the communication plan starts with a RAID review row.
- Verify reads `State` and checks the approval event of confirmed decisions. Route sends waivers, ADRs, risk reviews and accepted bugs to `raid-log`.

### `prd-writer` 0.1.0 (new, ba)

- Writes one PRD per business capability under `docs/requirements/prd/`: goals with measures, scope with platforms, actors, typed requirements `REQ-xx` with priority and source, states, main flow, coverage. Also lists the PRDs a scope needs, reviews a PRD and prepares a client copy.
- Nothing is assumed. The PO controls the content, the PM checks it against scope, contract and dates, the technical owner confirms technical items. Coverage is checked from scope, analysis gaps and constraints to requirements and back.
- Proposes the breakdown into epics, or directly into stories for a small capability, with a reason for each child. The breakdown is approved separately from the PRD.
- Every PRD is checked against all project constraints (CTX-07) before approval: covered, not affected with a reason, conflict or open.
- Follows `project.work_type` for who approves scope and how it changes.
- Works with or without a kit project. Obsidian properties and links are an option for a PO who works in a local vault.
- Fictional example in `examples/clinic-booking/`: context, analysis, meeting transcript and the resulting PRD.

### `system-analysis` 0.1.1 (new, ba)

- Analyzes the as-is, gaps, permissions, data (with migration and reports) and integrations behind the approved scope, one file per area under `docs/requirements/analysis/`, items `SA-xx`.
- Every item names its evidence and the kind: documented, told or observed. Conflicts between documents, people and systems stay `Open`; nothing is assumed and insights are kept apart.
- Checks both ways: every in-scope item has a gap row, and every current function is kept, changed, retired or an open question.
- The PM confirms every item, the PO the business parts and the technical owner the technical parts. Options are listed; people decide.
- Read-only in client systems; no personal data, secrets or internal addresses in the documents.

### `project-context` 0.1.2 (new, core)

- 0.1.1: CTX-05 content for in-house products (business case, objectives, success metrics).
- Loads BD handover, business case, contract or SOW, proposal, meeting notes and stakeholder lists into CTX-01 to CTX-09, each item with an ID (`CTX-xx.y`), an evidence status and a source location.
- Compares the sources: conflicts and promises that are not in the contract become `Open` items with a drafted question, never a silent choice.
- Every source, from contract to presales notes, is reviewed clause by clause. The PM confirms every clause, the PO also the business parts; new column `Confirmed by`. Documents without headings are split into passages first.
- Nothing is assumed: gaps and unclear terms are `Open`. What the PM or PO cannot decide is escalated or prepared as a question to the client.
- Research and inference are allowed only as labeled insights (`INS-xx`) with their basis, in a separate table.
- Team discussions (transcript, minutes, chat thread) become a proposal only on explicit agreement confirmed by the PM; milestones enter CTX-04 only after the client approved them.
- Meetings on any platform: the agent proposes to take part and asks for the link and the host's permission first. It joins directly when a connected tool allows it, otherwise it works from transcript or recording.
- After a meeting the agent starts the internal review of the recap. Only a final recap leads to proposed actions (update the project memory, documents to send out for approval, tasks), each with its own approval and followed until done. Decisions, dates and commitments are always verified against the original; minutes alone are not enough.
- The PM and the PO have the same rights and can analyze the same sources in parallel, each in an own review file; the merge keeps differences open instead of picking one.
- Modes: init draft (called by `/project-kit init`), load, meeting, discussion, parallel and merge, add a new source, confirm pending items, and a read-only review before scope approval.
- Keeps commercial figures, private contact details, secrets and machine paths out of the repository. Approved sections change only by re-approval; changes to approved scope, dates or terms go to `cr-assessment`.
- Defines the approval checksum of a context section.

### `project-kit` 0.14.0

- **Work items and handoffs** (`references/handoffs.md`, command `/project-kit handoff`): every document, epic and story has an item in the tracker, created when missing. A handoff closes the finished item, creates or finds the next one, assigns it, and its owner accepts or returns it there. Before, a handoff was only text at the end of a reply.
- **Ready rules** (`references/ready-rules.md`): who ends the draft of each source, where it is recorded and how the ticket shows it; for each step, when it may be handed over and what is created then. No epic or story before the PRD and its breakdown are approved; no task, code or test before the story and its AC are approved. Every skill and agent checks the approval in the repository before starting and stops when it is missing or the text has changed. The earlier exception ("continue with `Assumption`") no longer applies to `write-user-story` in a kit project.
- The tracker's own log is the record of handoffs, and the tracker is the only source for progress. The repository keeps content and approvals. Only `git-only` projects record `handoff` events in the state log.
- Route shows items waiting for the user first and progress per stage; verify adds check 18; approved breakdowns and plans can be turned into backlog items. The session-start hook counts unanswered handoffs in `git-only` projects.
- New optional marker keys `work_items.status_names` (draft, ready, in progress, review, done) and ticket types `document` and `epic`. Creating or changing tickets still waits for one confirmation of the list. Taiga added to the management systems and automation options.
- `project-context`, `system-analysis`, `prd-writer` and `write-user-story` (1.1.1) offer to send the handoff when the next step belongs to someone else.

### `project-kit` 0.13.0

- **Work types** (`references/work-types.md`): what differs between `client` (outsource product) and `internal` (in-house product, R&D) for scope approver, CTX-05, discovery, scope change, delivery plan, acceptance, confidentiality and roles. Marker key and values are unchanged. Init, plan, verify and the context template use it.

### `project-kit` 0.12.0

- **Init in two stages**: stage 1 sets up the marker, folders, registered sources and drafts in one session; stage 2 lets the PM and the PO confirm and approve over as many sessions as needed, also in parallel. Before, nothing was written until everything was reviewed.
- **SHOULD questions** at init, never blocking: who can read the repository, permission to use AI on client material, working calendar. New optional marker keys `project.repository_readers`, `schedule.working_days`, `schedule.holidays`, `tools.meetings`. A kickoff agenda is offered after init.
- Sponsor and commercial contact are optional references in CTX-03, not kit roles.
- **Governance from day one**: init also drafts the communication plan with the escalation table (`docs/governance/communication.md`, IDs `COM-xx` and `ESC-xx`, new optional marker path `communication`), a first risk list by category, and a fuller stakeholder list. Unknown people and response times are open questions, never filled in. Verify checks them. The risk table gains category, response and trigger. After init, `raci` keeps the communication plan.
- Init always adds the confidential sources folder to `.gitignore`, asks for the time zone, and records the schedule as the team's target until the contract or the client confirms it.
- A new item in an approved section is treated as a change to that section, so that it does not break the approval checksum.
- New automation option `meeting-follow-up` (read-only reminder of meetings to review and overdue actions).
- Init suggests both the PM and the PO as config owners.
- Route: parallel analysis and team discussion on milestones goes to `project-context`.
- Init runs the clause confirmation of `project-context` with the PM and PO when that skill is installed.
- Context template and `project-context` contract updated for the new skill.

### Trying the kit

- README: a "Try it" section from clone to the first user stories, the real clone URL, which sub-kits are still empty, Windows notes and the current upload steps for the Claude apps.
- `HUONG-DAN-DUNG-THU.md`: step-by-step trial guide in Vietnamese for people who do not use a terminal every day.
- `examples/try-it/brief.md`: fictional brief to run init on, with gaps and one contradiction on purpose.
- `.gitattributes` keeps shell scripts on LF. With the default settings of Git for Windows they were checked out with CRLF, and `install.sh` stopped at its first command.
- `kit-write-scope.sh` works on macOS. The macOS `sed` could not read its pattern, so `kit-ba` was allowed to write anywhere there. Projects that already use the agents rerun `install.sh --agents core ba`.

## [0.2.2] - 2026-12-22

### `project-kit` 0.11.0

- **Work items in the tracker**: test cases, bugs and engineering tasks are tickets in the team's tracker (Jira, Trello, Plane, GitHub or GitLab Issues, Azure DevOps). New marker key `work_items` sets where each kind lives, the ticket type names and where a ticket records kit IDs. The repository keeps requirements with AC, test strategy, RTM, UAT sheet and reports.
- Skills create or update tickets only after the user confirms the list; without a reachable connector they write an import file. The ticket key is the item's ID.
- Trace reads tickets read-only and lists tickets that record no kit ID. Verify warns when tracker work items have no reachable connector from delivery on.
- Plane added to the management systems; automation option `trello-poll` renamed `tracker-poll` (Trello, Plane and other trackers without event hooks).
- Open item "where teams keep test cases and bugs" closed.

## [0.2.1] - 2026-12-21

### `project-kit` 0.10.0

- **Tailoring** (`references/tailoring.md`): a need outside the registry is first analyzed (need, coverage, lightest option, impact, owner) and approved as a `DEC`, then met by configuration, a companion, an `x-` extension sub-kit beside the kit, or a kit change. Extensions write only under `docs/extensions/<x-name>/`, use their own `X` ID prefix, read kit documents read-only and never change marker keys, layout, ID prefixes, gates, contracts or guardrails. New marker key `extensions` (config owners only). Verify adds an extensions check (17 checks). Route sends such requests to the tailoring analysis.

## [0.2.0] - 2026-12-21

Orchestration layer for running the kit as agents across the project lifecycle. Breaking for projects on kit 0.1.x (marker schema 2); no project uses the kit yet.

### Skills

| Skill | Version | Change |
|---|---|---|
| core / `project-kit` | 0.9.0 | Orchestration layer (below). Reference material moved to `references/` |
| ba / `write-user-story` | 1.1.0 | In a kit project: reads the marker, checks parent approval, uses `US-xx` IDs with parent links, writes only story files, ends with a handoff block |

### `project-kit` 0.9.0

- **Skill contracts** (`references/skill-contracts.md`): rules for every kit skill, ID prefixes, and for each of the 27 skills what it consumes, its precondition, what it writes and whom it hands off to. Every skill ends with a handoff block.
- **Lifecycle gates** (`references/lifecycle-gates.md`): gates G1 to G5 between phases with checkable criteria and approvers. A phase changes only through its gate.
- **Next action**: route computes the next step from the first unmet criterion of the current gate.
- **Traceability**: new `/project-kit trace` builds `docs/delivery/traceability.md` (requirement → epic → story → AC → task → test → bug → release) and lists gaps. Verify reports the same gaps.
- **State log**: approvals, history, configuration proposals and phase changes move out of the marker into `.project-kit/log/`, one file per event, so parallel work does not conflict in Git. Marker `schema_version` 2 (migration described for schema 1).
- **Config owners**: new marker key `config_owners`. Only they change configuration; others create a `config-proposal` event. Init offers a `CODEOWNERS` entry.
- **Organization registry** (`references/registry.yml`): the single list of sub-kits, skills, roles and agents. Projects enable a subset; marker key `kit_version`.
- **Agents**: `kit-lead` (read-only coordinator) and `kit-ba` (business analysis, writes only in requirements and design) for Claude Code, with a `PreToolUse` write-scope hook.
- **Automation** (`references/automation.md`): init asks where work is managed (Jira, GitHub, GitLab, Azure DevOps, Trello, Git only) and proposes triggers: session-start status, verify on pull or merge request, weekly status, Jira or GitHub issue events, Trello polling. Read-only by default. Marker keys `management` and `automation`.
- **Knowledge capture for handover**: items K1 to K8 that earlier phases must leave for maintenance; verify checks them from delivery on; gates G3 and G4 require them.
- Verify grows from 12 to 16 checks (configuration ownership, gates and phase, knowledge capture, traceability, agents).

### Roadmap

- New wave 7, Maintenance and handover: `knowledge-transfer`, `support-triage`, `project-closure`, sub-kit `maintenance`, role `support`, agent `kit-support`.
- Each wave adds its role agent.

### Repository

- `install.sh --agents` installs the agents of the named sub-kits and the kit hooks into the current project's `.claude/`.
- `kits/core/agents/`, `kits/ba/agents/`, `kits/core/hooks/` (`kit-write-scope.sh`, `kit-status.sh`), `kits/maintenance/README.md`.
- README: how the orchestration works, agents install, wave 7, catalog totals (27 skills, 9 agents), contributing steps include the registry and contracts.

## [0.1.1] - 2026-12-21

Install tooling, design and dev companion docs and roadmap order. Skill versions are unchanged: `project-kit` 0.8.0, `write-user-story` 1.0.0.

### Repository

- `install.sh --link` symlinks skills to the clone, so `git pull` updates installed skills without reinstalling. README has a "Stay up to date with `git pull`" section.
- `install.sh` no longer exits with status 1 after a successful sub-kit install.
- `kits/design/README.md` lists the external design companions (Design Master, `no-slop-ui`, `unslop`) with upstream links, licenses, install steps and when to use which. Nothing is vendored. REFERENCES.md has a "Design companions" section.
- `kits/dev/README.md` lists Agent Skills (`addyosmani/agent-skills`, lifecycle at skills.addy.ie) as the dev companion: install steps, and for each of its 26 skills, commands and personas whether a kit project uses it, keeps it as reference, or leaves it out. Nothing is vendored. REFERENCES.md has a "Dev companions" section.
- README catalog reviewed: rows in roadmap order with a Wave column, `write-user-story` 2.0.0 shown as planned, Agent Skills references noted for `raid-log`, `dev-plan` and `dev-review`, ready/planned totals, and a new "Companions" table (Design Master, `no-slop-ui`, `unslop`, Agent Skills, Claude review built-ins, Playwright Test Agents). The governance, qa, release and devops sub-kit READMEs now list their planned skills and waves.

### Roadmap

- Dev is now wave 3 (was an unnumbered wave after QA). QA moves to wave 4, Design and support to wave 5, Release and DevOps to wave 6.

## [0.1.0] - 2026-12-21

First versioned release of the kit. Wave 1 is in progress.

### Skills

| Skill | Version | Status |
|---|---|---|
| core / `project-kit` | 0.8.0 | Ready, not yet tested on a real project |
| ba / `write-user-story` | 1.0.0 | Ready, in use |

### `project-kit` history before 0.1.0

The skill went through eight review drafts before the kit was versioned. Version 0.8.0 is the eighth draft.

- **0.8.0**: `dev` sub-kit and `developer` role; `dev-plan` and `dev-review` routing; `addyosmani/agent-skills` as dev companions; `paths.dev_tasks` (`docs/delivery/tasks/`); Definition of Done taken from the delivery plan.
- **0.7.0**: Marker keys renamed for readability (`schedule`, `work_type`, `team_mode`, `enabled_kits`, `search_index`, `optional_skills`, `approvals.section/approved_by/approved_on`, ...). No migration: no project used the old keys.
- **0.6.0**: Knowledge index includes `docs/governance/` and `docs/delivery/` by default; contract terms indexable only through the `contract_docs` opt-in.
- **0.5.0**: `preflight.py` dependency check for the knowledge index.
- **0.4.0**: Optional RAG knowledge index (`/project-kit index`, backend `raganything`).
- **0.3.0**: `devops` sub-kit and role, companion skills matched by capability, init questions for design source, CI system, environments and branch strategy.
- **0.2.0**: Shared Git repository layout, sub-kits by role, `/project-kit plan` delivery roadmap, timeframe asked at init.

### `write-user-story` history

- **1.0.0**: Merge of four legacy user story and AC skills into one skill with modes for full story, AC only, UAT items and review. See [REFERENCES.md](REFERENCES.md).

### Repository

- README with project status, roadmap, versioning rules and a catalog showing each skill's version and source.
- `REFERENCES.md` listing the legacy and external sources of every skill.
