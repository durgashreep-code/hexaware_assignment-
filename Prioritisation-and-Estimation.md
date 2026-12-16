# Prioritisation and Planning Poker – Hospital Appointment Booking

## Business value versus effort

A simple relative value/effort assessment is used. High-value, low-effort stories are good early candidates; high-value, high-effort stories remain important but may need refinement.

| ID | Story | Value | Effort | Suggested order |
|---|---|---|---|---:|
| HOSP-01 | Search doctors by speciality | High | Low | 1 |
| HOSP-02 | View available slots | High | Medium | 2 |
| HOSP-03 | Book an available slot | High | High | 3 |
| HOSP-04 | View booking confirmation | High | Low | 4 |
| HOSP-05 | View upcoming appointments | High | Low | 5 |
| HOSP-06 | Select a new slot to reschedule | High | Medium | 6 |
| HOSP-07 | Cancel an appointment | High | Medium | 7 |
| HOSP-08 | Receive appointment reminder | High | Medium | 8 |
| HOSP-09 | Receive appointment-change notification | Medium | Low | 9 |
| HOSP-10 | Choose reminder channel | Medium | Medium | 10 |
| HOSP-11 | Doctor views schedule | High | Medium | 11 |
| HOSP-12 | Staff blocks unavailable slot | High | Medium | 12 |

The order is a proposed initial ordering, not an absolute ranking. The Product Owner may reorder items when dependencies, risk, or stakeholder feedback change.

## Planning Poker and reference story

Use the Fibonacci sequence **1, 2, 3, 5, 8, 13**. Developers privately select a point value, reveal together, discuss the largest differences, and agree on an estimate.

**Reference story:** HOSP-01 = 2 points. Doctor search is a small, understandable capability and provides a baseline for comparing other stories.

| ID | Story summary | Points |
|---|---|---:|
| HOSP-01 | Search doctors | 2 |
| HOSP-02 | View available slots | 3 |
| HOSP-03 | Book a slot | 5 |
| HOSP-04 | View confirmation | 2 |
| HOSP-05 | View upcoming appointments | 2 |
| HOSP-06 | Select new slot | 3 |
| HOSP-07 | Cancel appointment | 3 |
| HOSP-08 | Appointment reminder | 3 |
| HOSP-09 | Appointment-change notification | 2 |
| HOSP-10 | Choose reminder channel | 3 |
| HOSP-11 | Doctor views schedule | 3 |
| HOSP-12 | Staff blocks slot | 3 |
| **Total** |  | **34** |

## Story points versus hours

- **Story points** are a relative measure of a story's overall size, considering complexity, effort, and uncertainty. They are estimated by the Developers and are team-relative.
- **Hours** are units of elapsed or person effort time. They attempt to quantify duration.
- A 5-point story does not mean five hours. Two teams may estimate the same story differently because their experience, systems, and uncertainty differ. Points support planning and forecasting using a team's observed velocity; they should not be used as individual performance targets.
