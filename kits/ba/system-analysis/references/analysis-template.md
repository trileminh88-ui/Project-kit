# Analysis template

Reference for `system-analysis`. Files under `paths.requirements` + `analysis/`.

## Files

| File | Content | Create when |
|---|---|---|
| `README.md` | Index: areas, state, next free number, sources used | Always |
| `as-is.md` | Current process, systems, problems, diagrams | The area applies |
| `gaps.md` | Scope compared with the as-is | The area applies |
| `permissions.md` | Roles and permission matrix | The area applies |
| `data.md` | Entities, quality, retention, reports, migration | The area applies |
| `integrations.md` | Connections to other systems | The area applies |

For a small feature, put the areas as sections into one `<feature>.md` and list it in the index.

## Items

- IDs are `SA-01`, `SA-02`, ... in one sequence across all files. The index holds the next free number.
- Every table ends with the columns `Status | Evidence | Confirmed by`.
- `Evidence`: kind and location, for example `Documented: CTX-09.4, section 2`, `Told: <name>, YYYY-MM-DD, transcript 00:12:30`, `Observed: booking screen, YYYY-MM-DD`. A new document is registered in CTX-09 through `project-context`; until then cite its title and date.
- `Confirmed by`: `PM <name>, <date>; PO <name>, <date>; Tech <name>, <date>`, or `pending` for each one still needed, `Escalated to <name>, <date>`, `Client to confirm, <date>`.

## Index

```markdown
# System analysis: <project name>

Next free number: SA-xx

| Area | File | Applies | Reason | Items | Pending | Approval |
|---|---|---|---|---|---|---|
```

## Tables

**as-is.md**

- Process: `ID | Step | Actor | What happens | System or tool | Data used or produced | Rule or exception | ...`
- Systems: `ID | System | Purpose | Business owner | Technical owner | Used by | Stays / replaced / unknown | ...`
- Problems: `ID | Problem | Effect | At step | How often | ...`

**gaps.md**

- `ID | Scope item (CTX-02.x) | Today (SA) | Needed | Type (New / Change / Keep / Retire) | Options | Decision | ...`
- Current functions without a scope item: `ID | Current function (SA) | Keep / Change / Retire / Open | Decided by | ...`

Options are `a`, `b`, `c` with one consequence each. `Decision` stays `Pending` until the person who may decide did, and then names the option, the person and the date.

**permissions.md**

- Roles: `ID | Role | Who holds it today | Internal / client staff / end user / system | Grants the role | ...`
- Matrix: `ID | Action or data | <one column per role> | Condition | ...`. Cells: `Yes`, `No`, `Own` (own records), `Unit` (own branch, team or department), `Approve`, `?` (not known, needs a question). Never leave a cell empty.

**data.md**

- Entities: `ID | Entity | Meaning | Source of truth | Owner | Sensitivity | Volume | Retention | ...`
- Quality: `ID | Entity | Finding | Effect | Who corrects it | ...`
- Migration (only when in scope): `ID | Entity | From | What moves | Mapping or transformation | Check after migration | Cut-over | ...`
- Reports: `ID | Report | Used by, for which decision | Data | Frequency | Keep / Change / Retire | ...`

**integrations.md**

- `ID | System | Purpose | Owner and contact role | Direction | Trigger or frequency | Data (SA) | Method and format | Access method (no secrets) | Volume and limits | When it fails | Test environment | Needed by, provided by | ...`

## Insights

Each file may end with `## Insights` (`ID | Insight | Basis | Concerns | Limits | Decision`), headed "Not evidence. Nothing here is agreed." Continue the `INS` numbers of the context document and of the other analysis files.

## Diagrams

Mermaid, derived from the tables and redrawn when they change. Use the IDs in the labels. Mark what is not confirmed with `(open)`.

- System context (`flowchart`): users, the system in scope, other systems, and what is exchanged.
- As-is process (`flowchart` with one `subgraph` per actor, or `sequenceDiagram`). When `flow-diagram` is installed, let it draw.

## Approval

Each file starts with `Approval: Proposed` or `Approval: Approved by <name>, YYYY-MM-DD`. The event uses `section: requirements#analysis/<file>`. The checksum covers the file without the approval line, the `## Insights` section, blank lines and trailing spaces: first 12 hex characters of its sha256.

```bash
awk '
  /^## /       { on = ($0 != "## Insights") }
  NR == 1      { on = 1 }
  !on          { next }
  /^Approval:/ { next }
  { sub(/[ \t\r]+$/, "") } NF { print }
' docs/requirements/analysis/gaps.md | sha256sum | cut -c1-12   # macOS: shasum -a 256
```

The index has no approval. Without a shell, leave the checksum empty.
