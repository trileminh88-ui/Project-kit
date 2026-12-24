# dev sub-kit

Kit skills that connect approved user stories and acceptance criteria to engineering work, plus the external engineering skills that this sub-kit uses when they are installed.

| Skill | Status | Notes |
|---|---|---|
| `dev-plan` | Planned (wave 3) | Approved US/AC to engineering tasks in vertical slices, each tagged with AC IDs, written to `paths.dev_tasks` |
| `dev-review` | Planned (wave 3) | Five-axis code review plus AC coverage and the Definition of Done (DEL-01); hands off to QA |

## External engineering skills (companion)

The main companion is **Agent Skills** by Addy Osmani: [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) (MIT). Lifecycle overview: [skills.addy.ie/lifecycle](https://skills.addy.ie/lifecycle/).

This repository does **not** copy it. It is large and changes often. Install it from its own repository with the steps below. The kit works without it: a kit skill matches an installed companion by capability (see `project-kit`, "Companion skills"), and a missing companion is reported as Info only. The Claude built-ins `code-review`, `simplify` and `security-review` cover the review capability when Agent Skills is not installed.

Install steps and the skill list below were checked on 2026-12-21 against the upstream README (26 skills, 10 commands, 5 personas). The upstream README is authoritative; if a command below fails, follow the upstream link.

### Install

```sh
# Any agent, via the skills CLI (Claude Code, Cursor, Codex, Copilot and others)
npx skills add addyosmani/agent-skills --list     # browse first
npx skills add addyosmani/agent-skills            # all 26 skills
npx skills add addyosmani/agent-skills --skill code-review-and-quality   # one skill
```

Claude Code plugin (adds the slash commands and personas too):

```
/plugin marketplace add addyosmani/agent-skills
/plugin install agent-skills@addy-agent-skills
```

If the marketplace step fails with an SSH error, use the HTTPS URL `https://github.com/addyosmani/agent-skills.git` in the first command. Setup for Gemini CLI, Codex, Cursor, Windsurf, OpenCode, Copilot and others is in the upstream README.

A kit project only needs the skills marked **Use** below. Installing the whole pack is fine; the rules in "Kit rules" keep the conflicting ones out of kit work.

### How each Agent Skills skill fits the kit

Lifecycle phases follow the upstream site: Define, Plan, Build, Verify, Review, Ship.

- **Use**: companion for the `dev` sub-kit. Kit skills call it for its capability.
- **Reference**: shaped a kit skill or rule, or will shape a planned one. Not routed inside kit projects.
- **Not in kit projects**: overlaps with a kit skill and writes its own requirement, task or constraint files.

| Phase | Skill | In the kit | Why |
|---|---|---|---|
| Meta | `using-agent-skills` | Not in kit projects | Router. `project-kit` routes work inside a kit project |
| Define | `interview-me` | Not in kit projects | Requirements come from the `ba` sub-kit |
| Define | `idea-refine` | Not in kit projects | Same as above |
| Define | `spec-driven-development` | Not in kit projects | Writes `SPEC.md`; requirements stay in `paths.requirements` |
| Define | `constraint-driven-development` | Reference | Writes `CONSTRAINTS.md`. In a kit project the quality bar is the Definition of Done in the delivery plan (DEL-01) |
| Plan | `planning-and-task-breakdown` | Reference | Writes `tasks/`. `dev-plan` does this from approved US/AC into `paths.dev_tasks` |
| Build | `incremental-implementation` | Use | Thin vertical slices, one task from `dev-plan` at a time |
| Build | `test-driven-development` | Use | Red-green-refactor while building a task |
| Build | `context-engineering` | Use | Rules files and context packing for the coding agent |
| Build | `source-driven-development` | Use | Framework decisions checked against official docs |
| Build | `doubt-driven-development` | Use | Adversarial check for high-stakes or unfamiliar changes |
| Build | `frontend-ui-engineering` | Use | UI build. The project's design system and `design` sub-kit output win |
| Build | `api-and-interface-design` | Use | API and module boundary design |
| Verify | `browser-testing-with-devtools` | Use | Runtime checks in the browser while building |
| Verify | `debugging-and-error-recovery` | Use | Reproduce, localize, reduce, fix, guard |
| Review | `code-review-and-quality` | Use | Five-axis review inside `dev-review` |
| Review | `code-simplification` | Use | Same capability as the built-in `simplify` |
| Review | `security-and-hardening` | Use | Same capability as the built-in `security-review` |
| Review | `performance-optimization` | Use | When the requirements set performance targets |
| Review | `accessibility-engineering` | Use | WCAG 2.2 AA audit. Accessibility AC from the requirements win |
| Ship | `git-workflow-and-versioning` | Use | Commits and branches, within the project's `branching` settings in the marker |
| Ship | `observability-and-instrumentation` | Use | Logging, metrics and tracing as code is built |
| Ship | `deprecation-and-migration` | Use | Removing or migrating code |
| Ship | `documentation-and-adrs` | Use, Reference | API and inline docs: Use. ADRs: reference for `raid-log` (governance), which keeps the decision record |
| Ship | `ci-cd-and-automation` | Reference | For the planned `cicd-pipeline` (devops, wave 6) |
| Ship | `shipping-and-launch` | Reference | For the planned release skills (wave 6) |

Personas (Claude Code plugin): `code-reviewer`, `security-auditor`, `web-performance-auditor` and `accessibility-auditor` are optional reviewers for `dev-review`. `test-engineer` is reference material for the `qa` sub-kit (wave 4).

Reference checklists: `definition-of-done.md` is reference for DEL-01. The security, performance, accessibility and observability checklists are used through the skills above.

### Commands inside a kit project

| Command | In a kit project |
|---|---|
| `/build` (one task), `/test`, `/code-simplify`, `/webperf`, `/a11y` | Fine to use on a task from `dev-plan` |
| `/agent-skills:review` | Fine; `dev-review` adds AC coverage and the Definition of Done on top. Plain `/review` is the Claude Code built-in |
| `/spec`, `/plan`, `/build auto`, `/constraints` | Do not use. They write `SPEC.md`, `tasks/` or `CONSTRAINTS.md`, which conflict with `paths.requirements`, `paths.dev_tasks` and DEL-01 |
| `/ship` | Optional until the release sub-kit exists (wave 6). Kit release gates and approvals win |

## Kit rules

Kit rules win over companions inside a kit project:

- Requirements stay in `paths.requirements`; engineering tasks come from `dev-plan` and live in `paths.dev_tasks` (or the tracker).
- Every task and review traces to AC IDs. A missing or changed requirement goes to `cr-assessment`, not into code.
- The Definition of Done is the one in the delivery plan (DEL-01). Review findings use the QA bug severity scale.
- Accessibility, product requirements and the project's existing design system override any companion's defaults.

## Vendoring policy

Nothing from Agent Skills is vendored here today. If a file is ever copied into this repository, keep its MIT `LICENSE` next to it, credit the author, pin the upstream commit, and list it in [REFERENCES.md](../../REFERENCES.md).
