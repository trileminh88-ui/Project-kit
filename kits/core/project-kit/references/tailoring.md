# Tailoring

Reference for `project-kit`. How an organization or a project adds something the registry does not have (a private sub-kit, an extra skill, an extra document) without changing the common structure. Read it when a request needs a skill, role or document type that is not in `references/registry.yml`.

## Principle

Tailoring **adds beside** the kit; it never **changes** the kit. Every project still has the same marker keys, layout, ID prefixes, gates, contracts and guardrails, so any member, agent or receiving team can read any project. An extension that needs to change one of those is not tailoring: it is a proposal to change the kit, made by pull request to the kit repository.

## Step 1. Analyze

Before anything is built, write a short tailoring analysis and record it as a `DEC` in the RAID log (Proposed until approved):

1. **Need**: what the team must produce or check, for whom, and in which phase.
2. **Coverage**: which kit skills, templates or companions already cover part of it. Name the gap that remains.
3. **Option**: the lightest option in step 2 that closes the gap, and why the lighter ones do not.
4. **Impact**: the kit documents the extension reads, what it writes, and confirmation that it changes none of the items under "Fixed" below.
5. **Owner and lifetime**: who maintains it, and whether it should later be proposed to the registry for every project.

Approvers: a config owner of the project and, for an organization-wide extension, the owner of the organization's kit registry.

## Step 2. Choose the lightest option

| Option | Use when | How |
|---|---|---|
| 1. Configure | The kit does it, but folders, language or tool differ | Marker `paths`, `doc_language`, `tools`, `management` |
| 2. Companion | An existing skill outside the kit has the capability | Record it in `optional_skills`; the kit calls it for that capability only (`project-kit` section 5) |
| 3. Extension | A new kind of work or document the kit does not have | An extension sub-kit, below |
| 4. Kit change | The need would change a fixed item, or every project needs it | Pull request to the kit repository, reviewed like any skill |

## Step 3. Build an extension (option 3)

An extension is a sub-kit with the prefix `x-` (for example `x-compliance`). It lives outside the common structure:

| Item | Extension rule |
|---|---|
| Skills | Named `x-<name>-<skill>`; each is a normal skill folder with a `SKILL.md` that follows the rules in `references/skill-contracts.md` |
| Where it is defined | Organization-wide: in the organization's fork or companion repository of the kit, under `extensions/<x-name>/`, with its own README listing skills, owner and version. Project-only: listed in the project's marker |
| Writes | Only under `docs/extensions/<x-name>/` (or a path the config owner sets in the marker `extensions` entry). Never in kit folders |
| IDs | Its own prefix starting with `X` (for example `XCMP-01`). Kit ID prefixes are never reused |
| Reads | Any kit document, read-only. It refers to kit items by their IDs |
| Hands off | Through the handoff block. Items for RAID, open questions or requirements go to the owning kit skill |
| Gates | It may add checks to verify as **Info** only. It cannot add, remove or change gate criteria |
| Agents | Optional `x-<name>` agent with a write-scope hook limited to its folder |

Record it in the marker (configuration key, config owners only):

```yaml
extensions:
  - name: x-compliance
    skills: [x-compliance-checklist]
    source: "organization kit fork, extensions/x-compliance"   # where the skills come from
    writes: docs/extensions/x-compliance/
    id_prefix: XCMP
    owner: ""                       # person from people
    decision: DEC-07                # the tailoring analysis in RAID
```

## Fixed: what tailoring never changes

Marker keys and their meaning, the layout folders of kit sub-kits, kit ID prefixes, lifecycle gates and their criteria, kit skill contracts, the state log format, the evidence statuses and the guardrails in `project-kit` section 3. A project that needs one of these changed asks for a kit change (option 4).

## Verify and promotion

- Verify checks every extension: it is in the marker with an approved `decision`, it wrote only under its `writes` path, it uses its own ID prefix, and no fixed item was changed (Warning for each breach).
- An extension used by several projects is a candidate for the registry. Promotion is a kit change: the extension is reviewed, renamed without the `x-` prefix, given a wave and status, and its documents get a migration note.
