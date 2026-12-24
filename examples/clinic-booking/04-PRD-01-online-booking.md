# PRD-01: Online appointment booking (fictional sample)

Approval: Proposed
Breakdown: Proposed
Owner: Jade (PO)

For this sample CTX-02 is treated as approved. D1 = meeting of 2027-01-08 (transcript). "Said" by the client in the meeting is evidence; the PM and the PO still have to confirm each item, so nothing is `Confirmed` yet.

## 1. Summary

Patients book and cancel appointments on the web, and reception works with one schedule for all branches. This ends the double bookings that come from shared Excel files.

## 2. Problem and outcome

| Topic | Description | Status | Source | Confirmed by |
|---|---|---|---|---|
| Problem | Two people edit the same Excel file and book the same slot | Proposed | SA-08; CTX-01.1 | PM pending; PO pending |
| Outcome | No double bookings; the client calls it the most important result | Proposed | D1, Hoa, 00:14:00 | PM pending; PO pending |

## 3. Goals and measures

| Goal | Measure and how it is measured | Today | Target | By when | Status | Source | Confirmed by |
|---|---|---|---|---|---|---|---|
| No double bookings | Bookings with the same doctor and time, per week | About 5, branch 1 only | 0 | Not stated | Open | D1, Hoa, 00:14:00 | PM pending; PO pending |

## 4. Scope

### In scope

| Item | Status | Source | Confirmed by |
|---|---|---|---|
| Booking by patients on the web | Inherited | CTX-02.1 | - |
| One schedule for all branches | Inherited | CTX-02.2 | - |
| Migration of existing appointments | Inherited | CTX-02.3 | - |

### Out of scope

| Item | Reason or decision | Source |
|---|---|---|
| Mobile application | Excluded in the SOW; the client agreed in the meeting | CTX-02.4; D1, Hoa, 00:03:00 |

### Platforms and devices

| Platform or device | Included / Excluded / Open | Source |
|---|---|---|
| Web browser on a phone | Included | D1, Hoa, 00:03:00 |
| Web browser on a computer | Included (reception) | CTX-02.2 |
| Browsers and versions | Open | Not in any source |

## 5. Actors and permissions

| Actor | Goal | May do | May not do | Status | Source | Confirmed by |
|---|---|---|---|---|---|---|
| Patient | Get an appointment without calling | Book, cancel own appointment | Open: see free slots without an account? | Open | CTX-02.1; SA-15 | PM pending; PO pending |
| Receptionist | Keep the schedule right | See all branches; change own branch | Change another branch | Proposed | D1, Hoa, 00:11:30 | PM pending; PO pending |
| Manager | Know the workload | Open | Open | Open | SA-05, SA-14 | PM pending; PO pending |

## 6. Definitions

| Term | Meaning | Source |
|---|---|---|
| Double booking | Two appointments with the same doctor at the same time | SA-08 |

## 7. Requirements

| ID | Requirement | Type | Priority | Status | Source | Confirmed by |
|---|---|---|---|---|---|---|
| REQ-01 | A patient can book a free slot with a doctor at a branch | Functional | Must | Proposed | CTX-02.1; SA-09 | PM pending; PO pending |
| REQ-02 | The system must not accept two appointments for the same doctor at the same time | Rule | Must | Proposed | SA-08; D1, 00:14:00 | PM pending; PO pending |
| REQ-03 | A receptionist can enter an appointment for a patient who calls | Functional | Must | Proposed | D1, Hoa, 00:05:20; SA-12 | PM pending; PO pending |
| REQ-04 | A receptionist can see the appointments of all branches | Permission | Must | Proposed | CTX-02.2; D1, Hoa, 00:11:30 | PM pending; PO pending |
| REQ-05 | A receptionist can change appointments of the own branch only | Permission | Must | Proposed | D1, Hoa, 00:11:30 | PM pending; PO pending |
| REQ-06 | Each receptionist must sign in with a personal account | Permission | Must | Proposed | D1, Hoa, 00:11:30; SA-19 | PM pending; PO pending |
| REQ-07 | **Conflict**: a patient can cancel until 24 hours (Hoa) or 2 hours (Mai, reported by Jade) before the appointment | Rule | Must | Open | D1, 00:07:10 and 00:08:40 | Client to confirm, 2027-01-08 |
| REQ-08 | A cancelled appointment must remain visible as cancelled | Data | Must | Proposed | D1, Hoa, 00:07:10; SA-04 | PM pending; PO pending |
| REQ-09 | Existing appointments from the Excel files must be available on the first day | Transition | Must | Open: which period, and the paper book of branch 4? | CTX-02.3; SA-06, SA-11 | PM pending; PO pending |
| REQ-10 | A manager can see the number of patients per doctor and month | Functional | Could | Proposed | D1, Hoa, 00:16:20; SA-14 | PM pending; PO pending |
| REQ-11 | Patient data must be stored in Vietnam | Non-functional | Must | Inherited | CTX-07.1 | - |

Priorities are read from what the client said. The PO decides them.

## 8. States

| State | Meaning | Next states | Who or what changes it | Status | Source | Confirmed by |
|---|---|---|---|---|---|---|
| Booked | The slot is taken | Cancelled | Patient, receptionist | Proposed | REQ-01, REQ-03 | PM pending; PO pending |
| Cancelled | The slot is free again, the record stays | - | Patient (REQ-07), receptionist | Proposed | REQ-08 | PM pending; PO pending |
| Patient did not come | Marked by color in Excel today; needed? | Open | Open | Open | SA-03, SA-18 | PM pending; PO pending |

## 9. Main flow

```mermaid
flowchart LR
  A[Patient chooses branch and doctor] --> B[Sees free slots]
  B --> C[Books a slot, REQ-01]
  C --> D{Slot still free? REQ-02}
  D -- yes --> E[Booked]
  E --> F[Receptionist sees it, REQ-04]
```

## 10. Dependencies

| Dependency | On whom | Needed by | RAID ID | Source |
|---|---|---|---|---|
| Purpose and version of the patient system API | Binh (client IT) | Before the breakdown is approved | DEP-01 | SA-24, SA-25 |

## 11. Open questions

| Question | Why it matters | Owner | REQ |
|---|---|---|---|
| Cancel until 24 or 2 hours before? | Decides who can release a slot, and when | Hoa ("để chị hỏi lại") | REQ-07 |
| Does a patient need an account? | Personal data and effort | Jade | REQ-01 |
| What is migrated for branch 4, and which period? | Scope of the migration | Hoa | REQ-09 |
| By when must double bookings be 0, and in which branches? | The goal cannot be checked without it | Jade | Section 3 |
| Do the reminder calls continue, and is the "often does not come" mark kept? | A current task has no place in the new system | Jade | SA-13, SA-18 |

## 12. Coverage

| Scope item or gap | REQ | Note |
|---|---|---|
| CTX-02.1 | REQ-01, REQ-02, REQ-07 | |
| CTX-02.2 | REQ-03, REQ-04, REQ-05 | |
| CTX-02.3 | REQ-09 | Open |
| SA-12 phone booking | REQ-03 | |
| SA-13 reminder call | **None** | Open question |
| SA-14 monthly count | REQ-10 | |
| CTX-06.2 patient system | **None** | Purpose not known, see section 10 |

### Constraint check

| CTX-07 item | Result | REQ or reason |
|---|---|---|
| CTX-07.1 Patient data in Vietnam | Covered | REQ-11 |
| CTX-07.2 "Fast and secure" | Open | No measure in any source |
| CTX-07.3 Legal, availability, accessibility, languages, technology | Open | Not addressed in any source |

## 13. Proposed breakdown

Seven stories or fewer and one release, so stories directly, without an epic.

| Proposed story | Actor and goal | Trigger → outcome | REQ | Why separate | Depends on |
|---|---|---|---|---|---|
| Patient books an appointment | Patient, get a slot | Chooses a free slot → booked | REQ-01, REQ-02, REQ-11 | Core value | - |
| Patient cancels an appointment | Patient, release a slot | Cancels in time → slot is free, record stays | REQ-07, REQ-08 | Own rule, waits for the client | First story |
| Receptionist books for a caller | Reception, serve callers | Call → booked in the same schedule | REQ-02, REQ-03 | Other actor | First story |
| Receptionist works with the schedule | Reception, keep it right | Opens the schedule → sees all, changes own branch | REQ-04, REQ-05, REQ-06, REQ-08 | Permissions accepted together | - |
| Existing appointments are taken over | Clinic, start without a gap | First day → existing appointments are there | REQ-09 | One-time, waits for the client | Schedule |
| Manager sees patients per doctor | Manager, know the workload | End of month → count per doctor | REQ-10 | Could; can be dropped | Schedule |

Do you approve this breakdown as the basis for the stories?

## Insights

Not evidence. Nothing here is agreed.

| ID | Insight | Basis | Concerns | Decision |
|---|---|---|---|---|
| INS-05 | A free slot that shows a doctor's schedule to anyone may tell more than the clinic wants | Reasoning from SA-15 and REQ-01 | Section 5, Patient | Pending |

## References

| Document | Type | Link or path in the repository |
|---|---|---|
| Patient system API, version 1.2 | Technical | Not added yet; version 1.4 is requested from Binh (SA-25) |

## Change history

| Date | Change | Reason (CR, DEC) | By |
|---|---|---|---|
| 2027-01-08 | First draft | - | Agent, for Jade |

---

Handoff (extract)

- Change request candidate: patients rate doctors (Hoa, 00:20:10). Outside the contract, as Tuan said.
- Left out on purpose: the blue booking button (Jade, 00:18:00). It is a UI wish and goes to the UI specification.
- Not ready for approval: REQ-07 and REQ-09 are open `Must` items, the goal has no date, browsers are open, CTX-06.2 has no requirement, CTX-07.2 and CTX-07.3 are open.
