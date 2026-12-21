# design sub-kit

Kit skills for UI specification and prototyping, plus the external design skills that this sub-kit uses when they are installed.

| Skill | Status | Notes |
|---|---|---|
| `product-ui-spec` | Planned (wave 4) | UI specification from user stories |
| `prototype` | Planned (wave 4) | Clickable prototype |

## External design skills (companions)

This repository does **not** copy these projects. They are large, they change often, and parts of them are under licenses that need attribution. Install them from their own repositories with the links below. The kit works without them: a kit skill matches an installed companion by capability (see `project-kit`, "Companion skills"), and a missing companion is reported as Info only.

Install steps below were checked on 2026-12-21. The upstream README is authoritative; if a command below fails, follow the upstream link.

| Companion | Upstream | License | Capability in the kit |
|---|---|---|---|
| `design-master-full` (Design Master) | [landie3310-bot/Design-master](https://github.com/landie3310-bot/Design-master) | Orchestrator: MIT. Bundled collections: each keeps its own license (MIT, Apache-2.0, CC-BY-4.0) | Design system, tokens, UI build, motion, data viz, platform guidelines, UX writing |
| `no-slop-ui` | [LeoStehlik/no-slop-ui](https://github.com/LeoStehlik/no-slop-ui) | MIT | UI quality review and restraint rules for dashboards, forms and tables |
| `unslop` | [heydamir/unslop](https://github.com/heydamir/unslop) | CC-BY-4.0 (attribution required) | De-slop pass on an existing screen. Also bundled inside Design Master as route R4 |

### Design Master (`design-master-full`)

One orchestrator skill over about 30 curated design skill collections from other authors (300+ skills). Releases: [github.com/landie3310-bot/Design-master/releases](https://github.com/landie3310-bot/Design-master/releases). Needs Node.js 22+.

Install for Claude Code (v4.0.0 and later): keep the checkout **outside** the skills folder, then generate one skill entry that points to it.

```sh
git clone --depth 1 --branch v4.0.0 https://github.com/landie3310-bot/Design-master.git ~/tools/Design-master
cd ~/tools/Design-master
node scripts/dm.mjs doctor
node scripts/entry.mjs ~/.claude/skills/design-master-full
```

Run `node scripts/entry.mjs ~/.claude/skills/design-master-full --refresh` after moving or updating the checkout. A Lite ZIP (no bundled media) and a Full ZIP are attached to each release; see "Installation and compatibility" in the upstream README for Codex, Cursor, Windsurf, Gemini CLI and Copilot.

Licenses: [`LICENSE`](https://github.com/landie3310-bot/Design-master/blob/main/LICENSE) covers the orchestrator only. Each collection under `sources/` keeps its upstream license; the list with pinned commits is in [`SOURCES.lock.md`](https://github.com/landie3310-bot/Design-master/blob/main/SOURCES.lock.md). If you redistribute any collection, keep its `LICENSE` file and credit its author.

### no-slop-ui

A single rule set and review checklist that blocks generic AI visual patterns (glassmorphism, decorative gradients, fake KPI grids, eyebrow labels, bouncy hovers). Site: [no-slop-ui.dev](https://no-slop-ui.dev/).

```sh
# Claude Code, Codex and other agents via skills.sh (Node.js 22.20+), run in the project
npx skills@1.10.1 add https://github.com/LeoStehlik/no-slop-ui --skill no-slop-ui
```

Or copy [`SKILL.md`](https://github.com/LeoStehlik/no-slop-ui/blob/master/SKILL.md) and [`references/`](https://github.com/LeoStehlik/no-slop-ui/tree/master/references) into `~/.claude/skills/no-slop-ui/`. Default branch is `master`.

### unslop

A redline-style pass that finds AI slop on an existing screen, sets a direction from the product and fixes it pass by pass. Install as a Claude Code plugin:

```sh
claude plugin install unslop --marketplace heydamir/unslop
# for the whole team in one project: add --scope project and commit .claude/settings.json
```

If Design Master is installed, its route R4 already uses the bundled copy; you do not need both. Created by Damir Sokolovsky ([@heydamir](https://github.com/heydamir)), CC BY 4.0.

## Which one to use

| Situation | Use |
|---|---|
| New screen, landing page, design system, tokens, motion, charts | Design Master |
| Review a screen your agent built before it ships | `no-slop-ui` checklist (PASS, REVISE or ESCALATE) |
| Clean up an existing AI-looking screen | `unslop` (or Design Master route R4) |
| Requirements, UI spec, prototype inside a kit project | Kit skills (`product-ui-spec`, `prototype`) first; they call a companion only for its capability |

Kit rules win over companions inside a kit project: requirement and task files stay in the kit paths, and accessibility, product requirements and the project's existing design system override taste rules from any companion.

## Vendoring policy

Nothing from these projects is vendored here today. If a companion file is ever copied into this repository, it must be under a permissive license (MIT, Apache-2.0, or CC-BY-4.0 with attribution), keep its `LICENSE` file next to it, credit the author, pin the upstream commit, and be listed in [REFERENCES.md](../../REFERENCES.md). Files without a license (for example `markj81/ux-writing`, which Design Master also excludes) are never copied.
