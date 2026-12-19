# Project Kit

A set of Claude skills for running software delivery in a shared Git repository: project setup and context, business analysis, QA, governance, development, DevOps and release.

The kit is built in waves. Only the skills marked **Ready** in the catalog below are in this repository today. The rest are planned and will be added to their sub-kit folders as they are finished.

## How it works

- `project-kit` is the entry point. `/project-kit init` creates a `.project-kit.yml` marker, the repository layout (`docs/context`, `docs/requirements`, `docs/qa`, ...) and the first project documents, then routes each request to the right kit skill.
- Skills are grouped into **sub-kits** by domain. Each team member installs `core` plus the sub-kits for their roles, and everyone works in the same Git repository.
- The kit is silent where there is no marker. A personal folder or a code repository that was never initialized is left alone.
- Nothing is pushed, sent to a client or written to an external tracker without the user's confirmation.

## Repository layout

```text
kits/
  core/        project-kit, project-context
  ba/          write-user-story, prd-writer, epic-writer, ...
  governance/  raid-log, raci, cr-assessment
  qa/          qa-strategy, qa-test-design, qa-execute, qa-uat, qa-report
  design/      product-ui-spec, prototype
  release/     release-dashboard, release-note, tracker-migration
  devops/      cicd-pipeline
  dev/         dev-plan, dev-review
install.sh     copies sub-kits or single skills into a Claude Code skills folder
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

| Sub-kit | Skill | Purpose | Use without core | Status |
|---|---|---|---|---|
| core | `project-kit` | Init, update, plan, index, verify and route the kit | n/a (this is core) | **Ready** |
| core | `project-context` | Load BD handover, business case, contract/SOW, stakeholders | Needs core | Planned |
| ba | `write-user-story` | User stories and acceptance criteria: full story, AC only, UAT items, review | **Standalone** | **Ready** |
| ba | `system-analysis` | As-is, gap analysis, permission/data/integration checklists | Needs core | Planned |
| ba | `prd-writer` | Product requirements document | Standalone | Planned |
| ba | `epic-writer` | Epics between PRD and user stories | Standalone | Planned |
| ba | `flow-diagram` | Business and swimlane flows | Standalone | Planned |
| ba | `glossary-builder` | Project and business glossary | Standalone | Planned |
| governance | `raid-log` | Risks, assumptions, issues, decisions | Needs core | Planned |
| governance | `raci` | RACI matrix, flags missing or duplicate A | Needs core | Planned |
| governance | `cr-assessment` | Change request scope, impact, effort, timeline | Needs core | Planned |
| qa | `qa-strategy` | Test strategy, depth by risk | Needs core | Planned |
| qa | `qa-test-design` | Test cases and traceability by AC ID | Standalone | Planned |
| qa | `qa-execute` | Bugs, retest, regression | Needs core | Planned |
| qa | `qa-uat` | Client UAT sheet and sign-off | Standalone | Planned |
| qa | `qa-report` | Coverage, known issues, go/no-go | Needs core | Planned |
| design | `product-ui-spec` | UI specification from user stories | Standalone | Planned |
| design | `prototype` | Clickable prototype | Standalone | Planned |
| release | `release-dashboard` | Release and sprint dashboard from your tracker | Needs core | Planned |
| release | `release-note` | Release notes | Standalone | Planned |
| release | `tracker-migration` | Move items between trackers | Standalone | Planned |
| devops | `cicd-pipeline` | CI/CD pipeline for the project's CI system and environments | Needs core | Planned |
| dev | `dev-plan` | Approved US/AC to engineering tasks tagged with AC IDs | Needs core | Planned |
| dev | `dev-review` | Code review plus AC coverage and Definition of Done | Needs core | Planned |

"Use without core" for planned skills is the intended design and may change when the skill is built.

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

## Conventions

- Skill content, user stories and acceptance criteria are written in English.
- Acceptance criteria use stable IDs (`AC-01`, `AC-01.1`) that trace to test cases, in the form `- [ ] AC-01.1 [Trigger/condition] → [observable result]`.
- Skills never hardcode a project name, project ID, tracker or machine path. These come from the project marker or are asked at run time.

## Contributing

Each skill lives in `kits/<sub-kit>/<skill>/SKILL.md`. Keep a skill self-contained in its folder, and update the catalog above when a skill is added or its status changes.

## License

MIT. See [LICENSE](LICENSE).
