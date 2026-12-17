# Set 1 – Digital Wallet Application
## Mid-Sprint Change – Scrum Simulation

### 1. Business Scenario

A fintech development team consisting of five developers is working on a 10-day sprint for a Digital Wallet Application. The team has completed three previous sprints with velocities of 21, 24 and 23 story points.

On Day 4, the business team requests a new feature called **Refund to Wallet**. The team needs to understand the impact of this request, adjust the sprint backlog and ensure that the main Sprint Goal is not affected.

---

## Task 1 – Sprint Planning and Sprint Goal

### 1.1 Average Velocity Calculation

The team's previous sprint velocities are:

| Sprint | Velocity |
|---|---:|
| Sprint 1 | 21 |
| Sprint 2 | 24 |
| Sprint 3 | 23 |
| **Total** | **68** |

Average Velocity:

Average Velocity = (21 + 24 + 23) / 3

= 68 / 3

= **22.67 ≈ 23 Story Points**

Based on the previous sprint performance, the team plans approximately 23 story points for the upcoming sprint.

### 1.2 Sample Product Backlog

Since no separate backlog was supplied, the following sample backlog is used for the simulation.

| ID | User Story | Story Points | Priority |
|---|---|---:|---|
| DW-01 | As a user, I want to log in securely so that I can access my wallet. | 3 | High |
| DW-02 | As a user, I want to view my wallet balance so that I can know my available funds. | 2 | High |
| DW-03 | As a user, I want to add money to my wallet so that I can make digital payments. | 5 | High |
| DW-04 | As a user, I want to view my transaction history so that I can track my spending. | 5 | High |
| DW-05 | As a user, I want to receive transaction notifications so that I know when a transaction is completed. | 3 | Medium |
| DW-06 | As a user, I want to pay merchants using my wallet so that I can complete purchases digitally. | 5 | Medium |
| DW-07 | As a user, I want to update my profile so that my personal information stays current. | 2 | Low |
| DW-08 | As a user, I want to receive refunds directly into my wallet so that I can use the refunded amount again. | 5 | High |

### 1.3 Selected Sprint Backlog

The team initially selects the following stories:

| Story ID | User Story | Points |
|---|---|---:|
| DW-01 | Secure Login | 3 |
| DW-02 | View Wallet Balance | 2 |
| DW-03 | Add Money to Wallet | 5 |
| DW-04 | View Transaction History | 5 |
| DW-05 | Transaction Notifications | 3 |
| DW-06 | Merchant Payments | 5 |
| | **Total** | **23** |

The selected backlog matches the team's average velocity.

### 1.4 Sprint Goal

**Sprint Goal:**

"To develop the basic wallet operations that allow users to securely log in, view their balance, add money and track their transactions, with appropriate transaction notifications."

**Measurable outcomes:**
- Users can log in using valid credentials.
- Users can view their latest wallet balance.
- Users can add money successfully.
- Users can view their transaction history.
- Users receive notifications for completed transactions.

---

## Task 2 – Breaking User Stories into Tasks

Three selected stories are broken down into smaller development tasks with estimated working hours.

### Story 1 – DW-03: Add Money to Wallet

| Task | Estimated Hours |
|---|---:|
| Design the add-money screen | 2 |
| Develop the amount entry functionality | 3 |
| Integrate payment gateway | 3 |
| Update wallet balance after successful payment | 2 |
| Perform functional testing | 2 |
| **Total** | **12 hours** |

### Story 2 – DW-04: View Transaction History

| Task | Estimated Hours |
|---|---:|
| Design transaction history screen | 2 |
| Create API to retrieve transactions | 3 |
| Connect API with frontend | 2 |
| Display transaction date, amount and status | 2 |
| Test transaction history functionality | 1 |
| **Total** | **10 hours** |

### Story 3 – DW-08: Refund to Wallet

This story is introduced on Day 4 after the business request.

| Task | Estimated Hours |
|---|---:|
| Understand refund requirements | 2 |
| Design refund status and wallet update flow | 2 |
| Develop refund API | 3 |
| Integrate refund API with wallet balance | 3 |
| Test successful and failed refund scenarios | 2 |
| **Total** | **12 hours** |

### Sprint Board – Task Status

The following is a sample sprint-board update for the simulation.

| Task | Status |
|---|---|
| Design add-money screen | Done |
| Develop amount entry functionality | In Progress |
| Payment gateway integration | To Do |
| Create transaction history API | In Progress |
| Design transaction history screen | Done |
| Develop refund API | To Do |

The team updates the board regularly so that everyone can understand the progress of the sprint.

---

## Task 3 – Daily Stand-up Update (Day 3)

The daily stand-up is conducted to understand progress, identify blockers and plan the day's work.

### Team Member 1 – Developer

**Yesterday:** Completed the login screen and started working on wallet balance display.

**Today:** I will complete the wallet balance functionality and connect it with the backend API.

**Impediment:** I need clarification about the wallet balance response format from the backend team.

### Team Member 2 – Developer

**Yesterday:** Completed the add-money screen design and started payment gateway integration.

**Today:** I will continue the payment gateway integration and test the payment response.

**Impediment:** The payment gateway test credentials are not available yet.

### Team Member 3 – Tester

**Yesterday:** Prepared test cases for login and wallet balance functionality.

**Today:** I will test the completed login functionality and report any defects.

**Impediment:** I am waiting for the latest build to begin testing the wallet balance feature.

### Impediment Log

| ID | Impediment | Impact | Owner | Action |
|---|---|---|---|---|
| IMP-01 | API response clarification pending | Delays wallet balance integration | Backend Developer | Confirm response format |
| IMP-02 | Payment gateway test credentials unavailable | Blocks payment integration testing | Scrum Master | Contact payment gateway support |
| IMP-03 | Latest build not available | Delays testing | Developer | Share the updated build |

The Scrum Master follows up on these impediments after the stand-up instead of allowing them to delay the team's progress.

---

## Task 4 – Backlog Re-prioritisation After the Refund Request

On Day 4, the business requests the Refund to Wallet feature.

The Product Owner discusses the request with the development team and evaluates its business value and impact on the current sprint.

### Changes to the Sprint Backlog

| Action | Story | Reason |
|---|---|---|
| Added | DW-08 – Refund to Wallet | Important business requirement |
| Removed from current sprint | DW-06 – Merchant Payments | Lower priority than the new refund feature |
| Retained | DW-01 to DW-05 | Required for the main wallet functionality |

### Updated Sprint Backlog

| Story ID | User Story | Points |
|---|---|---:|
| DW-01 | Secure Login | 3 |
| DW-02 | View Wallet Balance | 2 |
| DW-03 | Add Money to Wallet | 5 |
| DW-04 | View Transaction History | 5 |
| DW-05 | Transaction Notifications | 3 |
| DW-08 | Refund to Wallet | 5 |
| | **Total** | **23** |

The team replaces one unstarted 5-point story with another 5-point story. This keeps the planned scope at 23 points.

### Who Makes the Decision?

- **Product Owner:** Decides the priority and business value of the new requirement.
- **Developers:** Discuss feasibility and negotiate the work that can be completed without putting the Sprint Goal at risk.
- **Scrum Master:** Facilitates the discussion and helps the team manage the change.

The Product Owner cannot simply force additional work into the sprint without discussion. Any scope changes should be negotiated with the Developers.

**How the Sprint Goal is protected:**

The team keeps the main wallet operations as its focus. Merchant payments are moved back to the product backlog, while the refund feature is included after agreement with the team.

---

## Task 5 – Sprint Burndown Chart and Interpretation

Since the trainer did not provide a completed-points table, the following is a sample 10-day sprint progress record.

### 5.1 Completed Points Table

| Day | Completed Points | Remaining Points |
|---|---:|---:|
| Day 1 | 0 | 23 |
| Day 2 | 2 | 21 |
| Day 3 | 4 | 19 |
| Day 4 | 6 | 17 |
| Day 5 | 8 | 15 |
| Day 6 | 10 | 13 |
| Day 7 | 13 | 10 |
| Day 8 | 17 | 6 |
| Day 9 | 20 | 3 |
| Day 10 | 23 | 0 |

The remaining points are calculated by subtracting the cumulative completed points from the total sprint scope of 23 points.

### 5.2 Burndown Chart

The chart represents the sample remaining-work trend across the 10-day sprint.

| Day | Ideal Remaining | Actual Remaining |
|---|---:|---:|
| 1 | 20.7 | 23 |
| 2 | 18.4 | 21 |
| 3 | 16.1 | 19 |
| 4 | 13.8 | 17 |
| 5 | 11.5 | 15 |
| 6 | 9.2 | 13 |
| 7 | 6.9 | 10 |
| 8 | 4.6 | 6 |
| 9 | 2.3 | 3 |
| 10 | 0 | 0 |

### 5.3 Interpretation

- During the initial days, the team completes work at a slower rate than the ideal line.
- Progress improves from Day 7 as development and testing activities are completed.
- The team finishes the planned 23 points by Day 10.
- The sprint finishes with zero remaining points.

**Conclusion:** The team initially falls behind the ideal progress line but improves its pace and completes the planned sprint work by the end of the sprint.

---

## Task 6 – Sprint Retrospective and DevOps Pipeline Mapping

### 6.1 Sprint Retrospective

After the sprint, the team conducts a retrospective to discuss what went well and what needs improvement.

### What Went Well?
- The team completed the planned wallet features.
- Team members communicated regularly during daily stand-ups.
- The refund request was discussed and handled without increasing the total sprint commitment.
- Developers and testers worked together to complete the stories.

### What Needs Improvement?
- Payment gateway credentials should be arranged before starting integration.
- API requirements should be clarified earlier.
- Testing should begin as soon as individual features are ready.
- The team should identify external dependencies during sprint planning.

### Retrospective Action Items

| Action Item | Owner | Target |
|---|---|---|
| Confirm all external API credentials before sprint development begins | Scrum Master | Before next sprint |
| Conduct an early API review between developers and testers | Development Lead | First two days of next sprint |

These actions are intended to reduce delays and improve coordination in the next sprint.

### 6.2 Definition of Done and DevOps Pipeline

The Definition of Done (DoD) describes the conditions that must be satisfied before a user story is considered complete.

The team maps the DoD to the development pipeline as follows:

| Pipeline Stage | Activity | Definition of Done Check |
|---|---|---|
| Build | Compile the application and generate the build | Application builds successfully without errors |
| Test | Run unit tests and functional tests | All required tests pass |
| Review | Review code and check coding standards | Code review is completed and feedback is addressed |
| Merge | Merge approved changes into the main branch | No unresolved conflicts and approved changes are integrated |

### Pipeline Flow

**Build → Test → Review → Merge**

**Build:** Developers commit their code, and the pipeline checks whether the application can be built successfully.

**Test:** Automated unit tests and functional tests are executed to identify defects before integration.

**Review:** Another team member reviews the code to check quality, readability and compliance with coding standards.

**Merge:** Once the checks and review are successful, the code is merged into the main branch.

### How This Supports Agile and DevOps Culture

The pipeline helps the team identify issues early and reduces the chances of defective code reaching the final application. It also encourages continuous integration, shared responsibility and faster feedback.

A story is marked Done only when it satisfies the agreed acceptance criteria and Definition of Done.

---

## Overall Conclusion

In this sprint simulation, the team used its previous velocity to plan the sprint, divided stories into smaller tasks and tracked progress through daily stand-ups and a burndown chart.

When the refund-to-wallet request arrived on Day 4, the team discussed the impact and replaced a lower-priority story without increasing the sprint commitment. The retrospective helped identify improvements for future sprints, while the DevOps pipeline ensured that completed work passed the required build, testing, review and merge stages.

**Tools and concepts used:** Scrum, Sprint Planning, Product Backlog, Sprint Backlog, Story Points, Daily Stand-up, Burndown Chart, Retrospective, Definition of Done and DevOps Pipeline.
