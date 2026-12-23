# Project context: Clinic Booking (fictional sample)

## CTX-01 Overview

Approval: Proposed

| ID | Topic | Description | Status | Source | Confirmed by |
|---|---|---|---|---|---|
| CTX-01.1 | Problem | Reception staff take bookings by phone and record them in Excel, which causes double bookings | Proposed | CTX-09.1, "Khách hàng" | PM pending; PO pending |
| CTX-01.2 | Goal | The need is stated (online booking), the goal behind it is not | Open | CTX-09.1, "Nhu cầu" | PM pending; PO pending |
| CTX-01.3 | Client | A clinic with 4 branches | Proposed | CTX-09.1, "Khách hàng" | PM pending; PO pending |
| CTX-01.4 | Project type | Not stated whether online booking replaces phone and Excel or runs beside them | Open | Missing in CTX-09.1 to CTX-09.3 | PM pending; PO pending |
| CTX-01.5 | End users | Patients and reception staff | Proposed | CTX-09.2, clauses 3.1 and 3.2 | PM pending; PO pending |
| CTX-01.6 | Business value | Not stated: no success measure in any source | Open | Missing in CTX-09.1 to CTX-09.3 | PM pending; PO pending |

## CTX-02 Scope

Approval: Proposed

### In scope

| ID | Item | Status | Source | Confirmed by |
|---|---|---|---|---|
| CTX-02.1 | Patients book an appointment in a web application | Proposed | CTX-09.1, "Nhu cầu"; CTX-09.2, clause 3.1 | PM pending; PO pending |
| CTX-02.2 | Reception staff manage the schedules of all branches | Proposed | CTX-09.2, clause 3.2 | PM pending; PO pending |
| CTX-02.3 | Migration of existing appointment data from Excel | Proposed | CTX-09.2, clause 3.3 | PM pending; PO pending |

### Out of scope

| ID | Item | Status | Source | Confirmed by |
|---|---|---|---|---|
| CTX-02.4 | Mobile applications (see CTX-02.6) | Proposed | CTX-09.2, clause 3.4 | PM pending; PO pending |

### Deferred

| ID | Item | Status | Source | Confirmed by |
|---|---|---|---|---|
| CTX-02.5 | Client asked for online payment, "maybe phase 2"; not agreed | Open | CTX-09.3, Hoa | PM pending; PO pending |

### Undecided

| ID | Item | Status | Source | Confirmed by |
|---|---|---|---|---|
| CTX-02.6 | Conflict: mobile app requested in the handover, excluded in the signed SOW | Open | CTX-09.1, "Nhu cầu"; CTX-09.2, clause 3.4 | PM pending; PO pending |
| CTX-02.7 | SMS reminders promised by BD, not in the SOW | Open | CTX-09.1, "Nhu cầu" | PM pending; PO pending |
| CTX-02.8 | Training, documentation and support as deliverables are not mentioned | Open | Missing in CTX-09.1 to CTX-09.3 | PM pending; PO pending |

## CTX-03 Stakeholders

Approval: Proposed

| ID | Name | Organization | Project role | Decision rights | Status | Source | Confirmed by |
|---|---|---|---|---|---|---|---|
| CTX-03.1 | Hoa | client | Operations director | Main decision maker | Proposed | CTX-09.1, "Liên hệ" | PM pending |
| CTX-03.2 | Binh | client | IT | Signs UAT | Proposed | CTX-09.1, "Liên hệ"; CTX-09.3, Hoa | PM pending |
| CTX-03.3 | Tuan | internal | Project manager | Not stated | Proposed | CTX-09.3, attendees | PM pending |
| CTX-03.4 | Unknown | client | Sponsor, and who approves scope and change requests | Not stated: Hoa is "main decision maker", no source says this covers both | Open | CTX-09.1, "Liên hệ" | PM pending |

## CTX-04 Timeline and delivery

Approval: Proposed

| ID | Milestone or topic | Date | Fixed by | Status | Source | Confirmed by |
|---|---|---|---|---|---|---|
| CTX-04.1 | SOW signed | 2026-12-01 | contract | Proposed | CTX-09.2, title | PM pending |
| CTX-04.2 | Latest go-live: "no later than 12 weeks after signing" | 2027-02-23 (2026-12-01 + 84 days) | contract | Proposed | Calculated from CTX-09.2, clause 4.1 | PM pending |
| CTX-04.3 | Conflict: requested go-live is "before Tết" in the handover and 2027-01-29 at kickoff; the SOW allows until CTX-04.2 | To be decided | client | Open | CTX-09.1, "Nhu cầu"; CTX-09.3, Binh; CTX-09.2, clause 4.1 | PM pending |
| CTX-04.4 | UAT duration | 10 working days | contract | Proposed | CTX-09.2, clause 4.2 | PM pending |
| CTX-04.5 | Project start | Not stated | - | Open | Missing in CTX-09.1 to CTX-09.3 | PM pending |

## CTX-05 Commercial basis

Approval: Proposed

| ID | Topic | Summary | Status | Source | Confirmed by |
|---|---|---|---|---|---|
| CTX-05.1 | Contract type | Fixed price, three instalments, signed 2026-12-01 | Proposed | CTX-09.2, title and clause 5.1 | PM pending |
| CTX-05.2 | Acceptance | Deemed accepted when no written feedback is given within the 10 working days of UAT | Proposed | CTX-09.2, clause 4.2 | PM pending |
| CTX-05.3 | Change requests | Written request signed by both parties | Proposed | CTX-09.2, clause 5.2 | PM pending |
| CTX-05.4 | Warranty | 3 months after go-live | Proposed | CTX-09.2, clause 7.1 | PM pending |
| CTX-05.5 | Where the original SOW is held, and by whom | Not stated | Open | Missing in CTX-09.1 to CTX-09.3 | PM pending |

## CTX-06 Product and platforms

Approval: Proposed

| ID | Item | Type | Description | Status | Source | Confirmed by |
|---|---|---|---|---|---|---|
| CTX-06.1 | Booking web application | product | Used by patients and reception staff | Proposed | CTX-09.2, clauses 3.1 and 3.2 | PM pending |
| CTX-06.2 | Existing patient system | integration | Reached through an API the client gives access to; owner and purpose of the integration not stated | Open | CTX-09.2, clause 6.2 | PM pending |
| CTX-06.3 | Appointment records in Excel | existing system | Source of the data migration | Proposed | CTX-09.1, "Khách hàng"; CTX-09.2, clause 3.3 | PM pending; PO pending |
| CTX-06.4 | Environments | environment | Not stated | Open | Missing in CTX-09.1 to CTX-09.3 | PM pending |

## CTX-07 Constraints and NFRs

Approval: Proposed

| ID | Category | Constraint | Status | Source | Confirmed by |
|---|---|---|---|---|---|
| CTX-07.1 | Data location | Patient data is stored in Vietnam | Proposed | CTX-09.2, clause 6.1 | PM pending; PO pending |
| CTX-07.2 | Performance, security | "The system must be fast and secure", with no measure | Open | CTX-09.2, clause 6.1 | PM pending |
| CTX-07.3 | Not addressed | Legal and compliance (health data), availability, accessibility, languages, imposed technology | Open | Missing in CTX-09.1 to CTX-09.3 | PM pending; PO pending |

## CTX-08 Glossary seed

Approval: Proposed

| ID | Term | Meaning in the source | Status | Source | Confirmed by |
|---|---|---|---|---|---|
| CTX-08.1 | Branch | One of the 4 clinic locations | Proposed | CTX-09.1, "Khách hàng"; CTX-09.2, clause 3.2 | PM pending; PO pending |

## CTX-09 Sources

Approval: Proposed

| ID | Source | Type | Date | Location | Confidential | Notes |
|---|---|---|---|---|---|---|
| CTX-09.1 | BD handover | Handover | 2026-11-20 | Held by Lan (BD) | Y | Contains a price and login credentials; not copied. Review: 9 passages, 0 confirmed |
| CTX-09.2 | Statement of Work | SOW | 2026-12-01 | To be confirmed (CTX-05.5) | Y | Signed. Review: 11 clauses, 0 confirmed |
| CTX-09.3 | Kickoff notes | Meeting notes | 2026-12-10 | docs/context/sources/03-meeting-2026-12-10.md | N | Review: 4 passages, 0 confirmed |

## Insights

Not evidence. Nothing here is agreed scope.

| ID | Insight | Basis | Concerns | Limits | Decision |
|---|---|---|---|---|---|
| INS-01 | The first day of Tết 2027 is 2027-02-06, so the latest go-live in the SOW (2027-02-23) falls after Tết, while the handover says "before Tết" | Research: [Thư Viện Pháp Luật, "Tết 2027 vào ngày nào?"](https://thuvienphapluat.vn/hoi-dap-phap-luat/tet-2027-vao-ngay-nao-tet-2027-nam-con-gi-138079418.html), read 2026-12-23; CTX-04.2, CTX-04.3 | CTX-04.3 | None known | Pending |
| INS-02 | Vietnam's Personal Data Protection Law (91/2025/QH15) has applied since 2026-01-01 and requires an impact assessment for processing personal data. The article lists health status as sensitive data under a draft decree. No source assigns this work to anyone | Research: [CMS, "Demystifying Vietnam's New Laws Regulating Data"](https://cms.law/en/int/legal-updates/demystifying-vietnam-s-new-laws-regulating-data-and-navigating-key-compliance-for-businesses), published 2025-09-26, read 2026-12-23 | CTX-07.1, CTX-07.3 | Secondary source, written before the law took effect. A legal expert must confirm the final decree and who is responsible | Pending |
| INS-03 | Deemed acceptance (CTX-05.2) may work against the client if UAT falls in the Tết holidays; both sides may want to agree on the UAT dates early | Reasoning from CTX-05.2, CTX-04.2 and INS-01 | CTX-05.2 | Depends on the go-live date that is chosen | Pending |
