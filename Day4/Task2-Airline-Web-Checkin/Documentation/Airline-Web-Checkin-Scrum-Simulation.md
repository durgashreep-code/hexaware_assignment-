# Set 2 – Airline Web Check-in
## Blocked Dependency – Scrum Simulation

### 1. Business Scenario

An airline development team is working on a Web Check-in application. The team is in the middle of a sprint when the payment-gateway sandbox required for the seat-upgrade feature becomes unavailable.

Without the sandbox, developers cannot complete the payment integration or properly test the seat-upgrade process.

The team needs to manage this dependency, continue working on other stories and avoid delaying the sprint unnecessarily.

**Sample assumptions:** The team has six members, eight working days remaining, a 70% focus factor and a previous comparable 10-day sprint velocity of 24 points. The backlog and story estimates below are prepared for this simulation.

---

## Task 1 – Team Capacity and Sprint Commitment

### 1.1 Capacity Calculation

Team capacity is calculated using the number of team members, working days and focus factor.

Team Capacity = Team Members × Working Days × Focus Factor

= 6 × 8 × 0.70

= **33.6 focused person-days**

Therefore, the team has approximately 34 focused person-days available during the sprint.

### 1.2 Adjusted Story Point Commitment

Story points cannot be directly converted into working days. For this simulation, the team uses its assumed previous velocity of 24 points from a comparable 10-day sprint.

Previous available focused capacity:

6 × 10 × 0.70 = 42 focused person-days

Adjusted commitment:

24 × (33.6 / 42) = 19.2 points

The team decides to commit to **19 story points**.

This is a planning estimate based on previous velocity and the reduced sprint duration.

---

## Task 2 – Sprint Goal, Story Selection and Definition of Ready

### 2.1 Sample Product Backlog

| ID | User Story | Points | Priority |
|---|---|---:|---|
| AIR-01 | As a passenger, I want to log in using my booking reference and last name so that I can access my booking. | 3 | High |
| AIR-02 | As a passenger, I want to view my flight details so that I can confirm my journey information. | 2 | High |
| AIR-03 | As a passenger, I want to select my seat so that I can choose where I sit. | 5 | High |
| AIR-04 | As a passenger, I want to upgrade my seat and pay online so that I can travel more comfortably. | 5 | Medium |
| AIR-05 | As a passenger, I want to download my boarding pass so that I can use it at the airport. | 3 | High |
| AIR-06 | As a passenger, I want to receive check-in confirmation so that I know my check-in is successful. | 2 | Medium |
| AIR-07 | As a passenger, I want to update my contact details so that the airline can reach me. | 2 | Low |
| AIR-08 | As a passenger, I want to view baggage allowance so that I can prepare before travelling. | 2 | Medium |

### 2.2 Selected Sprint Backlog

The team selects the following stories for the sprint.

| Story ID | User Story | Points |
|---|---|---:|
| AIR-01 | Passenger login | 3 |
| AIR-02 | View flight details | 2 |
| AIR-03 | Seat selection | 5 |
| AIR-05 | Download boarding pass | 3 |
| AIR-06 | Check-in confirmation | 2 |
| AIR-08 | View baggage allowance | 2 |
| AIR-04 | Seat upgrade and payment | 5 |
| | **Total** | **22** |

The initial selection above totals 22 points, which is higher than the calculated commitment of 19 points. Therefore, the team removes AIR-08 (2 points) and AIR-06 (2 points) from the initial selection and retains the higher-value core stories.

The final sprint backlog is:

| Story ID | User Story | Points |
|---|---|---:|
| AIR-01 | Passenger login | 3 |
| AIR-02 | View flight details | 2 |
| AIR-03 | Seat selection | 5 |
| AIR-05 | Download boarding pass | 3 |
| AIR-04 | Seat upgrade and payment | 5 |
| | **Total** | **18** |

The team commits to 18 points, which is within its adjusted capacity of 19 points.

### 2.3 Sprint Goal

"To provide passengers with a smooth web check-in experience by allowing them to access their booking, view flight details, select seats and download their boarding passes."

The seat-upgrade feature is included as a planned stretch item, subject to the payment-gateway dependency being resolved.

### 2.4 Definition of Ready (DoR)

Before selecting a story for the sprint, the team checks whether it is sufficiently understood and ready for development.

| Story | Definition of Ready Checks |
|---|---|
| AIR-01 – Login | Login fields are defined, validation rules are clear and acceptance criteria are available. |
| AIR-02 – Flight Details | Required flight information and booking data are identified. |
| AIR-03 – Seat Selection | Seat map design, availability rules and selection behaviour are agreed. |
| AIR-05 – Boarding Pass | Boarding pass format and required passenger details are defined. |
| AIR-04 – Seat Upgrade | Upgrade pricing, payment flow, sandbox access and failure handling are clarified. |

**Important:** AIR-04 is selected conditionally. The team must confirm the sandbox dependency before starting payment integration. If the dependency is unavailable, the team should not treat the story as ready for implementation.

---

## Task 3 – Impediment Log and Scrum Master Action

### 3.1 Impediment Details

During the sprint, the payment-gateway sandbox becomes unavailable. This prevents the team from testing the payment flow for seat upgrades.

### 3.2 Impediment Log

| Field | Details |
|---|---|
| Impediment ID | IMP-AIR-01 |
| Description | Payment-gateway sandbox is unavailable. |
| Impact | Developers cannot complete or validate seat-upgrade payment integration. |
| Affected Story | AIR-04 – Seat Upgrade and Payment |
| Owner | Scrum Master |
| Technical Contact | Payment Integration Developer |
| Escalation Path | Payment Gateway Support → Airline Technical Lead → Vendor Account Manager |
| Expected Resolution | Within 2 working days (estimated) |
| Status | Open – awaiting vendor response |

### 3.3 How the Scrum Master Removes the Impediment

The Scrum Master takes the following actions:

1. Confirms the issue with the payment integration developer.
2. Contacts the payment gateway support team and raises a technical ticket.
3. Shares the issue and its impact with the airline technical lead.
4. Follows up with the vendor for an estimated recovery time.
5. Helps the team continue with other available work while the dependency is unresolved.
6. Updates the impediment log until the issue is resolved.

### 3.4 Work the Team Can Continue

The team does not need to stop the entire sprint because one dependency is blocked.

Developers can continue:
- Implementing passenger login.
- Completing flight detail display.
- Developing seat selection.
- Preparing the boarding pass generation functionality.
- Writing unit tests and mock payment responses for the seat-upgrade flow.

The payment integration itself should only be marked complete after it has been properly tested against the required environment.

---

## Task 4 – Backlog Refinement for the Next Sprint

The team conducts a backlog refinement session to prepare the next five high-priority stories.

### 4.1 Top Five Stories

| ID | User Story | Initial Estimate |
|---|---|---:|
| AIR-09 | As a passenger, I want to change my selected seat so that I can choose another available seat. | 8 |
| AIR-10 | As a passenger, I want to add extra baggage so that I can carry additional luggage. | 5 |
| AIR-11 | As a passenger, I want to cancel check-in so that I can correct an incorrect check-in. | 5 |
| AIR-12 | As a passenger, I want to receive a check-in reminder so that I do not forget to check in. | 3 |
| AIR-13 | As a passenger, I want to view my boarding pass offline so that I can access it without an internet connection. | 5 |

### 4.2 Splitting an Oversized Story

The team identifies AIR-09, Change Selected Seat, as an oversized story.

Instead of handling the entire process in one story, the team splits it into smaller pieces.

**Original story:**

As a passenger, I want to change my selected seat so that I can choose another available seat.

Initial estimate: 8 points.

**Split stories:**

| New ID | User Story | Estimate |
|---|---|---:|
| AIR-09A | As a passenger, I want to view currently available seats so that I can choose another seat. | 3 |
| AIR-09B | As a passenger, I want to confirm my new seat selection so that my booking reflects the change. | 3 |
| AIR-09C | As a passenger, I want to receive confirmation of my seat change so that I know the update was successful. | 2 |
| | **Total** | **8** |

The total estimate remains eight points, but the work is now easier to understand, develop and test.

### 4.3 Refinement Discussion

During the session, the team:
- Checks whether acceptance criteria are clear.
- Identifies dependencies between stories.
- Confirms whether the stories are small enough to complete.
- Discusses technical risks.
- Updates estimates after discussion.

The refined stories are then kept ready for future sprint planning.

---

## Task 5 – Sprint Review Agenda and Demonstration Script

The sprint review is conducted to demonstrate the completed functionality to stakeholders and collect feedback.

### 5.1 Sprint Review Agenda

| Activity | Duration |
|---|---:|
| Welcome and Sprint Goal recap | 5 minutes |
| Demonstration of completed features | 15 minutes |
| Review against acceptance criteria | 10 minutes |
| Stakeholder feedback | 10 minutes |
| Backlog updates and next steps | 5 minutes |
| **Total** | **45 minutes** |

### 5.2 Demonstration Script

**Feature 1 – Passenger Login**

Demonstration:
- Enter a valid booking reference and last name.
- Submit the login form.
- Show the booking details page.

Acceptance criteria:
- Valid booking details should allow access.
- Invalid details should display an appropriate error.
- Passenger information should not be exposed to unauthorised users.

**Feature 2 – View Flight Details**

Demonstration:
- Open the passenger booking.
- Display flight number, date, destination and departure time.

Acceptance criteria:
- Flight details should match the passenger's booking.
- Missing or unavailable information should be handled clearly.

**Feature 3 – Seat Selection**

Demonstration:
- Open the seat map.
- Select an available seat.
- Confirm the selection.

Acceptance criteria:
- Unavailable seats should not be selectable.
- A selected seat should be clearly displayed.
- The confirmed selection should be associated with the passenger's booking.

**Feature 4 – Boarding Pass Download**

Demonstration:
- Open the completed check-in.
- Generate the boarding pass.
- Download and open the file.

Acceptance criteria:
- The boarding pass should contain the correct passenger and flight details.
- The downloaded document should be readable.

**Feature 5 – Seat Upgrade**

If the sandbox dependency has been resolved, demonstrate the payment and upgrade flow.

If it is still unavailable, explain the blocker and demonstrate only the completed non-payment parts using a mock response. Do not present a simulated payment as a successful real integration.

### 5.3 Feedback and Follow-up

Stakeholder feedback is recorded and discussed with the Product Owner.

Any new requests or changes are added to the product backlog and prioritised for future work.

---

## Task 6 – Asynchronous Stand-up for a Distributed Team

The airline team works across two time zones. Since all members cannot attend the same live meeting, the team uses an asynchronous stand-up.

### 6.1 Written Stand-up Update

**Team Member 1 – Developer**

Yesterday: Completed the flight details API integration.

Today: I will connect the flight details API with the web interface.

Impediment: No current blockers.

**Team Member 2 – Developer**

Yesterday: Completed the seat map layout and basic seat selection logic.

Today: I will implement seat availability validation.

Impediment: Payment-gateway sandbox is unavailable, affecting the seat-upgrade integration.

**Team Member 3 – Tester**

Yesterday: Prepared test cases for passenger login and flight details.

Today: I will execute login tests and verify the seat selection flow.

Impediment: Waiting for the latest seat selection build.

### 6.2 Scrum Master Follow-up

The Scrum Master reviews the written updates, contacts the developer handling the payment dependency and follows up with the vendor.

The Scrum Master also coordinates with the tester to ensure that the latest build is shared.

Any issue that requires immediate discussion is handled through a short separate call.

### 6.3 Asynchronous vs Live Stand-up

| Aspect | Asynchronous Stand-up | Live Stand-up |
|---|---|---|
| Participation | Team members post updates at different times. | Team members attend together. |
| Time zones | Suitable for distributed teams. | Difficult when working hours differ. |
| Communication | Written updates. | Direct conversation. |
| Clarification | May require follow-up messages. | Questions can be answered immediately. |
| Documentation | Updates remain available for reference. | Requires separate notes if records are needed. |
| Best use | Teams working across different time zones. | Teams with overlapping working hours. |

### Conclusion

For this distributed airline team, asynchronous stand-ups help members share progress without requiring everyone to join at the same time. However, important blockers should still be discussed directly when written communication is not sufficient.

---

## Overall Conclusion

This simulation shows how a Scrum team can handle an external dependency without stopping all sprint activities.

The team calculated its available capacity, selected stories within its commitment, checked Definition of Ready conditions and maintained an impediment log.

The backlog refinement session helped split an oversized story into smaller pieces. The sprint review provided a structured way to demonstrate completed work and collect stakeholder feedback.

Finally, asynchronous stand-ups helped the distributed team stay informed despite working across different time zones.

**Tools and concepts used:** Scrum, Sprint Planning, Capacity Planning, Story Points, Definition of Ready, Impediment Management, Backlog Refinement, Sprint Review and Distributed Team Collaboration.
