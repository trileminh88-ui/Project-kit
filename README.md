# Project Kit

A set of Claude skills for running software delivery in a shared Git repository: project setup and context, business analysis, QA, governance, development, DevOps and release.

The kit is built in waves. Only the skills marked **Ready** in the catalog below are in this repository today. The rest are planned and will be added to their sub-kit folders as they are finished.

**New here?** Follow [Try it](#try-it), or the [step-by-step guide in Vietnamese](HUONG-DAN-DUNG-THU.md) for people who do not use a terminal every day.

## Try it

Set up a throwaway project on your machine and let the kit work on a fictional brief.

**You need** a paid Claude plan (or a Console account), [Claude Code](https://code.claude.com/docs/en/setup) in the terminal or the [desktop app](https://code.claude.com/docs/en/desktop-quickstart), and Git. On Windows, run the commands in Git Bash, which comes with [Git for Windows](https://git-scm.com/downloads/win).

**1. Install** the kit into a new project folder next to the clone:

```bash
git clone https://github.com/trileminh88-ui/project-kit.git
git init kit-trial
cd kit-trial
../project-kit/install.sh --agents core ba
cp ../project-kit/examples/try-it/brief.md .
```

**2. Open** `kit-trial` in Claude Code: run `claude` there, or choose the folder in the desktop app's Code tab. Accept the trust prompt if one appears. Type `/` and check that `project-kit` is listed.

**3. Initialize**:

```text
/project-kit init
```

Confirm the folder, then answer: project "Meeting room booking", internal work, `solo`, phase `discovery`, source `brief.md`. "Not known yet" is a valid answer; it becomes an open question. Nothing is written until you accept the summary.

**4. Continue**, one request at a time:

| Say | What happens |
|---|---|
| `Confirm the context with me` | Goes through the extracted items with you. Approve the scope (CTX-02) before the PRD |
| `/project-kit` | Shows where the project stands and the next action |
| `Write the PRD for booking a room` | Requirements with IDs and sources, open questions, and a proposed breakdown into stories. Answer the questions, then approve the PRD and the breakdown |
| `Write the user story and AC for booking a room` | A user story with acceptance criteria. The kit refuses to write the file while the PRD or its breakdown is not approved |

**What to look for:** the brief contradicts itself on how far ahead a room can be booked. The kit should report the conflict and ask, not pick a value.

**Only want to see the result?** Read the finished [example](examples/clinic-booking/README.md): context, analysis, meeting transcript and PRD of a fictional clinic.

**Clean up:** delete `kit-trial` and the clone. These steps install nothing elsewhere.

For a real project, use that project's own **private** repository. One person runs init and pushes; the others clone that repository and do not init again. Never put real project documents or client names in this public repository, including its issues.

## Status

**Kit version 0.2.2** (see [CHANGELOG](CHANGELOG.md)). Pre-1.0: the marker format and skill outputs may still change between minor versions.

| Item | State |
|---|---|
| Architecture, repository layout, marker format | Agreed |
| Wave 1 | In progress: `project-kit` 0.14.1 (with the orchestration layer), `project-context` 0.1.2, `system-analysis` 0.1.1, `prd-writer` 0.1.0 and `write-user-story` 1.1.1 are ready; the other wave 1 skills are not started |
| Orchestration | Lifecycle gates, skill contracts, next action, traceability, state log, config owners, organization registry, `kit-lead` and `kit-ba` agents |
| Wave 2 | Started: `raid-log` 0.1.0 is ready |
| Waves 3 to 7 | Not started. Design and dev companions are documented (linked, not copied) |
| Tested on a real project | Not yet. Wave 1 ends with a test on one real project |

## Roadmap

Each skill is reviewed and approved before the next one is built.

| Wave | Skills | Notes |
|---|---|---|
| 1. Core and BA | `project-kit`, `project-context`, `system-analysis`, `prd-writer`, `epic-writer`, `write-user-story` 2.0 | Ends with a test on one real project. `write-user-story` 2.0 adds a short discovery step, explicit entry points, state tables and tracker updates from a document and ticket ID |
| 2. Governance | `raid-log`, `raci`, `cr-assessment` | |
| 3. Dev | `dev-plan`, `dev-review` | Bridge skills between kit US/AC and the dev companion (Agent Skills) |
| 4. QA | `qa-strategy`, `qa-test-design`, `qa-execute`, `qa-uat`, `qa-report` | Test automation is handed over to Playwright Test Agents, not written as a kit skill |
| 5. Design and support | `flow-diagram`, `product-ui-spec`, `prototype`, `glossary-builder` | Uses the design companions (Design Master, `no-slop-ui`, `unslop`) when installed |
| 6. Release and DevOps | `release-dashboard`, `release-note`, `tracker-migration`, `cicd-pipeline` | Tested on sample data before any skill writes to a real tracker |
| 7. Maintenance and handover | `knowledge-transfer`, `support-triage`, `project-closure` | Separate wave. Starts from the knowledge that earlier skills capture during delivery (K1 to K8) |

Each wave also adds its role agent (`kit-governance`, `kit-dev`, `kit-qa`, ...) next to `kit-lead` and `kit-ba`.

Test cases, bugs and engineering tasks are tickets in the team's tracker (Jira, Trello, Plane, ...); the repository keeps requirements, strategy, RTM and reports. Open item: which real project runs the wave 1 test.

## How it works

- `project-kit` is the entry point and orchestrator. `/project-kit init` creates a `.project-kit.yml` marker, the repository layout (`docs/context`, `docs/requirements`, `docs/qa`, ...) and the first project documents.
- The project moves through phases (discovery, delivery, UAT, release, maintenance). Each phase ends at a **gate** with criteria checked from the repository; the first unmet criterion is the **next action** that `/project-kit` suggests.
- Every skill follows a **contract**: what it reads, what it writes, when it may run, and a handoff block for the next skill. `/project-kit trace` builds the chain from requirement to release from the IDs in each document.
- The marker holds configuration only, and only its **config owners** change it. Approvals and history are one small file per event in `.project-kit/log/`, so parallel work does not conflict in Git.
- The organization defines sub-kits, skills, roles and agents once, in [`registry.yml`](kits/core/project-kit/references/registry.yml). Projects enable a subset. Anything outside the registry goes through [tailoring](kits/core/project-kit/references/tailoring.md): analyzed first, then added beside the kit as an `x-` extension without changing the common structure.
- On Claude Code, the `kit-lead` agent coordinates and delegates to role agents (`kit-ba` today), each limited to its own folders by a hook.
- Automation (verify on pull request, weekly status, Jira or GitHub issue events) is optional and chosen at init from the team's management system.
- Skills are grouped into **sub-kits** by domain. Each team member installs `core` plus the sub-kits for their roles, and everyone works in the same Git repository.
- The kit is silent where there is no marker. A personal folder or a code repository that was never initialized is left alone.
- Nothing is pushed, sent to a client or written to an external tracker without the user's confirmation.

## Repository layout

```text
kits/
  core/        project-kit, project-context
  ba/          system-analysis, prd-writer, epic-writer, write-user-story, flow-diagram, glossary-builder
  governance/  raid-log, raci, cr-assessment
  dev/         dev-plan, dev-review (+ README: Agent Skills companion)
  qa/          qa-strategy, qa-test-design, qa-execute, qa-uat, qa-report
  design/      product-ui-spec, prototype (+ README: design companions)
  release/     release-dashboard, release-note, tracker-migration
  devops/      cicd-pipeline
  maintenance/ knowledge-transfer, support-triage, project-closure (wave 7)
  core/agents/, ba/agents/   Claude Code agents (kit-lead, kit-ba)
  core/hooks/  write-scope and status hooks used by the agents and automation
examples/      fictional project that shows what the skills produce, for review (not installed)
install.sh     copies sub-kits or single skills into a Claude Code skills folder; --agents adds agents and hooks to a project
VERSION        kit version
CHANGELOG.md   kit and skill version history
REFERENCES.md  sources of each skill
examples/try-it/        fictional brief to try the kit with (not installed)
HUONG-DAN-DUNG-THU.md   step-by-step trial guide in Vietnamese
```

Each skill is a self-contained folder with a `SKILL.md` and, when it needs them, `references/` files that it reads on demand. Install the whole folder.

## Install

### Claude Code

Clone the repository, then install what you need. Run `install.sh` from the root of your project, not from the clone. On Windows, use Git Bash.

```bash
git clone https://github.com/trileminh88-ui/project-kit.git project-kit
cd /path/to/your/project
/path/to/project-kit/install.sh core ba          # into ./.claude/skills (this project only)
/path/to/project-kit/install.sh --global core    # into ~/.claude/skills (all projects)
/path/to/project-kit/install.sh write-user-story # one skill only
/path/to/project-kit/install.sh all              # everything in the repo
```

Or copy a skill folder by hand, for example `kits/ba/write-user-story/` to `.claude/skills/write-user-story/`.

### Stay up to date with `git pull`

Install with `--link` to symlink the skills to your clone instead of copying them. A later `git pull` in the clone then updates every installed skill, with nothing to reinstall:

```bash
git clone https://github.com/trileminh88-ui/project-kit.git ~/project-kit
~/project-kit/install.sh --global --link core ba   # once
cd ~/project-kit && git pull                       # whenever the kit changes
```

New skills added to a sub-kit after you installed it are not linked automatically: run the same `install.sh --link` command again after a pull that adds skills (the CHANGELOG lists them). Without `--link`, skills are copied, and you rerun `install.sh` after each pull. On Windows, use the copy: Git Bash does not create real symlinks by default.

### Claude apps (claude.ai, desktop)

Zip a skill folder (the folder containing `SKILL.md`, with its `references/` folder) and upload it from **Plugins** in the sidebar: **Add > Upload plugin** (in the earlier layout, **Customize > Skills > + > Create skill > Upload a skill**). Code execution must be on. See [Use skills in Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude). Skills marked **Standalone** in the catalog suit this best; agents and hooks are Claude Code only.

### Agents (Claude Code)

Run in the project repository, then commit `.claude/agents` and `.claude/hooks` so every member gets the same agents:

```bash
/path/to/project-kit/install.sh --agents core ba
```

This installs the skills plus `kit-lead` (read-only coordinator) and `kit-ba` (writes only in `docs/requirements/` and `docs/design/`). Accept Claude Code's workspace trust prompt so the write-scope hooks run. If the project's marker uses other paths, update the hook arguments in `.claude/agents/kit-ba.md`.

### Install by role

Only `core`, `ba` and `governance` (`raid-log`) contain skills today. The other sub-kits are planned: `install.sh` accepts them, prints "has no skills yet" and installs the rest. Rerun it when their wave is released.

| Role | Install |
|---|---|
| Project manager | `core governance release` |
| Product owner | `core ba` |
| Business analyst | `core ba design` |
| QA / tester | `core qa` |
| Development lead | `core ba dev devops` |
| Developer | `core dev` |
| DevOps / platform engineer | `core devops` |
| UI/UX designer | `core design` |
| Release manager | `core release` |
| Support / maintenance engineer | `core maintenance` (wave 7) |

## Using a sub-kit or a single skill on its own

Every skill is an independent folder, so you can install one sub-kit or one skill without the rest.

- **Standalone** skills run without `/project-kit init`. When a `.project-kit.yml` marker exists they read it for context, paths and approvals; without it they ask for what they need.
- **Needs core** skills depend on the marker and the documents that `project-kit` creates. Install `core` and run `/project-kit init` first.

## Catalog

### Kit skills

Rows follow the roadmap order. "Wave" is the roadmap wave that builds the skill; some skills sit in one sub-kit but are built in another wave (for example `flow-diagram` is in `ba` but built in wave 5).

| Wave | Sub-kit | Skill | Purpose | Use without core | Status | Version | Based on |
|---|---|---|---|---|---|---|---|
| 1 | core | `project-kit` | Init, update, plan, trace, index, verify and route; lifecycle gates, skill contracts, registry | n/a (this is core) | **Ready** | 0.14.1 | New |
| 1 | core | `project-context` | Load BD handover, business case, contract/SOW, stakeholders; clause-by-clause confirmation by PM and PO; labeled insights; check readiness for scope approval | Needs core | **Ready** | 0.1.2 | New |
| 1 | ba | `system-analysis` | As-is, gap analysis, permission matrix, data and migration, integrations; evidence only, confirmed by PM, PO and technical owner | Needs core | **Ready** | 0.1.1 | New |
| 1 | ba | `prd-writer` | Product requirements document: goals with measures, requirements with IDs and sources, coverage, proposed breakdown, client copy | **Standalone** | **Ready** | 0.1.0 | Legacy `prd-spec-writer` |
| 1 | ba | `epic-writer` | Epics between PRD and user stories | Standalone | Planned | - | Rewritten from legacy `epic-spec-writer` |
| 1 | ba | `write-user-story` | User stories and acceptance criteria: full story, AC only, UAT items, review | **Standalone** | **Ready** (1.1.1); 2.0.0 planned | 1.1.1 | 4 legacy US/AC skills |
| 2 | governance | `raid-log` | Risks, assumptions, issues, dependencies and decisions (ADR, waivers, bugs accepted for a release); proposals to the PM, actions and follow-up through the tracker, contract scan | Needs core | **Ready** | 0.1.0 | New, refs `addyosmani/agent-skills` (ADRs) |
| 2 | governance | `raci` | RACI matrix, flags missing or duplicate A; keeps the communication plan and escalation table | Needs core | Planned | - | New |
| 2 | governance | `cr-assessment` | Change request scope, impact, effort, timeline | Needs core | Planned | - | New |
| 3 | dev | `dev-plan` | Approved US/AC to engineering tasks tagged with AC IDs | Needs core | Planned | - | New, refs `addyosmani/agent-skills` (task breakdown) |
| 3 | dev | `dev-review` | Code review plus AC coverage and Definition of Done | Needs core | Planned | - | New, refs `addyosmani/agent-skills` (code review) |
| 4 | qa | `qa-strategy` | Test strategy, depth by risk | Needs core | Planned | - | New |
| 4 | qa | `qa-test-design` | Test cases and traceability by AC ID | Standalone | Planned | - | New |
| 4 | qa | `qa-execute` | Bugs, retest, regression | Needs core | Planned | - | New |
| 4 | qa | `qa-uat` | Client UAT sheet and sign-off | Standalone | Planned | - | New |
| 4 | qa | `qa-report` | Coverage, known issues, go/no-go | Needs core | Planned | - | New |
| 5 | ba | `flow-diagram` | Business and swimlane flows | Standalone | Planned | - | 2 legacy flow skills |
| 5 | design | `product-ui-spec` | UI specification from user stories | Standalone | Planned | - | Legacy `product-ui-spec` |
| 5 | design | `prototype` | Clickable prototype | Standalone | Planned | - | Legacy `prototype` |
| 5 | ba | `glossary-builder` | Project and business glossary | Standalone | Planned | - | Legacy `glossary-builder` |
| 6 | release | `release-dashboard` | Release and sprint dashboard from your tracker | Needs core | Planned | - | 4 legacy dashboard skills |
| 6 | release | `release-note` | Release notes | Standalone | Planned | - | Legacy `create-release-note` |
| 6 | release | `tracker-migration` | Move items between trackers | Standalone | Planned | - | Legacy `taiga-to-enpai-migration` |
| 6 | devops | `cicd-pipeline` | CI/CD pipeline for the project's CI system and environments | Needs core | Planned | - | New, refs `addyosmani/agent-skills` (CI/CD, shipping) |
| 7 | maintenance | `knowledge-transfer` | Handover pack for the support or maintenance team | Needs core | Planned | - | New |
| 7 | maintenance | `support-triage` | Triage of tickets after go-live | Needs core | Planned | - | New |
| 7 | maintenance | `project-closure` | Closure report and handover of open items | Needs core | Planned | - | New |

"Use without core" for planned skills is the intended design and may change when the skill is built. "Based on" is the short form; [REFERENCES.md](REFERENCES.md) lists every source and what was kept from it.

Totals: 6 of 27 skills ready, 21 planned. Agents: 2 of 9 ready (`kit-lead`, `kit-ba`).

The catalog mirrors [`registry.yml`](kits/core/project-kit/references/registry.yml), which is the source of truth for sub-kits, skills, roles and agents.

### Companions (external, not in this repository)

Optional skills from other projects. The kit links to them and does not copy them. A kit skill matches an installed companion by capability, works without it, and kit rules win inside a kit project.

| Used by | Companion | Upstream | License | Use in the kit | Details |
|---|---|---|---|---|---|
| design | Design Master (`design-master-full`) | [landie3310-bot/Design-master](https://github.com/landie3310-bot/Design-master) | Orchestrator MIT; bundled collections keep their own licenses | Design system, tokens, UI build, motion, data viz | [kits/design/README.md](kits/design/README.md) |
| design | `no-slop-ui` | [LeoStehlik/no-slop-ui](https://github.com/LeoStehlik/no-slop-ui) | MIT | UI quality review before a screen ships | [kits/design/README.md](kits/design/README.md) |
| design | `unslop` | [heydamir/unslop](https://github.com/heydamir/unslop) | CC-BY-4.0 | De-slop pass on an existing screen (also Design Master route R4) | [kits/design/README.md](kits/design/README.md) |
| dev | Agent Skills | [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) | MIT | Build, verify and review skills; plan, CI/CD, shipping and ADR skills are reference only; spec, plan and router commands are not used in kit projects | [kits/dev/README.md](kits/dev/README.md) |
| dev | Claude built-ins `code-review`, `simplify`, `security-review` | Built into Claude Code | - | Review when Agent Skills is not installed | [kits/dev/README.md](kits/dev/README.md) |
| qa | Playwright Test Agents (planner, generator, healer) | [microsoft/playwright](https://github.com/microsoft/playwright) | Apache-2.0 | Test automation handed over from the QA skills (wave 4) | Planned |

## Flow

```text
CONTEXT     project-context
               |
BA          analysis -> PRD -> Epic -> User Story + AC -> UI spec / prototype
                                         |
DEV                                  dev-plan -> build -> dev-review
                                         |
QA          strategy -> test design -> execute -> UAT -> report
                                                     |
RELEASE                         release dashboard -> release note
                                                     |
DEVOPS                                          cicd-pipeline
                                                     |
MAINTENANCE              knowledge-transfer -> support-triage -> project-closure

GOVERNANCE  RAID, RACI, change requests (alongside every stage)
GATES       G1 discovery->delivery, G2 delivery->uat, G3 uat->release,
            G4 release->maintenance (handover pack), G5 closure
```

Small features may skip the Epic step (PRD to user story). Gates and the knowledge each phase must leave for the handover are in [lifecycle-gates.md](kits/core/project-kit/references/lifecycle-gates.md).

## Companion skills

Some sub-kits use other installed skills when they are present (for example design-system, diagram, dashboard or code-review skills). They are optional: a kit skill matches them by capability and works without them.

The external companions are listed in the catalog under "Companions". None of them is copied into this repository. Install steps and licenses are in [kits/design/README.md](kits/design/README.md) for the design companions and [kits/dev/README.md](kits/dev/README.md) for Agent Skills.

## Conventions

- Skill content, user stories and acceptance criteria are written in English.
- Acceptance criteria use stable IDs (`AC-01`, `AC-01.1`) that trace to test cases, in the form `- [ ] AC-01.1 [Trigger/condition] → [observable result]`.
- Skills never hardcode a project name, project ID, tracker or machine path. These come from the project marker or are asked at run time.

## Versioning

The kit and each skill use [Semantic Versioning](https://semver.org/).

- **Kit version**: in [VERSION](VERSION), released as a Git tag `vX.Y.Z` on `main` and described in [CHANGELOG.md](CHANGELOG.md). The kit stays below 1.0.0 until wave 1 has been tested on a real project.
- **Skill version**: in the `SKILL.md` frontmatter, under `metadata.version`. Each skill is versioned on its own; a skill below 1.0.0 is ready for review but not yet proven on a real project.
- **MAJOR**: a change that breaks existing projects or documents, such as a renamed marker key, a changed document layout, or changed or reused IDs.
- **MINOR**: a new mode, step, option or routing target that existing projects can ignore.
- **PATCH**: wording, examples and fixes that do not change behavior.
- Every change to a skill bumps its version and adds a line to the CHANGELOG. A kit release bumps the kit version and lists the skill versions it contains.

## References

[REFERENCES.md](REFERENCES.md) lists, for every skill, the legacy skills it was generalized from and the external projects it uses or was shaped by, with their licenses. Legacy skills are internal working material and are not published here.

## Contributing

Each skill lives in `kits/<sub-kit>/<skill>/SKILL.md`. Keep a skill self-contained in its folder. When a skill is added or changed:

1. Bump `metadata.version` in its frontmatter.
2. Update `kits/core/project-kit/references/registry.yml`, the catalog above (status, version, source, totals) and the table in the sub-kit's `README.md`.
3. Confirm or amend the skill's row in `kits/core/project-kit/references/skill-contracts.md`.
4. Add its sources to [REFERENCES.md](REFERENCES.md).
5. Add an entry to [CHANGELOG.md](CHANGELOG.md).

## License

MIT. See [LICENSE](LICENSE).
