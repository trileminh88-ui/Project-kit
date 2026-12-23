# Work types

Reference for `project-kit` and every skill that reads the marker. `project.work_type` says for whom the product is built. The documents, IDs, statuses, gates and skills are the same for both values; this file lists what differs.

| Value | Meaning |
|---|---|
| `client` | Outsource product: built for a client under a contract |
| `internal` | In-house product (R&D): built for the own organization or its own market, including internal tools |

## Rules

1. Read the value from the marker. When it is missing, ask; never derive it from the documents.
2. The table gives starting points to propose, not facts. The RACI, the contract and the approved context of the project win. A person, date, measure or budget that no source states is `Open`.
3. Where a kit document or skill says "the client" approves, answers or signs, read it for `internal` as the person who holds the RACI `A` for that activity. Drafted questions go to that person, and the same rule applies: discussed is not approved.
4. When an internal product also has a paying launch customer, or a contract covers only a part, keep one value for the project and record the exception in CTX-05. Work under that contract follows the `client` column.
5. Changing the value later is a configuration change (config owners only). Show which approvals, RACI rows and sections it affects before writing.

## What differs

| Topic | `client` | `internal` |
|---|---|---|
| Scope approver to propose (RACI `A`) | The PM, or the client where the contract says so | The PO or the head of product |
| CTX-05 Commercial basis | Contract or SOW, change request process, acceptance terms | Business case, objectives (OKRs), success metrics, budget. Summary and location only |
| Early phase (`discovery`) | Presale documents and handover, promised versus contracted | Product discovery and validation: problem, users, evidence of the need. Companion `design-skills:ux-research` when installed. Results are sources like any other |
| Change of approved scope | `cr-assessment` with the commercial impact, signed as the contract requires | Light `cr-assessment`: impact on roadmap, objectives and running work. The decision is a `DEC` in the RAID log; no commercial part |
| Delivery plan | Anchored to the contract dates in CTX-04 and `schedule.contract_dates` | Roadmap by quarter or Now / Next / Later, or a release train. `contract_dates` stays empty unless rule 4 applies. A release without a date says `Later`, never an invented date |
| Acceptance | UAT and written sign-off by the `client-approver` | Internal acceptance by the PO, then a beta or a feature flag when the team uses one, and the success metrics measured after the release |
| Confidential | Contract, prices, client data | Unreleased roadmap, intellectual property, budget, user data |
| Roles | `client-approver` is needed | No `client-approver`. An internal sponsor is an optional reference in CTX-03 |

Gates G1 to G5 keep their criteria. For `internal`, the roadmap still needs DEL-01 and DEL-02 approved for G1 with at least the next release dated or bounded by a period, and G3 uses the PO's acceptance.

## Used by

| Skill | For |
|---|---|
| `project-kit` | Init questions, RACI proposal, plan, verify |
| `project-context` | Content of CTX-05, who answers open questions |
| `prd-writer` | Who checks and approves scope, who changes it, source of the goals |
| `cr-assessment`, `qa-uat` (planned) | Full or light assessment; client sign-off or internal acceptance |
