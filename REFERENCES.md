# References

Where each kit skill comes from. Two kinds of source are listed:

- **Legacy skills**: older, project-specific skills that were reviewed and generalized into kit skills. They are internal working material and are not published in this repository. Project names, project IDs, tracker IDs and machine paths from them were removed during the rewrite.
- **External projects**: public projects that a kit skill uses as an optional dependency or companion, or that shaped its design. Nothing from them is copied into this repository unless stated.

When a skill is added or rewritten from a new source, add it here in the same pull request.

## Ready skills

### core / `project-kit` (0.14.1)

New skill, not derived from a legacy skill. It replaces the earlier idea of a `ba-kit` router.

| Source | Type | How it is used |
|---|---|---|
| [HKUDS/RAG-Anything](https://github.com/HKUDS/RAG-Anything) (MIT), PyPI package [`raganything`](https://pypi.org/project/raganything/) | External, optional dependency | Backend for the optional knowledge index (`/project-kit index`). Installed with pip by the user; nothing is vendored. The skill tells Claude to check the current `raganything` README for its API before writing scripts. |
| [HKUDS/LightRAG](https://github.com/HKUDS/LightRAG) (MIT) | External, indirect dependency | Retrieval engine that `raganything` is built on. |
| [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) (MIT) | External, optional companion | Build, test, debugging and review skills that the `dev` sub-kit routes to when they are installed. Per-skill mapping and install steps: [kits/dev/README.md](kits/dev/README.md). Its spec, plan, interview and router skills are deliberately not used inside kit projects, because their `SPEC.md` and `tasks/` files conflict with `docs/requirements` and `docs/delivery/tasks`. Its CI/CD, shipping and ADR skills are reference material for the planned `cicd-pipeline`, release skills and for `raid-log`. |
| Claude built-in skills `code-review`, `simplify`, `security-review` | Optional companion | Used by the `dev` sub-kit for review when present. |
| Design and diagram skills (`design-master-full`, `no-slop-ui`, `unslop`, `design-skills:*`, `sketchy`, `dashboard-design`) | Optional companion | Matched by capability; the kit works without them. Sources and licenses of the design companions are under "Design companions" below. |
| [Claude Code documentation](https://code.claude.com/docs/en/sub-agents): sub-agents, hooks, GitHub Actions, GitLab CI/CD, scheduled tasks | Product documentation | Format of the `kit-lead` and `kit-ba` agent files (frontmatter `tools`, `skills`, `hooks`), the `PreToolUse` write-scope hook and `SessionStart` status hook, and the automation options in `references/automation.md`. Checked on 2026-12-21. |

### core / `project-context` (0.1.2)

New skill, not derived from a legacy skill or an external project. Its sections, evidence statuses and approval rules come from `project-kit`.

### ba / `system-analysis` (0.1.1)

New skill, not derived from a legacy skill or an external project. Its evidence and confirmation rules follow `project-context`.

### ba / `prd-writer` (0.1.0)

Generalized from two legacy documents, with one idea from an external project.

| Source | Type | What was kept |
|---|---|---|
| `prd-spec-writer` (legacy) | Legacy skill | One PRD per capability, understanding summary before writing, breakdown with rationale and its own approval, measurable goals, readiness rules. Its hardcoded phase and device scope, note-app links and the reference outside its folder were removed. The `Assumption` section became open questions, and business rules became typed `REQ` items. |
| Product document governance (legacy) | Legacy notes | Question rules, coverage of every parent requirement, parent before children on a change. |
| [github/spec-kit](https://github.com/github/spec-kit) (MIT) | External, design influence | Idea only, nothing copied: its "constitution", project principles that each plan is checked against at a gate, became the check of every PRD against CTX-07. License checked on 2026-12-23. |

### ba / `write-user-story` (1.1.1)

Merged from four legacy user story and acceptance criteria skills, then generalized (no project-specific roles, devices, phases, sheet columns or tracker).

| Source | Type | What was kept |
|---|---|---|
| `write-user-story` (legacy) | Legacy skill | Full user story document structure and English writing rules. |
| `write-acceptance-criteria` (legacy) | Legacy skill | AC section writing and client-facing UAT acceptance rows. |
| `us-template` (legacy) | Legacy skill | AC-owned rules (a rule lives under the AC group that owns it) and UI specification fields. |
| `user-story-ac` (legacy) | Legacy skill | Testable story under an approved PRD: fields, validations, state changes, errors, development readiness. Its hardcoded phase and device scope were removed. |
| US template refinement notes (legacy) | Legacy notes | Template refinements folded into the section list. |
| `update-userstory` (legacy) | Legacy skill | Not used in 1.0.0. Reference for the planned 2.0.0 step that updates a tracker story from a document and ticket ID. |

### governance / `raid-log` (0.1.0)

New skill, not derived from a legacy skill.

| Source | Type | How it is used |
|---|---|---|
| [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) (MIT), skill `documentation-and-adrs` | External, idea only | Shape of a decision record (context, options, decision, consequences), when one is worth writing, and superseding instead of deleting. No text is copied. |

## Design companions

External design skills used by the `design` sub-kit when installed. None of them is copied into this repository. Install steps: [kits/design/README.md](kits/design/README.md).

| Source | License | How it is used |
|---|---|---|
| [landie3310-bot/Design-master](https://github.com/landie3310-bot/Design-master) (`design-master-full`) | Orchestrator MIT; each bundled collection keeps its own license (MIT, Apache-2.0, CC-BY-4.0), listed in its `SOURCES.lock.md` | Optional companion for design system, tokens, UI build, motion, data viz and platform guidelines. |
| [LeoStehlik/no-slop-ui](https://github.com/LeoStehlik/no-slop-ui) | MIT | Optional companion for UI quality review. |
| [heydamir/unslop](https://github.com/heydamir/unslop) | CC-BY-4.0 | Optional companion for de-slopping an existing screen. Also bundled in Design Master as route R4. |

## Dev companions

External engineering skills used by the `dev` sub-kit when installed. Nothing is copied into this repository. Install steps and which skill is used, reference only or kept out of kit projects: [kits/dev/README.md](kits/dev/README.md).

| Source | License | How it is used |
|---|---|---|
| [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) (Agent Skills, lifecycle at [skills.addy.ie/lifecycle](https://skills.addy.ie/lifecycle/)) | MIT | Build, verify and review skills are optional companions. Its plan and constraint skills are reference for `dev-plan` and the Definition of Done; its CI/CD, shipping and ADR skills are reference for `cicd-pipeline`, release and `raid-log`. Define and router skills are not used in kit projects. |
| Claude built-ins `code-review`, `simplify`, `security-review` | - | Review capability when Agent Skills is not installed. |

## Planned skills

Sources already identified for skills that are not built yet. This list is updated when each skill is built.

| Sub-kit | Skill | Source |
|---|---|---|
| ba | `epic-writer` | Rewritten; the legacy `epic-spec-writer` only redirected to the PRD skill |
| ba | `flow-diagram` | Merge of legacy `swimlane-flow-skill` (with its Mermaid swimlane reference) and `business-flow-diagram` |
| ba | `glossary-builder` | Legacy `glossary-builder`, extended with business terms; code graph lookup optional |
| governance | `raci` | New |
| governance | `cr-assessment` | New |
| qa | `qa-strategy`, `qa-test-design`, `qa-execute`, `qa-uat`, `qa-report` | New. Test automation is handed over to Playwright Test Agents ([microsoft/playwright](https://github.com/microsoft/playwright), Apache-2.0: planner, generator, healer) rather than written as a kit skill |
| design | `product-ui-spec` | Legacy `product-ui-spec` (folder `feature-ui-designer`), input changed to US/AC |
| design | `prototype` | Legacy `prototype`, without its note-app dependency and local paths |
| release | `release-dashboard` | Merge of three legacy dashboard skills (`project-dashboard-builder` with its playbook, release operations and source adapter references; `taiga-project-dashboard`; `taiga-release-dashboard-builder`) and the generic parts of a client-specific release dashboard |
| release | `release-note` | Legacy `create-release-note`, without its hardcoded project IDs and sample tab |
| release | `tracker-migration` | Legacy `taiga-to-enpai-migration` (runbook and manifest validator); source and destination trackers become parameters |
| devops | `cicd-pipeline` | New. Reference: CI/CD and shipping skills in [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) |
| dev | `dev-plan`, `dev-review` | New bridge skills between kit US/AC and the `addyosmani/agent-skills` build and review companions |
