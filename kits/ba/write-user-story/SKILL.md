---
name: "write-user-story"
description: "Write, refine or review English user stories and acceptance criteria. Use for a full user story document, only the AC section, client-facing UAT acceptance items, or a US/AC review."
metadata:
  version: "1.1.1"
---

# Write User Story

## 1. Pick the mode

| Request | Mode | Output |
|---|---|---|
| Write or refine a user story | Full US | All sections in section 4 |
| Write or refine AC only | AC only | Only the requested AC groups, following sections 5-7. Leave the rest of the story untouched |
| Review a US or AC | Review | Findings with severity, location and suggested fix. Do not edit until the user asks |

If the mode is unclear, ask one short question.

## 2. Sources and guardrails

- Read the parent requirements, relevant sibling stories, confirmed decisions and referenced business sources (user story, sheet, test cases, etc. as provided) before writing.
- Preserve existing IDs, frontmatter, parent links and source traceability. Preserve earlier versions when a new revision is requested.
- Derive roles, device scope, permissions and business behavior from the current project's sources. Do not import defaults from other projects.
- Never invent requirements, permission codes, UI links or references. Mark unresolved requirements `[TBD — confirm with PO]`, flag conflicting sources, and distinguish proposals from confirmed behavior.
- Assess independence and one-sprint size. Report blockers or propose decomposition without silently changing scope.
- **In a kit project** (a `.project-kit.yml` marker with `type: software-development` exists in the folder or a parent): read the marker first. Take folders from its `paths` (stories in `paths.requirements`, under `stories/` by default), use `doc_language`, and check the parent epic or PRD approval in the state log (`paths.state_log`). Write story files only when the PRD and its breakdown are approved, and the epic when there is one, with their text unchanged since. Otherwise say what is missing and who approves it; on request, sketch the story in the conversation, marked `Sketch, not approved`, without a file, a `US` number or a work item. A story is `draft` until the RACI `A` for US/AC approves its text and AC: then record one `approval` event (`section: requirements#US-xx`, checksum: first 12 hex characters of the sha256 of the story without frontmatter, approval line, blank lines and trailing spaces) and only then offer it to development and QA. Give each story a `US-xx` ID and name its parent `EP-xx` or `REQ-xx`, so that `/project-kit trace` can link it. Write only story files; return risks, decisions, open questions and glossary terms in a handoff block (`Wrote`, `Status`, `For RAID`, `For open questions`, `Next`) instead of editing other kit documents. Without a marker, ignore this rule.

## 3. Writing style

- English unless the user requests another language.
- Active voice, plain language, concrete observable outcomes. No filler such as "in order to" or "the ability to". No vague results such as "works correctly".
- One rule per bullet or definition row. Explain each requirement fully once.

## 4. Full US structure

1. **Business Goal**: one or two sentences, each at most 30 words, on the problem and value.
2. **User Story**: `As a [role], I want to [action] so that [benefit].`
3. **Preconditions**: state that must be true before the flow starts.
4. **Role & Permission**: which roles can perform which actions, with permission codes from sources.
5. **Acceptance Criteria**: see sections 5-7.
6. **Dependencies**: blocking dependencies only. Otherwise write `No blocking dependencies`.
7. **Out of Scope**: related behavior deliberately excluded from this story.
8. **Default Role**: roles that receive this permission by default on release, without manual assignment.
9. **Release Note**: one sentence describing user value.
10. **Non-Functional Requirements**: confirmed, applicable NFRs only.
11. **References**: source links.

Do not add document-wide Business Rules, UI Spec or Modulization sections.

## 5. Acceptance criteria

- Group IDs: `AC-01`, `AC-02`. Item IDs: `AC-01.1`, `AC-01.2`. Keep existing IDs stable and never reuse a deleted ID.
- Each item is a checkbox: `- [ ] AC-01.1 [Trigger/condition] → [observable result]`, at most 15 words excluding the ID. Split compound statements without losing conditions.
- ACs state outcomes. Supporting Rules under the owning group define formulas, eligibility, data boundaries, exceptions and authoritative sources. Never repeat a rule in both. Omit Rules when unnecessary. Use tables for structured definitions, bullets for simple constraints.
- Do not add default claims that viewing, browsing, returning or closing leaves data unchanged. Specify data effects only when meaningful.
- Reference established shared behavior for navigation, sorting, pagination, search or column toggles. Specify it only when the feature differs.

Example, only when supported by sources:

```
### AC-01 Member score board
- [ ] AC-01.1 Board loads → display each eligible member's score in the matching percentage group.

Rules
- Score = Completed assigned workouts ÷ Assigned workouts × 100
- Zero assigned workouts: [TBD — confirm with PO]
```

## 6. UI Spec

Place under the owning AC group when applicable:

`# | Field | Required | Control | Data Type | Max Length | Values / Options | Example Value | Business Rule`

- Max Length: `TBD by dev` when unknown, `N/A` when inapplicable.
- Example Value: use the source value if available. Otherwise an illustrative value prefixed with `e.g.`; it is not a requirement.
- Backend-only work: write `N/A — Backend only` instead of the table.
- Reference an owning rule instead of repeating its logic.

## 7. Coverage check

For each AC group, check whether the sources define:

- Success path
- Validation failure
- Empty / no-data state
- System or integration error
- Unauthorized role or missing permission
- Boundary values (zero, min, max, duplicates)

Write ACs for defined cases. Flag applicable but undefined cases as open questions. Skip cases that do not apply.

## 8. Writing into a file, sheet or tool

Applies when the user wants the output filled in somewhere instead of returned in chat.

- Take the destination (file, sheet, column, cells, section) from the request. If it is not specified, ask where to fill it in. Do not assume a column or layout.
- The destination may already contain content. Overwrite it only when it is within the range the user asked to update; report anything else before touching it.
- For client-facing output such as UAT, keep `[TBD]` markers, internal notes and source conflicts out of the destination. Report them to the user separately.
- After writing, verify location, content and formatting, then report what was updated.

## 9. Before delivery

Check source coverage, story boundaries, AC IDs and word limits, coverage gaps, duplicated rules, permissions, source links and UI Max Length. List open questions at the end of the reply. In a kit project, end with the handoff block of the kit contracts. When the next step belongs to another person, offer `/project-kit handoff`: it creates or finds the next work item in the tracker and assigns it; the reply alone does not notify anyone.
