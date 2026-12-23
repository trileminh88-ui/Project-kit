# System analysis: online booking (fictional sample)

Approval: Proposed

For this sample the scope is treated as approved: web booking (CTX-02.1), schedules of all branches (CTX-02.2), data migration from Excel (CTX-02.3). Nothing below has been confirmed by a person yet. Next free number: SA-30.

## As-is

| ID | Step | Actor | What happens | System | Rule or exception | Status | Evidence | Confirmed by |
|---|---|---|---|---|---|---|---|---|
| SA-01 | 1 | Patient | Calls the branch | Phone | - | Proposed | Told: Mai, 2027-01-04, 00:01:20 | PM pending; PO pending |
| SA-02 | 2 | Reception | Looks for a free slot, enters name, phone and doctor | Excel file of the branch | - | Proposed | Told: Mai, 00:01:20 | PM pending; PO pending |
| SA-03 | 3 | Reception | Calls patients marked red one day before | Phone, Excel | Red means the patient often does not come | Proposed | Told: Mai, 00:06:00 | PM pending; PO pending |
| SA-04 | 4 | Reception | Deletes the row when a patient cancels | Excel | No record of the cancellation remains | Proposed | Told: Mai, 00:07:30 | PM pending; PO pending |
| SA-05 | 5 | Manager | Counts patients per doctor at the end of the month | Excel | - | Proposed | Told: Mai, 00:08:15 | PM pending; PO pending |
| SA-06 | - | Branch 4 | **Conflict**: keeps a paper book, while the handover and the SOW speak of Excel only | Paper | How does branch 4 work today? | Open | Told: Binh, 2027-01-05; Documented: CTX-09.1, CTX-09.2 clause 3.3 | PM pending; PO pending |
| SA-07 | - | Branches 2 and 3 | Not known whether they work like branch 1 | Excel (one file each) | - | Open | Told: Binh, 2027-01-05 | PM pending; PO pending |

| ID | Problem | Effect | How often | Status | Evidence | Confirmed by |
|---|---|---|---|---|---|---|
| SA-08 | Two people open the file at the same time | Double booking | "Every week" (branch 1) | Proposed | Told: Mai, 00:03:10 | PM pending; PO pending |

```mermaid
flowchart LR
  P[Patient] -- calls --> R[Reception]
  R -- SA-02 --> X[(Excel per branch)]
  R -. "SA-06 (open)" .-> B[(Paper book, branch 4)]
  R -- SA-03 reminder call --> P
  M[Manager] -- SA-05 --> X
  S[(Patient system)] -. "SA-29 (open)" .- W[New web booking]
```

## Gaps

| ID | Scope item | Today | Needed | Type | Options | Decision | Status | Evidence | Confirmed by |
|---|---|---|---|---|---|---|---|---|---|
| SA-09 | CTX-02.1 | SA-01, SA-02 | Patients book on the web | New | - | - | Proposed | CTX-02.1 | PM pending; PO pending |
| SA-10 | CTX-02.2 | One file per branch | One place for the schedules of all branches | Change | - | - | Proposed | CTX-02.2; Told: Binh | PM pending; PO pending |
| SA-11 | CTX-02.3 | Excel, and paper in branch 4 | Migration of existing appointments | Change | a) Excel only, branch 4 starts empty · b) staff type in the open paper bookings · c) change request for the paper book | Pending: PM and PO | Open | CTX-02.3; SA-06 | PM pending; PO pending |

Current functions without a scope item:

| ID | Current function | Keep / Change / Retire / Open | Status | Evidence | Confirmed by |
|---|---|---|---|---|---|
| SA-12 | Booking by phone (SA-01) | Open: does it continue beside the web booking? | Open | CTX-01.4 | PM pending; PO pending |
| SA-13 | Reminder call for patients marked red (SA-03) | Open: nobody mentioned it before. Related to the SMS promise, CTX-02.7 | Open | Told: Mai, 00:06:00 | PM pending; PO pending |
| SA-14 | Monthly count per doctor (SA-05) | Open: not in CTX-02, the count is lost without a replacement | Open | Told: Mai, 00:08:15 | PM pending; PO pending |

## Permissions

| ID | Action | Patient | Reception | Manager | Condition | Status | Evidence | Confirmed by |
|---|---|---|---|---|---|---|---|---|
| SA-15 | Book an appointment | Own | ? | ? | May a patient book without an account? | Open | CTX-02.1 | PM pending; PO pending |
| SA-16 | See the schedule | ? | Yes | ? | "All branches" (SOW 3.2): does each receptionist see every branch? | Open | CTX-02.2 | PM pending; PO pending |
| SA-17 | Cancel an appointment | ? | Yes | ? | Until when, and is the cancellation kept? Today it is deleted (SA-04) | Open | Told: Mai, 00:07:30 | PM pending; PO pending |
| SA-18 | See the "often does not come" mark | ? | Yes | ? | Is the mark allowed at all, and who may see it? | Open | Told: Mai, 00:06:00 | PM pending; PO pending |
| SA-19 | Personal sign-in | - | ? | ? | Reception shares one account today, so nobody can tell who changed a booking | Open | Told: Mai, 00:04:45 | PM pending; PO pending |

## Data

| ID | Entity | Meaning | Source of truth | Sensitivity | Retention | Status | Evidence | Confirmed by |
|---|---|---|---|---|---|---|---|---|
| SA-20 | Appointment | Patient, phone, doctor, time, branch | Excel per branch | Personal data; health data: to be confirmed | Not stated | Open | Told: Mai; CTX-07.1 | PM pending; PO pending |
| SA-21 | Patient | Name, phone; kept in Excel and in the patient system | Which one is right when they differ? | Personal data | Not stated | Open | Told: Mai; Documented: API 1.2 | PM pending; PO pending |

| ID | Quality finding | Effect | Status | Evidence | Confirmed by |
|---|---|---|---|---|---|
| SA-22 | Cancelled bookings are deleted | They cannot be migrated or counted | Proposed | Told: Mai, 00:07:30 | PM pending; PO pending |
| SA-23 | A cell color carries meaning | It is lost in a plain export | Proposed | Told: Mai, 00:06:00 | PM pending; PO pending |

## Integrations

| ID | Point | Content | Status | Evidence | Confirmed by |
|---|---|---|---|---|---|
| SA-24 | Purpose | Not stated why booking needs the patient system | Open | CTX-06.2 | PM pending; Tech pending |
| SA-25 | Version | **Conflict**: document says 1.2 (2024-03), client IT says 1.4 is running | Open | Documented: API 1.2; Told: Binh, 2027-01-05 | PM pending; Tech pending |
| SA-26 | Date of birth | **Conflict**: returned in 1.2, no longer since 1.3 | Open | Documented: API 1.2; Told: Binh | PM pending; Tech pending |
| SA-27 | Create an appointment | Not in 1.2 ("planned for version 2"); state in 1.4 not known | Open | Documented: API 1.2 | PM pending; Tech pending |
| SA-28 | Limit | 60 requests per minute in 1.2; not confirmed for 1.4 | Open | Documented: API 1.2 | PM pending; Tech pending |
| SA-29 | Test environment | "On request"; who grants it and by when? | Open | Documented: API 1.2 | PM pending; Tech pending |

## Insights

Not evidence. Nothing here is agreed.

| ID | Insight | Basis | Concerns | Decision |
|---|---|---|---|---|
| INS-04 | Without a personal sign-in the clinic cannot show who saw or changed patient data, which may matter for the data protection duties in INS-02 | Reasoning from SA-19 and INS-02; a legal expert must confirm | SA-19 | Pending |

## Questions, highest scope impact first

1. **Binh**: please send the API document for version 1.4. Can it create appointments, and what may the booking system read?
2. **Hoa, Jade**: do all branches work like branch 1, and what happens to the paper book of branch 4?
3. **Jade**: does booking by phone continue?
4. **Jade**: must the monthly count per doctor and the reminder call continue?
5. **Hoa**: does every receptionist see and change every branch?

Seen in the sources and not copied: the API document contains an example key. Binh should check whether it is in use and replace it.
