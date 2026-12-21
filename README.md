# Project Kit

A set of Claude skills for running software delivery in a shared Git repository: project setup and context, business analysis, QA, governance, development, DevOps and release.

The kit is built in waves. Only the skills marked **Ready** in the catalog below are in this repository today. The rest are planned and will be added to their sub-kit folders as they are finished.

## Status

**Kit version 0.1.1** (see [CHANGELOG](CHANGELOG.md)). Pre-1.0: the marker format and skill outputs may still change between minor versions.

| Item | State |
|---|---|
| Architecture, repository layout, marker format | Agreed |
| Wave 1 | In progress: `project-kit` 0.8.0 and `write-user-story` 1.0.0 are ready; the other wave 1 skills are not started |
| Waves 2 to 6 | Not started. Design and dev companions are documented (linked, not copied) |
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

Open items: where teams keep test cases and bugs (until chosen, QA output is a plain table), and which real project runs the wave 1 test.

## How it works

- `project-kit` is the entry point. `/project-kit init` creates a `.project-kit.yml` marker, the repository layout (`docs/context`, `docs/requirements`, `docs/qa`, ...) and the first project documents, then routes each request to the right kit skill.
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
install.sh     copies sub-kits or single skills into a Claude Code skills folder
VERSION        kit version
CHANGELOG.md   kit and skill version history
REFERENCES.md  sources of each skill
```

Each skill is a self-contained folder with one `SKILL.md`.

## Install

### Claude Code

Clone the repository, then install what you need:

```bash
git clone <this-repo-url> project-kit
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
git clone <this-repo-url> ~/project-kit
~/project-kit/install.sh --global --link core ba   # once
cd ~/project-kit && git pull                       # whenever the kit changes
```

New skills added to a sub-kit after you installed it are not linked automatically: run the same `install.sh --link` command again after a pull that adds skills (the CHANGELOG lists them). Without `--link`, skills are copied, and you rerun `install.sh` after each pull.

### Claude apps (claude.ai, desktop)

Zip a skill folder (the folder containing `SKILL.md`) and upload it under Settings > Capabilities > Skills.

### Install by role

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

## Using a sub-kit or a single skill on its own

Every skill is an independent folder, so you can install one sub-kit or one skill without the rest.

- **Standalone** skills run without `/project-kit init`. When a `.project-kit.yml` marker exists they read it for context, paths and approvals; without it they ask for what they need.
- **Needs core** skills depend on the marker and the documents that `project-kit` creates. Install `core` and run `/project-kit init` first.

## Catalog

### Kit skills

Rows follow the roadmap order. "Wave" is the roadmap wave that builds the skill; some skills sit in one sub-kit but are built in another wave (for example `flow-diagram` is in `ba` but built in wave 5).

| Wave | Sub-kit | Skill | Purpose | Use without core | Status | Version | Based on |
|---|---|---|---|---|---|---|---|
| 1 | core | `project-kit` | Init, update, plan, index, verify and route the kit | n/a (this is core) | **Ready** | 0.8.0 | New |
| 1 | core | `project-context` | Load BD handover, business case, contract/SOW, stakeholders | Needs core | Planned | - | New |
| 1 | ba | `system-analysis` | As-is, gap analysis, permission/data/integration checklists | Needs core | Planned | - | New |
| 1 | ba | `prd-writer` | Product requirements document | Standalone | Planned | - | Legacy `prd-spec-writer` |
| 1 | ba | `epic-writer` | Epics between PRD and user stories | Standalone | Planned | - | Rewritten from legacy `epic-spec-writer` |
| 1 | ba | `write-user-story` | User stories and acceptance criteria: full story, AC only, UAT items, review | **Standalone** | **Ready** (1.0.0); 2.0.0 planned | 1.0.0 | 4 legacy US/AC skills |
| 2 | governance | `raid-log` | Risks, assumptions, issues, decisions | Needs core | Planned | - | New, refs `addyosmani/agent-skills` (ADRs) |
| 2 | governance | `raci` | RACI matrix, flags missing or duplicate A | Needs core | Planned | - | New |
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

"Use without core" for planned skills is the intended design and may change when the skill is built. "Based on" is the short form; [REFERENCES.md](REFERENCES.md) lists every source and what was kept from it.

Totals: 2 of 24 skills ready, 22 planned.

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

GOVERNANCE  RAID, RACI, change requests (alongside every stage)
```

Small features may skip the Epic step (PRD to user story).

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
2. Update the catalog above (status, version, source, totals) and the table in the sub-kit's `README.md`.
3. Add its sources to [REFERENCES.md](REFERENCES.md).
4. Add an entry to [CHANGELOG.md](CHANGELOG.md).

## License

MIT. See [LICENSE](LICENSE).
