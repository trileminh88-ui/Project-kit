---
name: "project-kit"
description: "Set up, update, verify and route the software-development project kit in a shared Git repository. Use for /project-kit init, update, plan (delivery roadmap), index (optional RAG knowledge index), verify or status, or to pick the next kit skill where a .project-kit.yml marker exists."
metadata:
  version: "0.8.0"
---

# Project Kit

Entry point of the kit. It owns the project marker, the repository layout, the initial project documents and routing to the other kit skills. It does not write PRDs, stories or test cases itself.

The team shares one Git repository. Each member installs the core kit plus the sub-kits for their roles, and works in the same repository.

## 1. Pick the command

| Request | Command | Writes |
|---|---|---|
| `/project-kit init`, "set up the kit for this project" | Init (section 6) | Marker, folders and kit documents, after approval |
| `/project-kit update`, new documents, people, scope, tools, kits or phase changed | Update (section 7) | Unapproved parts directly, approved parts only after re-approval |
| `/project-kit plan`, "define the delivery plan / roadmap" | Plan (section 8) | Delivery plan, after approval |
| `/project-kit index`, "rebuild the knowledge index" | Index (section 9) | Local index only, after confirmation |
| `/project-kit verify`, "check the kit setup" | Verify (section 10) | Nothing. Report only |
| `/project-kit`, `/project-kit status`, "what should I run next" | Route (section 11) | Nothing |

If the command is unclear, ask one short question.

## 2. Activation

The kit is active only when a marker file `.project-kit.yml` with `type: software-development` exists.

- Look for the marker in the working folder, then its parents up to the repository root. In a Claude Project, look in the project files.
- Nearest marker wins. Report nested markers instead of merging them.
- No marker, or a marker with another `type`: the kit is inactive. Do not route, do not suggest init, do not create files. A personal folder or a code repository without a marker stays inactive.
- Only init runs without a marker. Update, plan, index, verify and route stop and report that the kit is not initialized.
- Standalone skills (for example `write-user-story`) run without init. When a marker exists they may read it for context, paths and approvals. They never require it.
- When the marker enables a knowledge index (section 9), kit skills may query it before reading files. The index is optional; without it, or without a shell to run the query script, skills read the repository files directly.

## 3. Guardrails

- **Roles select skills. They never grant permission.** Whatever the role, these always wait for an explicit confirmation from the user in the current conversation: sending anything to a client or external party, writing to a tracker, any release or tag action, `git push`, merging, deploying to any environment, changing CI secrets or settings, overwriting an approved section, deleting anything.
- **Decision rights come from RACI.** The person holding `A` for an activity is the expected approver of the sections tied to it (section 12). The kit records who approved; it does not authenticate anyone. An approval by someone else is a verify warning, not a block.
- No hardcoded project data in this skill. Project name, IDs, tracker keys, people, folders and statuses live in the marker or kit documents.
- The marker never stores secrets: no tokens, passwords, API keys or URLs with credentials. Connectors handle authentication.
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

- **The repository is the source of truth; a knowledge index is only a lookup layer.** An answer from the index is a pointer: open the cited repository file and confirm the text before labeling anything `Confirmed`. Never cite the index itself as a source.
- Ask at most five questions at a time, highest scope impact first. Do not ask for anything already in the sources.
- Kit documents are written in English unless the marker sets `doc_language`. Chat follows the user's language.
- Tool connections are read-only during init, update and verify. A probe reads one item at most.

## 4. Repository layout

Default layout for kit content. Every path is configurable in the marker `paths`. In an existing repository, add only the missing kit folders. Never move, rename or restructure source code.

```text
<repo>/
├── .project-kit.yml          marker
├── .project-kit/             kit tooling (only when a knowledge index is enabled)
│   ├── knowledge/            README, ingest and query scripts, .env.example
│   └── index/                local index and manifest (in .gitignore, never committed)
├── docs/
│   ├── context/              project context, open questions, source index
│   │   └── sources/          non-confidential source copies (handover, meeting notes)
│   │       └── confidential/ local copies of contract, SOW, pricing (in .gitignore; only when confidential indexing is enabled)
│   ├── governance/           RAID log, RACI, change requests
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
│   ├── delivery/             delivery plan and roadmap
│   │   └── tasks/            engineering tasks from dev-plan, when not kept in the tracker
│   ├── qa/                   strategy, test cases, RTM, UAT, reports
│   ├── devops/               pipeline design, environments, branch strategy, runbooks
│   └── release/              release notes, dashboard config
└── src/                      source code (existing layout is kept as is)
```

- Each sub-kit writes only inside its own folders. Shared files (marker, RACI) change only through `project-kit update` or the owning skill.
- If code and documents must live in separate repositories (for example the client owns the code repository), the marker sits in the documents repository and `paths.source_code` points to the code repository by name, not by local path.

## 5. Sub-kits

Skills are grouped into sub-kits by domain. A member installs `core` plus the sub-kits for their roles. Sub-kits can be added later without re-init.

| Sub-kit | Skills |
|---|---|
| `core` | `project-kit`, `project-context` |
| `ba` | `system-analysis`, `prd-writer`, `epic-writer`, `write-user-story`, `flow-diagram`, `glossary-builder` |
| `governance` | `raid-log`, `raci`, `cr-assessment` |
| `qa` | `qa-strategy`, `qa-test-design`, `qa-execute`, `qa-uat`, `qa-report` |
| `design` | `product-ui-spec`, `prototype` |
| `release` | `release-dashboard`, `release-note`, `tracker-migration` |
| `devops` | `cicd-pipeline` |
| `dev` | `dev-plan` (approved US/AC → engineering tasks in vertical slices, each tagged with AC IDs, written to `paths.dev_tasks`), `dev-review` (correctness, readability, architecture, security, performance, plus AC coverage and the Definition of Done in DEL-01; findings use QA bug severity; a missing requirement goes to `cr-assessment`; hands off to QA) |

| Role ID | Role | Default sub-kits |
|---|---|---|
| `pm` | Project manager | core, governance, release |
| `po` | Product owner | core, ba |
| `ba` | Business analyst | core, ba, design |
| `qa` | QA / tester | core, qa |
| `dev-lead` | Development lead | core, ba, dev, devops |
| `developer` | Developer | core, dev |
| `devops` | DevOps / platform engineer | core, devops |
| `designer` | UI/UX designer | core, design |
| `release-manager` | Release manager | core, release |
| `client-approver` | Client-side approver | None. Receives UAT and sign-off requests through the team |

- The marker `enabled_kits` lists sub-kits enabled for the project. A person uses the default sub-kits of their roles plus any listed in their `extra_kits`.
- Sub-kits are skills, so they work in any Claude client. Claude Code sub-agents per role may wrap them later; the skills stay the source of behavior.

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

Init and update detect installed companions and record them in the marker `optional_skills`. A kit skill calls a companion only for its capability and keeps the kit's own guardrails, IDs and paths.

In a kit project, do not use companion spec, plan, interview or router skills that write their own requirement or task files (for example `SPEC.md` or a `tasks/` folder). Requirements stay in `paths.requirements` and engineering tasks come from `dev-plan`.

## 6. Init

Run the steps in order. Nothing is written before step 7.

**Step 0. Detect and confirm.**
- If a marker already exists, do not re-init. Offer update or verify.
- Check that the location is a Git repository. If it is not, say so and ask whether to continue without Git.
- State the target repository and ask the user to confirm that it is a software-development project to initialize there. Always ask, even when the request was explicit. Stop on anything other than a clear yes.

**Step 1. Basics.** Ask only what the user has not already given:
1. Project name and optional short code (used as an ID prefix).
2. Client or product owner organization, client work or internal, and team mode (`team_mode`): `solo` (one person runs the project) or `team`.
3. Current phase: `discovery`, `delivery`, `uat`, `release` or `maintenance`.
4. Timeframe: start date, target go-live or end date, fixed dates from the contract, and roadmap granularity (`week`, `sprint` with its length, or `month`). Unknown values become open questions; never guess a date.
5. Where the source documents are (files, folders, links, connectors), and whether the default layout fits.

Ask the document language only if the sources are not in English.

Timeframe answers are `Confirmed` (user input) and fill CTX-04 and the marker `schedule`. Dates found later in sources that differ from them are flagged as conflicts.

**Step 2. Load sources.** Read every source the user pointed to: BD handover, business case, contract or SOW, proposal, meeting notes, stakeholder lists, existing specs, tracker overview. If `project-context` is installed, use it for extraction. Record each source in the context source list (CTX-09). Flag conflicting sources instead of choosing one.

**Step 3. Assign roles and sub-kits.** Propose people → roles from the sources, then confirm.
- `team`: one person can hold several roles. Record each person's `organization` (`internal`, `client`, `vendor`) and `git_email` (the e-mail used in Git commits).
- `solo`: the user holds every internal role. Ask only who the `client-approver` is, if any.
- Propose the project `enabled_kits` and `roles_in_use` from the people assigned. Add a custom role only when the user asks.

**Step 4. Connect tools.** For each tool category (tracker, docs, chat, design, repository, CI, test management), record the system and the connector that reaches it. Check whether the connector is available in this session and probe it read-only. If unavailable, record `last_checked: null` and tell the user what to connect. Unknown categories stay `system: tbd`; do not guess.

Then ask, in at most five questions, what the sources have not answered:
1. Design source (for example Figma file or library) and where the design system lives, if any.
2. CI system (for example GitHub Actions, GitLab CI) and whether a pipeline already exists.
3. Environments (for example dev, UAT, production), the deploy target of each, and who approves promotion.
4. Branch strategy (for example trunk-based, GitFlow) and release tagging convention.
5. Knowledge index: `none` (default) or `rag-anything`. If enabled, which folders to index, which model provider to use, and whether to index confidential commercial documents such as contract terms (opt-in, section 9).

Record answers in `tools`, `environments` and `branching`. Never store secrets or credentials; store only names, non-secret URLs and where secrets are managed. Detect installed companion skills (section 5) and record them in `optional_skills`.

**Step 5. Generate drafts.** Using the templates in section 12:
- Project context
- RAID log
- RACI (`solo`: a single internal column plus `client-approver`)
- Open questions

If `project-context`, `raid-log` or `raci` is installed, delegate that document to it and keep the IDs and statuses defined here. Everything Claude inferred is `Proposed` or `Assumption`.

**Step 6. Review and approve.** Present a short summary per document: counts by status, items needing a decision, RACI warnings, tool gaps and the top open questions. Name the expected approver of each section from RACI. Approval can be per section or per item; unapproved items stay `Proposed`.

**Step 7. Write.** Show the folders and files that will be created, then:
- create the missing layout folders
- write `.project-kit.yml` (section 13) with approvals and a `history` entry
- write the kit documents at the marker paths
- if a knowledge index is enabled, write the tooling in section 9, step 1, and add the index path to `.gitignore`

Re-read the files. Offer a commit with message `project-kit: init`. Never push without confirmation. Report what was written, what is still `Proposed`, and the open questions.

**Step 8. Optional dashboard.** Offer a read-only dashboard page (artifact) showing context, RAID, RACI and open questions, for stakeholders without repository access. It is a snapshot: the repository stays the source of truth, roles are never changed from the page, and the page is regenerated on update when the user asks. The user shares it themselves.

## 7. Update

Use when documents arrive, people change, scope changes, tools or sub-kits change, or the phase moves.

1. Pull or ask the user to pull the latest repository state. Read the marker, all kit documents and the new input. Re-detect installed companion skills.
2. List each change and classify it:

| Change touches | Action |
|---|---|
| Nothing existing | Add as `Proposed` |
| An unapproved section or item | Edit it and report the edit |
| An approved section or item | Do not edit. Show current vs proposed text and ask the expected approver to re-approve |
| Approved scope, timeline or commercial terms | Do not edit. Flag as a change request candidate and suggest `cr-assessment` |
| People, roles, sub-kits or team mode | Update the marker, re-check RACI (section 10, check 4) |

3. Present the change list grouped by document. Wait for approval.
4. **Check before writing.** Re-read the marker and the target files. If they changed since step 1 (another member committed), stop, show the difference and rebuild the change list. Never overwrite someone else's change.
5. Write approved changes. For re-approved sections, update `approvals` with date, approver and checksum. Append a `history` entry. Offer a commit `project-kit: update – <summary>`.
6. Report changed items, items left `Proposed`, new risks and new open questions.
7. If the plan readiness gate (section 8) is now met and no plan exists, offer `/project-kit plan`.
8. If a knowledge index is enabled and indexed files changed, offer `/project-kit index`.

Never silently drop existing items. Closing a risk or answering a question is a status change with a date and source, not a deletion.

## 8. Delivery plan

Defines how the approved scope is delivered: releases, milestones, iterations and gates. Run it when the project has enough information, not at init.

**Readiness gate.** All must hold; otherwise list what is missing and stop:
- At least one approved PRD (or an approved epic map for the first release).
- CTX-02 Scope approved.
- People for `pm`, `ba` and `qa` assigned (in `solo` mode the user holds them).
- Open questions that block scope or dates are answered, or recorded as assumptions.

**Steps.**
1. Read the approved PRDs and epics, CTX-02, CTX-04, CTX-05, RAID and RACI. If the tracker is connected, read sprints and velocity read-only.
2. Use the marker `schedule` as the frame. Show it and ask the user to confirm or adjust it. Then ask at most five more questions: delivery approach (sprints or Kanban), team capacity, release grouping preferences, environments (UAT, production), anything still open in the schedule.
3. Draft the plan with the template in section 12. Every date and estimate Claude derives is `Proposed` with its rationale. Never invent capacity or velocity.
4. Check the draft against constraints:
   - Every in-scope PRD requirement maps to a release, or is explicitly deferred.
   - Dates within the marker `schedule`, CTX-04 and contract dates in CTX-05. A date past them is a change request candidate (`cr-assessment`) and a RAID risk.
   - Dependencies (`DEP`) and assumptions (`ASM`) used by the plan are linked by ID.
   - Each release has quality gates from the QA flow: test strategy approved, 100% AC covered by tests or justified, no open blocker bugs, UAT sign-off, go/no-go.
5. Present a summary: releases with target dates, critical path, gaps, new risks. The `A` for delivery plan approval approves per section.
6. Check before writing (section 7, step 4), write `paths.delivery_plan`, update CTX-04 with a short summary and a link, add new risks and dependencies to RAID as `Proposed`, record approvals and history. Offer a commit `project-kit: delivery plan`.

**Changes after approval.** Re-planning follows update rules: approved sections change only with re-approval. A change that moves a contract date or adds scope goes to `cr-assessment` first. Creating sprints, milestones or releases in the tracker always waits for confirmation.

## 9. Knowledge index

Optional retrieval layer over project documents, for searching large or multimodal sources (PDF, Office files, images, tables). Backend: `rag-anything` (Python package `raganything`, built on LightRAG). It is a library installed with pip, not a skill: nothing is copied from its repository into the kit.

**Rules.**
- Indexing sends document content to the configured model provider (LLM and embeddings). Confirm with the user before the first index run, and say which provider receives the content.
- Confidential sources (marked `Confidential: Y` in CTX-09, contracts, SOWs, pricing) are excluded by default. They are indexed only through `search_index.contract_docs`, an opt-in that needs all of: the commercial `A` approves it by name and date; the user confirms that the content goes to the configured model provider; the files sit in `search_index.contract_docs.paths`, which are in `.gitignore`, so they never enter Git and exist only on machines of people the commercial `A` allows.
- Answers drawn from confidential sources are internal. Cite the file and clause; never put them in client-facing output or a shared page without confirmation.
- The index lives in `search_index.index_path`, is listed in `.gitignore` and is never committed. Each member builds their own index from the same repository.
- API keys and model settings come from environment variables named in the marker. The marker stores variable names, never values.
- Installing packages, downloading parser models and running an index build cost time and money. Each waits for confirmation.

**Step 1. Tooling (written at init, or at update when the index is first enabled).** Write into `.project-kit/knowledge/`:
- `README.md`: the dependency table used by `preflight.py`, Python version (3.10 to 3.13 for the default MinerU parser; use the Docling parser on newer Python), install command (`pip install raganything`, plus extras for the file types in scope), LibreOffice for Office files, the environment variables to set, and how to run ingest and query.
- `ingest.py`: reads the `search_index` block of the marker; indexes `folders` with the listed extensions, skipping `exclude`, and adds `contract_docs.paths` only when the opt-in is complete; keeps `manifest.json` in the index path with each file's path, sha256, document ID and indexed time; re-indexes changed files (delete the old document, then ingest), removes deleted files, skips unchanged ones; prints a summary of added, updated, removed, failed.
- `preflight.py`: lists the file extensions present under `folders` (after `exclude`) and checks the dependency each one needs, per the current `raganything` README. Starting point, to re-check against that README: PDF and common images need only the parser; Office files need LibreOffice; extended images need the `image` extra; TXT and MD need the `text` extra; HTML needs the Docling parser (MinerU rejects it); audio and video need their extras, ffmpeg and enabling in config. Also checks the Python version against the parser (MinerU 3.x runs on Python 3.10 to 3.13 only). Prints what is missing with the install command for the user's OS, and the files that would be skipped.
- `query.py`: takes a question and a mode (`hybrid` by default), returns the answer with the repository file paths it came from.
- `.env.example`: variable names only.

Before writing the scripts, check the current `raganything` README for its API (configuration class, document processing, deletion and query calls) and follow it. Do not rely on remembered signatures.

**Step 2. `/project-kit index`.**
1. If `search_index.contract_docs.enabled` is true, check the approval, the provider acknowledgement and that its paths are in `.gitignore`; stop if any is missing. Run `preflight.py`. If a dependency is missing, show it with the install command and ask whether to install it, leave those file types out of this run, or stop. Never install anything without confirmation.
2. Read the marker and the manifest. List files to add, update and remove, files skipped as confidential and files skipped for missing dependencies.
3. Show the list, the provider that will receive the content, and ask to proceed.
4. Run `ingest.py`. Report the summary and any failed files with the reason.
5. Record `search_index.last_indexed` in the marker only if the user wants it shared; otherwise the manifest is enough.

**Step 3. Using the index (all kit skills).** Query first when the question spans many documents. Treat each hit as a pointer: open the cited file, quote or summarize from the file, and cite the file path. If the index is missing, stale or unreachable, read the files directly and say so.

## 10. Verify

Read-only. Report findings as `Blocker`, `Warning` or `Info`, each with location and suggested fix. Do not fix anything; offer update for the fixes.

1. **Marker**: parses as YAML, `type: software-development`, `schema_version` supported, required fields present, `schedule` dates valid and in order or tracked as open questions, no secrets, no absolute paths.
2. **Layout**: every path in `paths` resolves; kit documents exist. Kit content outside the configured folders is Info.
3. **Approvals**: every entry points to an existing section or item. Inline status matches the registry. A stored checksum that no longer matches means the approved text was edited after approval (Blocker). An approver who is not the RACI `A` for that section is a Warning.
4. **RACI**: `team` mode: each activity has exactly one `A` (missing or two is a Blocker) and at least one `R`; every role used has a person; every person's roles are in `roles_in_use`. `solo` mode: only check that client sign-off activities name a `client-approver` when the project is client work.
5. **RAID**: every open risk and issue has an owner, rating and next review or due date. Flag overdue items. Decisions have a date and decider.
6. **Open questions**: each has an owner and raised date. Flag questions older than 14 days and answered questions not yet reflected in the documents.
7. **Tools**: connector available in this session; optional read-only probe. Flag `last_checked: null` and `system: tbd` for categories the current phase needs.
8. **Sub-kits and companions**: for the current user, list skills of their sub-kits that are not installed, and optional skills recorded in the marker that are no longer installed. Info only.
9. **Environments and CI** (when `devops` is enabled): every environment has a `hosting` value and an `approver_role` that holds `A` for release go/no-go or deployment in RACI; CI system is not `tbd` in `delivery` or later phases; no secret values in the marker.
10. **Delivery plan** (when it exists): every release has a target date, owner and gates; every in-scope PRD requirement is mapped or deferred; linked `DEP`, `ASM`, `RSK` IDs exist; no milestone past contract dates or `schedule.go_live` without a CR.
11. **Confidentiality**: contract, SOW or pricing files committed to the repository without approval from the commercial `A` (Warning).
12. **Knowledge index** (when enabled): index path is in `.gitignore`; marker holds no key values; confidential sources are indexed only with a complete `search_index.contract_docs` opt-in (otherwise Blocker), and confidential paths are in `.gitignore` (otherwise Blocker); files changed or added after their manifest entry make the index stale (Warning, suggest `/project-kit index`); a missing local index is Info.

End with a one-line verdict: `Ready`, `Ready with warnings` or `Not ready`.

## 11. Route

1. Confirm the kit is active (section 2). Read the marker.
2. Identify the user: match the Git user e-mail or the name they give to `people[].git_email`. If no match, ask once. In `solo` mode, skip this.
3. Show a short status: project, phase, the user's roles and sub-kits, last update, counts of `Proposed` items and open questions, tool gaps.
4. Map the request to a skill:

| Request | Skill |
|---|---|
| New handover, contract, SOW, meeting notes, stakeholder info | `project-context`, then `project-kit update` if people, scope or tools changed |
| As-is analysis, gap analysis, permission, data or integration checklist | `system-analysis` |
| PRD | `prd-writer` |
| Epic (skip for small features: PRD → US) | `epic-writer` |
| User story, AC, US/AC review | `write-user-story` |
| Risk, issue, assumption, dependency, decision | `raid-log` |
| Responsibilities, who approves what | `raci` |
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
| Search across project documents | Knowledge index query (section 9, step 3), then open the cited files |
| Rebuild the knowledge index | `project-kit index` |
| UI quality, accessibility, design system | `product-ui-spec` or a design companion (section 5) |
| CI/CD pipeline, environments, branch strategy, deploy flow | `cicd-pipeline` |
| Engineering task breakdown from approved US/AC | `dev-plan` |
| Code review against AC and Definition of Done | `dev-review` |
| Release status dashboard | `release-dashboard` |
| Release note | `release-note` |
| Moving data between trackers | `tracker-migration` |

5. Suggest skills from the user's sub-kits first. A skill outside them is still allowed; roles never block a request.
6. If the skill is not installed, name its sub-kit and ask whether to proceed without it. Do not pretend to run it.
7. Pass the marker path to the next skill so it can read context, paths and approvals.

## 12. Document templates

Every section and item has a stable ID. Never reuse a deleted ID. Each item shows `Status` and `Source`.

**Project context** (`docs/context/context.md`, `CTX-xx`). The expected approver is the `A` of the linked RACI activity.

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

## 13. Marker schema

`.project-kit.yml` at the repository root, schema version 1. Fields marked `*` are required.

```yaml
kit: project-kit                      # *
schema_version: 1                     # *
type: software-development            # * the kit activates only on this value
project:
  name: ""                            # *
  code: ""                            # optional ID prefix
  client: ""                          # client or owner organization
  work_type: client | internal        # *
  team_mode: solo | team              # *
  phase: discovery | delivery | uat | release | maintenance   # *
  timezone: ""                        # IANA name, e.g. Asia/Ho_Chi_Minh
schedule:                             # * set at init, refined by plan
  start: YYYY-MM-DD                   # null when unknown (tracked as an open question)
  go_live: YYYY-MM-DD                 # target go-live or end date
  contract_dates:                     # contract or client-imposed dates
    - { date: YYYY-MM-DD, label: "" }
  roadmap_unit: week | sprint | month # roadmap and Gantt time unit
  sprint_length_days: 14              # only when roadmap_unit is sprint
doc_language: en                      # language of kit documents
enabled_kits: [core, ba, governance]  # * sub-kits enabled for the project
paths:                                # relative to the repository root
  context: docs/context/context.md                # *
  open_questions: docs/context/open-questions.md  # *
  sources: docs/context/sources/
  raid: docs/governance/raid.md                   # *
  raci: docs/governance/raci.md                   # *
  change_requests: docs/governance/change-requests/
  requirements: docs/requirements/
  design: docs/design/
  design_system: docs/design/design-system/   # or the name of an external design system source
  delivery_plan: docs/delivery/plan.md
  dev_tasks: docs/delivery/tasks/     # or "tracker" to keep engineering tasks in the tracker
  qa: docs/qa/
  devops: docs/devops/
  release: docs/release/
  source_code: src/                   # or the name of a separate code repository
people:
  - name: ""
    git_email: ""                     # Git commit e-mail, used to identify the user
    organization: internal | client | vendor
    roles: [pm]                       # role IDs from section 5
    extra_kits: []                    # sub-kits beyond the defaults of the roles
roles_in_use: [pm, po, ba, qa, dev-lead, developer, devops, designer, release-manager, client-approver]
tools:                                # one entry per category; system: tbd when unknown
  tracker:         { system: tbd, connector: "", project_key: "", access: read, last_checked: null }
  docs:            { system: tbd, connector: "", project_key: "", access: read, last_checked: null }
  chat:            { system: tbd, connector: "", project_key: "", access: read, last_checked: null }
  design:          { system: tbd, connector: "", project_key: "", access: read, last_checked: null }
  repository:      { system: git, connector: "", project_key: "", access: read, last_checked: null }
  ci:              { system: tbd, connector: "", project_key: "", access: read, last_checked: null }
  test_management: { system: tbd, connector: "", project_key: "", access: read, last_checked: null }
environments:                         # names and non-secret facts only; secrets stay in the CI or secret manager
  - name: production
    hosting: ""                       # hosting or platform, e.g. a cloud service name
    url: ""                           # public URL, optional
    approver_role: release-manager    # role that approves promotion to this environment
branching:
  strategy: tbd                       # e.g. trunk-based, gitflow
  tag_format: ""                      # tagging convention, e.g. v{major}.{minor}.{patch}
search_index:                         # optional retrieval layer; omit or engine: none to disable
  engine: none                        # none | rag-anything
  folders: [docs/context/, docs/requirements/, docs/design/, docs/governance/, docs/delivery/]
  extensions: [.md, .pdf, .docx, .pptx, .xlsx, .png, .jpg]
  exclude: [docs/context/sources/confidential/]   # confidential or noisy paths; confidential files enter only via the opt-in below
  contract_docs:                      # opt-in for contract terms, SOW, pricing; off by default
    enabled: false
    paths: [docs/context/sources/confidential/]   # must be in .gitignore
    approved_by: ""                   # person holding A for commercial terms
    approved_on: null                 # YYYY-MM-DD
    provider_acknowledged: false      # user confirmed the content goes to the model provider
  index_path: .project-kit/index/     # in .gitignore
  parser: mineru                      # mineru | docling | paddleocr
  env_var_names:                      # environment variable names only, never values
    api_key: OPENAI_API_KEY
    base_url: OPENAI_BASE_URL
    llm_model: LLM_MODEL
    embedding_model: EMBEDDING_MODEL
  last_indexed: null                  # optional, YYYY-MM-DD
optional_skills:                      # optional skills detected as installed, by capability
  - { capability: accessibility-audit, skill: "", checked: YYYY-MM-DD }
approvals:                            # append-only; a re-approval adds a new entry
  - section: context#CTX-02           # document key from paths + section or item ID
    approved_by: ""                   # person name from people
    approved_on: YYYY-MM-DD
    checksum: ""                      # optional: first 12 hex chars of sha256 of the approved text
history:
  - on: YYYY-MM-DD
    by: ""
    action: init | update | plan | index
    summary: ""
```

- `project_key` holds the project key, board or space as the tool names it. It is configuration, not a secret.
- `last_checked` is the date of the last successful read-only probe, or `null`.
- `access` records what the user allowed, not what the connector can do. Writes still need confirmation each time.
- `approvals` and `history` are append-only to keep Git merges simple. The latest entry per `section` wins.
- Unknown future fields are kept as they are on update.

## 14. Before delivery

Check: marker valid against section 13, layout folders match `paths`, every item has status and source, IDs unique and stable, approved text untouched, RACI warnings listed, no secrets, absolute paths or unapproved confidential files, nothing pushed, sent or written to external tools. List open questions at the end of the reply.