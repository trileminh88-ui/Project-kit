# Changelog

All notable changes to the kit. The kit version is in [VERSION](VERSION); each skill's own version is in `metadata.version` in its `SKILL.md` frontmatter. See "Versioning" in the [README](README.md#versioning).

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
