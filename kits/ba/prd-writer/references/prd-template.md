# PRD template

Reference for `prd-writer`. One file per PRD: `prd/PRD-xx-<short-name>.md`, plus the index `prd/README.md`.

Leave out a section that does not apply and say so in one line under Scope. Do not fill sections for completeness.

## PRD

```markdown
# PRD-xx: <capability>

Approval: Proposed
Breakdown: Proposed
Owner: <name of the PO or the person responsible>

## 1. Summary
Two or three sentences: who can do what after this, and why it matters.

## 2. Problem and outcome
| Topic | Description | Status | Source | Confirmed by |

## 3. Goals and measures
| Goal | Measure and how it is measured | Today | Target | By when | Status | Source | Confirmed by |

## 4. Scope
### In scope
| Item | Status | Source | Confirmed by |
### Out of scope
| Item | Reason or decision | Source |
### Platforms and devices
| Platform or device | Included / Excluded / Open | Source |

## 5. Actors and permissions
| Actor | Goal | May do | May not do | Status | Source | Confirmed by |

## 6. Definitions
| Term | Meaning | Source |

## 7. Requirements
| ID | Requirement | Type | Priority | Status | Source | Confirmed by |

## 8. States
| State | Meaning | Next states | Who or what changes it | Status | Source | Confirmed by |

## 9. Main flow
Mermaid diagram of the normal path.

## 10. Dependencies
| Dependency | On whom | Needed by | RAID ID | Source |

## 11. Open questions
| Question | Why it matters | Owner | Q ID | REQ |

## 12. Coverage
| Scope item or gap | REQ | Note |
### Constraint check
| CTX-07 item | Result (Covered / Not affected / Conflict / Open) | REQ or reason |

## 13. Proposed breakdown
| Proposed epic or story | Actor and goal | Trigger → outcome | REQ | Why separate | Depends on |

## Insights
Not evidence. Nothing here is agreed.
| ID | Insight | Basis | Concerns | Decision |

## References
Links for designers and developers. Not evidence and not part of the approval.
| Document | Type (design, technical, client, other) | Link or path in the repository |

## Change history
| Date | Change | Reason (CR, DEC) | By |
```

Notes:
- **Type**: `Functional`, `Rule`, `Permission`, `Data`, `Integration`, `Non-functional`, `Transition` (migration, training, parallel operation).
- **Priority** for the release in question: `Must`, `Should`, `Could`. Set by the PO; without a decision it is `Open`.
- **States** only when something has a lifecycle (for example an appointment). Capability level; the details belong to the stories.
- **Open questions** point to the kit's open questions when they exist there; do not keep a second status here.
- **Confirmed by**: `PM <name>, <date>; PO <name>, <date>; Tech <name>, <date>`, `pending` for each one still needed, `Escalated to <name>, <date>`, or `Client to confirm, <date>`. For `Inherited` items: `-`.
- **References**: link UI and technical documents, do not copy them. A document that a requirement relies on is also cited in its source column.

## Index

```markdown
# PRDs

Next free number: PRD-xx

| ID | Capability | Outcome | Scope items | Depends on | State (Listed / Draft / Approved / Withdrawn) | File |
|---|---|---|---|---|---|---|
```

## Approval events

- PRD: `section: requirements#PRD-xx`. Breakdown: `section: requirements#PRD-xx/breakdown`.
- The PRD checksum covers sections 1 to 10 without blank lines and trailing spaces: first 12 hex characters of the sha256. Open questions, coverage, breakdown, insights and history can change without a new approval. The breakdown checksum covers section 13.

```bash
awk -v from=1 -v to=10 '
  /^## /  { n = $2 + 0; on = (n >= from && n <= to) }
  !on     { next }
  { sub(/[ \t\r]+$/, "") } NF { print }
' docs/requirements/prd/PRD-01-example.md | sha256sum | cut -c1-12   # breakdown: from=13, to=13; macOS: shasum -a 256
```

Without a shell, leave the checksum empty.

## Optional: Obsidian

For a PO who reads the documents in a local vault. Off by default. Offer it once when the PO mentions Obsidian, and note the choice in the index (`Obsidian: on`), so that every PRD is written the same way.

- The PO opens the clone of the repository, or its documents folder, as the vault. The repository stays the only place where the PRD is kept; do not create a second copy in another vault. Suggest ignoring `.obsidian/` in Git.
- When on, add properties at the top of the PRD:

```yaml
---
id: PRD-xx
type: prd
owner: <PO>
related: ["<IDs of related documents>"]
---
```

- Do not put the approval state in the properties; it is in the PRD header and the state log.
- Relative Markdown links work in Obsidian and on Git hosts. Use `[[wikilinks]]` only if the PO asks for them, after saying that most Git hosts show them as plain text. Decide before approval: a changed link inside sections 1 to 10 changes the checksum.

## Client copy

A separate file or export for the client to read or approve. Contains sections 1 to 6, the requirements with ID, text and priority, the states, the flow, the dependencies on the client and the questions the client must answer. Leave out: status and confirmation columns, internal sources, insights, breakdown rationale, RAID links, internal questions, anything marked `Open` that is not a question to the client. Name the PRD version (date or commit). The PM sends it. The client's answer is registered as a source through `project-context`; only then does it change the PRD.
