# Task 3 – Hospital Appointment Booking

## 1. Business Scenario

A hospital wants an appointment booking system that helps patients find doctors, check available time slots and book appointments. Patients should also be able to reschedule or cancel appointments and receive reminders. Doctors and hospital staff need a way to manage their daily appointments and availability.

## 2. Product Vision

**FOR** patients and hospital staff  
**WHO** need a convenient way to manage doctor appointments  
**THE** Hospital Appointment Booking system  
**IS A** web-based appointment management system  
**THAT** helps patients find doctors, book or change appointments and receive updates, while allowing doctors to manage their schedules  
**UNLIKE** a manual booking process that depends on calls and repeated visits  
**OUR PRODUCT** makes appointment information easier to access and manage.

## 3. Stakeholder Mapping

| Stakeholder | Need / Interest | Related backlog area |
|---|---|---|
| Patient | Find doctors, view slots, book, reschedule and cancel appointments | Booking; Rescheduling and Cancellation |
| Doctor | View daily appointments and manage available slots | Doctor Schedule Management |
| Reception / hospital staff | Help patients and maintain accurate appointment information | Booking; Doctor Schedule Management |
| Hospital management | Improve appointment coordination and patient service | All epics |
| Product Owner | Prioritise features based on value and clarify requirements | Product Backlog |
| Scrum Master | Support Scrum events and help remove blockers | Scrum process |
| Developers | Build, test and deliver the product increment | Implementation |

### Scrum role responsibilities
- **Product Owner:** Owns and orders the Product Backlog to maximise product value.
- **Scrum Master:** Helps the team understand and use Scrum effectively and supports removal of impediments.
- **Developers:** Create a usable increment and decide how to complete the selected work.

### Role anti-patterns to avoid
- The Product Owner should clarify outcomes and priorities, not assign every technical task.
- The Scrum Master should facilitate the process, not act as the team's boss.
- Developers should collaborate and own the delivery plan rather than wait for task-by-task instructions.
- Stakeholders should provide feedback through the agreed process instead of changing sprint work informally.

## 4. Raw Requirements

- Patients should be able to view available doctors.
- Patients should be able to view available appointment slots.
- Patients should be able to book an appointment.
- Patients should be able to view upcoming appointments.
- Patients should be able to reschedule an appointment.
- Patients should be able to cancel an appointment.
- Patients should receive appointment reminders.
- Patients should receive booking confirmation.
- Patients should receive updates when appointment details change.
- Doctors should be able to view their daily appointments.
- Doctors or authorised staff should be able to update available time slots.
- Doctors or authorised staff should be able to block unavailable time slots.

## 5. Requirements Grouped into Epics

| Epic | Purpose | Stories |
|---|---|---|
| Booking | Help patients find doctors and make appointments | HAB-5, HAB-6, HAB-7, HAB-8 |
| Rescheduling and Cancellation | Let patients manage existing appointments | HAB-9, HAB-10 |
| Reminders | Keep patients informed about appointments and changes | HAB-11, HAB-12, HAB-13 |
| Doctor Schedule Management | Help doctors manage daily appointments and availability | HAB-14, HAB-15, HAB-16 |

## 6. User Stories and Acceptance Criteria

### Epic 1 – Booking

**HAB-5 – View available doctors (3 points)**  
As a patient, I want to view available doctors so that I can choose a doctor who can help with my health concern.

Acceptance criteria:
1. Given I open the doctor list, when doctors are available, then the portal displays their names and available profile information.
2. Given no doctors match the selected search or filter, when I view the results, then the portal displays a clear no-results message.
3. Given the doctor list cannot be loaded, when I open the page, then the portal displays an error message and does not show incomplete results as current.

**HAB-6 – View available appointment slots (2 points)**  
As a patient, I want to view available appointment slots so that I can choose a suitable time.

Acceptance criteria:
1. Given I select a doctor and date, when slots are available, then the portal displays the available times.
2. Given no slots are available for the selected date, when I view the schedule, then the portal informs me that no slots are available.
3. Given the schedule cannot be retrieved, when I request available slots, then the portal displays an error message.

**HAB-7 – Book an appointment (5 points)**  
As a patient, I want to book an available appointment slot so that I can meet the doctor at a suitable time.

Acceptance criteria:
1. Given I select an available slot and enter the required details, when I confirm the booking, then the portal creates the appointment and displays a booking reference.
2. Given the selected slot has already been booked by another patient, when I confirm the booking, then the portal informs me that the slot is no longer available and asks me to select another slot.
3. Given required patient details are missing, when I confirm the booking, then the portal highlights the missing details and does not create the appointment.

**HAB-8 – View upcoming appointments (2 points)**  
As a patient, I want to view my upcoming appointments so that I can keep track of my scheduled visits.

Acceptance criteria:
1. Given I have upcoming appointments, when I open My Appointments, then the portal lists their dates, times and doctor details.
2. Given I have no upcoming appointments, when I open the page, then the portal displays an appropriate empty-state message.
3. Given appointment information cannot be loaded, when I open the page, then the portal displays an error message.

### Epic 2 – Rescheduling and Cancellation

**HAB-9 – Reschedule an appointment (3 points)**  
As a patient, I want to reschedule an appointment so that I can choose another suitable time.

Acceptance criteria:
1. Given my appointment can be rescheduled and another slot is available, when I select the new slot and confirm, then the portal updates the appointment.
2. Given the new slot is no longer available, when I confirm the change, then the portal informs me and keeps the original appointment unchanged.
3. Given the appointment is not eligible for rescheduling, when I try to change it, then the portal explains that rescheduling is unavailable.

**HAB-10 – Cancel an appointment (2 points)**  
As a patient, I want to cancel an appointment so that the hospital can release the slot if I cannot attend.

Acceptance criteria:
1. Given I have an eligible upcoming appointment, when I confirm cancellation, then the portal marks the appointment as cancelled and displays confirmation.
2. Given I choose not to confirm cancellation, when I return to the appointment, then it remains active.
3. Given the appointment is already cancelled or cannot be cancelled, when I try to cancel it, then the portal explains the current status and does not create a duplicate cancellation.

### Epic 3 – Reminders

**HAB-11 – Receive appointment reminders (3 points)**  
As a patient, I want to receive appointment reminders so that I do not forget my scheduled visit.

Acceptance criteria:
1. Given I have an upcoming appointment and reminders are enabled, when the configured reminder time is reached, then the portal sends a reminder through the selected channel.
2. Given the appointment has been cancelled, when the reminder process runs, then the portal does not send an active-appointment reminder.
3. Given reminder delivery fails, when the process ends, then the failure is recorded for retry or support follow-up.

**HAB-12 – Receive booking confirmation (2 points)**  
As a patient, I want to receive a booking confirmation so that I know my appointment has been successfully scheduled.

Acceptance criteria:
1. Given my booking is successful, when the appointment is created, then the portal displays confirmation and sends a notification through the configured channel.
2. Given the booking fails, when I submit the request, then the portal does not send a successful booking confirmation.
3. Given notification delivery fails after a successful booking, when the process ends, then the appointment remains available in My Appointments and the notification failure is handled separately.

**HAB-13 – Receive appointment change updates (3 points)**  
As a patient, I want to receive updates when my appointment changes so that I know the latest schedule.

Acceptance criteria:
1. Given my appointment is rescheduled, when the change is saved, then the portal sends an update with the new appointment details.
2. Given my appointment is cancelled, when the cancellation is completed, then the portal sends a cancellation update.
3. Given notification delivery fails, when the update process ends, then the failure is recorded and the current appointment details remain visible in the portal.

### Epic 4 – Doctor Schedule Management

**HAB-14 – View daily appointments (3 points)**  
As a doctor, I want to view my daily appointments so that I can prepare for the patients scheduled that day.

Acceptance criteria:
1. Given I am signed in as a doctor, when I select a date, then the portal displays my appointments for that date in time order.
2. Given I have no appointments on the selected date, when I view the schedule, then the portal displays an appropriate empty-state message.
3. Given I try to access another doctor's schedule without permission, when I open it, then the portal denies access.

**HAB-15 – Update available time slots (5 points)**  
As a doctor, I want to update my available time slots so that patients can book appointments during my working hours.

Acceptance criteria:
1. Given I am authorised to manage my schedule, when I add or update an available slot, then the portal saves the change and shows the updated availability.
2. Given the slot conflicts with an existing appointment or an invalid time range, when I save it, then the portal rejects the change and explains the conflict.
3. Given the schedule update cannot be saved, when I submit the change, then the portal displays an error and retains the previous saved schedule.

**HAB-16 – Block unavailable time slots (3 points)**  
As a doctor, I want to block unavailable time slots so that patients cannot book appointments when I am not available.

Acceptance criteria:
1. Given I am authorised and the selected period has no conflicting appointment, when I block the period, then the portal removes it from patient-facing availability.
2. Given the selected period contains an existing appointment, when I try to block it, then the portal warns me and does not silently remove the appointment.
3. Given I am not authorised to manage the schedule, when I try to block a slot, then the portal denies the action.

## 7. Value-versus-Effort Prioritisation

The team uses a Value-versus-Effort view to support backlog ordering. The categories below are an initial product discussion and should be reviewed by the Product Owner with stakeholders.

| Priority group | Stories | Reason |
|---|---|---|
| High value / relatively lower effort | HAB-6, HAB-8, HAB-10, HAB-12 | Important patient actions that can provide visible value with a focused scope |
| High value / higher effort | HAB-5, HAB-7, HAB-9, HAB-11, HAB-13, HAB-15 | Important booking, schedule or communication capabilities that need more coordination |
| Supporting value | HAB-14, HAB-16 | Important doctor-side schedule capabilities that support reliable appointment availability |

### How the team uses the matrix
- High value and low effort: consider doing these early.
- High value and high effort: plan carefully and split if needed.
- Lower value and low effort: consider when capacity is available.
- Lower value and high effort: discuss whether the work is necessary before committing.

This is a relative prioritisation exercise, not a permanent ranking. The Product Owner should confirm the order using current hospital needs and feedback.

## 8. Story Point Estimation

Story points represent relative effort, complexity and uncertainty. They are not hours or days.

The team uses the Fibonacci scale: **1, 2, 3, 5, 8, 13**. If a story is estimated above 13, the team should discuss splitting it into smaller stories.

**Reference story:** HAB-6 (View available appointment slots) is estimated at 2 points.

| Story | Points |
|---|---:|
| HAB-5 | 3 |
| HAB-6 | 2 |
| HAB-7 | 5 |
| HAB-8 | 2 |
| HAB-9 | 3 |
| HAB-10 | 2 |
| HAB-11 | 3 |
| HAB-12 | 2 |
| HAB-13 | 3 |
| HAB-14 | 3 |
| HAB-15 | 5 |
| HAB-16 | 3 |
| **Total** | **36** |

### Planning Poker – illustrative example

For HAB-7 (Book an appointment), an illustrative round of estimates could be **3, 5, 8, 5, 5**. The team discusses why estimates differ, including slot availability checks, required patient details and preventing double booking. The team may agree on **5 points** after discussion.

This is an example of Planning Poker, not a record of actual individual team votes.

Steps:
1. The Product Owner explains the story and acceptance criteria.
2. Developers ask questions and clarify assumptions.
3. Each team member selects an estimate privately.
4. Estimates are revealed together.
5. Members with different estimates explain their reasoning.
6. The team discusses and agrees on a final estimate.

## 9. INVEST Review

A good user story should be:

- **Independent:** It can be developed with minimal dependency on other stories.
- **Negotiable:** It describes the need, not a fixed technical solution.
- **Valuable:** It provides value to a user or stakeholder.
- **Estimable:** The team understands enough to estimate it.
- **Small:** It can be completed within a sprint.
- **Testable:** Clear acceptance criteria show when it is complete.

### Weak story 1

Original: “As a patient, I want hospital services so that I can get treatment.”

Why it is weak: It is too broad and does not describe one specific outcome.

Improved: “As a patient, I want to view available appointment slots for a selected doctor so that I can choose a suitable time.”

Related backlog story: HAB-6.

### Weak story 2

Original: “As a doctor, I want to manage my schedule better so that work is easy.”

Why it is weak: “Manage better” and “work is easy” are unclear and difficult to test.

Improved: “As a doctor, I want to block time slots when I am unavailable so that patients cannot book appointments during those periods.”

Related backlog story: HAB-16.

## 10. Definition of Ready (DoR)

A story is ready for sprint planning when:

1. It is written in the user story format: As a [user], I want [goal], so that [benefit].
2. The business value is understood.
3. Acceptance criteria are clear and testable.
4. The story is small enough to complete within a sprint.
5. Dependencies and assumptions are identified.
6. The Product Owner is available to clarify questions.
7. Required designs or schedule rules are available, if needed.
8. The team has enough information to estimate the story.

## 11. Definition of Done (DoD)

A story is done when:

1. Development is completed according to the agreed scope.
2. Code has been reviewed by another team member.
3. Unit tests are completed and passing.
4. Acceptance criteria are met.
5. Relevant integration tests are completed.
6. The feature is checked on supported desktop and mobile layouts.
7. No critical or high-severity defects remain open.
8. Relevant documentation is updated.
9. The completed work is integrated into the agreed product increment.

## 12. Scrum Events and Artifacts

- **Sprint Planning:** The team selects ready, prioritised stories for the sprint and agrees on a Sprint Goal.
- **Daily Scrum:** Developers inspect progress towards the Sprint Goal and adapt their plan.
- **Sprint Review:** The team demonstrates the increment and gathers stakeholder feedback.
- **Sprint Retrospective:** The team discusses what went well and what can improve.
- **Product Backlog:** The ordered list of work for the product.
- **Sprint Backlog:** The selected work and plan for the sprint.
- **Increment:** The usable outcome that meets the Definition of Done.

## 13. Epic → Story → Sub-task Structure

The backlog follows this hierarchy:

- **Epic:** A larger area of product work.
- **Story:** A user-focused requirement within an epic.
- **Sub-task:** A smaller implementation or testing activity used to complete a story.

Example:
- Epic: Booking (HAB-1)
  - Story: Book an appointment (HAB-7)
    - Possible sub-task: Build appointment booking form
    - Possible sub-task: Check slot availability before confirmation
    - Possible sub-task: Test successful booking and already-taken slot

Sub-tasks are implementation examples; the team should create and assign them when planning the work.

## 14. Backlog Review

The HAB project backlog contains **4 epics and 12 user stories**, with a total estimate of **36 story points**. Each story is linked to its relevant epic, includes acceptance criteria and has a story point estimate recorded.

The backlog covers patient booking, appointment changes, reminders and doctor schedule management. The Value-versus-Effort groups are a starting point for Product Owner discussion and can be adjusted as stakeholder needs become clearer.
