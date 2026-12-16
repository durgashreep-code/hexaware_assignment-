# INVEST Review – Hospital Appointment Booking

| Story | Independent | Negotiable | Valuable | Estimable | Small | Testable | Notes |
|---|---|---|---|---|---|---|---|
| HOSP-01 | Yes | Yes | Yes | Yes | Yes | Yes | Doctor search can be tested with speciality matches. |
| HOSP-02 | Yes | Yes | Yes | Yes | Yes | Yes | Slot availability has a visible outcome. |
| HOSP-03 | Yes | Yes | Yes | Yes | Yes | Yes | Booking one slot is a bounded outcome; concurrency is covered in acceptance criteria. |
| HOSP-04 | Yes | Yes | Yes | Yes | Yes | Yes | Confirmation is independently verifiable. |
| HOSP-05 | Yes | Yes | Yes | Yes | Yes | Yes | Upcoming appointment list is a distinct view. |
| HOSP-06 | Yes | Yes | Yes | Yes | Yes | Yes | Rescheduling to one selected slot is bounded. |
| HOSP-07 | Yes | Yes | Yes | Yes | Yes | Yes | Cancellation is independently testable. |
| HOSP-08 | Yes | Yes | Yes | Yes | Yes | Yes | Reminder trigger and timing can be tested. |
| HOSP-09 | Yes | Yes | Yes | Yes | Yes | Yes | Change notification has a clear trigger. |
| HOSP-10 | Yes | Yes | Yes | Yes | Yes | Yes | Channel preference is independently testable. |
| HOSP-11 | Yes | Yes | Yes | Yes | Yes | Yes | Doctor's schedule view is a distinct outcome. |
| HOSP-12 | Yes | Yes | Yes | Yes | Yes | Yes | Authorised staff can block a slot with observable result. |

## Rewrite examples

**Not independent / too broad:** “As a patient, I want to find a doctor, book, pay, reschedule, cancel, and receive reminders, so that I can manage all healthcare needs.”

**Rewritten into independent stories:**
- HOSP-01: search doctors by speciality.
- HOSP-02: view available appointment slots.
- HOSP-03: book an available slot.
- HOSP-07: cancel an upcoming appointment.
- HOSP-08: receive an appointment reminder.

**Not testable:** “As a patient, I want an easy appointment experience, so that booking feels good.”

**Rewritten:** “As a patient, I want to view available appointment slots for a selected doctor, so that I can choose a time before booking.” (HOSP-02)

The rewritten stories describe observable outcomes that can be verified using acceptance criteria.
