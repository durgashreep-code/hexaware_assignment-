# Task 2 – Insurance Claims Portal

## 1. Business Scenario

The insurance company wants to provide a portal where policyholders can submit claims, upload supporting documents, track claim progress and receive settlement updates. The portal should make the process easier to follow and reduce repeated calls to customer support.

## 2. Product Vision

**FOR** insurance policyholders  
**WHO** need a simple way to submit and follow up on insurance claims  
**THE** Insurance Claims Portal  
**IS A** self-service claim management portal  
**THAT** allows policyholders to register claims, upload documents, check progress and view settlement information  
**UNLIKE** a manual process that depends on phone calls, emails and repeated visits  
**OUR PRODUCT** keeps claim information and updates accessible in one place.

## 3. Stakeholders and Scrum Roles

| Stakeholder / Role | Responsibility |
|---|---|
| Policyholder | Submits claims, provides documents and checks updates |
| Product Owner | Prioritises the backlog and clarifies business value |
| Scrum Master | Helps the team follow Scrum and removes blockers |
| Developers | Design, build and test the portal |

### Role anti-patterns to avoid
- The Product Owner should not assign every development task to individual team members.
- The Scrum Master should not act as a project manager who controls all technical decisions.
- Developers should collaborate as a team rather than working only on isolated tasks.
- Stakeholders should provide feedback without changing sprint work directly during the sprint.

## 4. Raw Requirements

- Policyholders should be able to submit a new claim.
- Users should be able to save a partly completed claim and continue later.
- The portal should check required claim details before submission.
- Users should upload supporting documents.
- Users should view uploaded documents and replace an incorrect file.
- Policyholders should track the current claim status and view its history.
- Users should know when an action is pending from them.
- Users should receive a notification when a claim decision is made.
- Users should view settlement amount and details.
- Users should choose how they receive claim updates.

## 5. Requirements Grouped into Epics

| Epic | Purpose | Stories |
|---|---|---|
| Claim Registration | Create and validate an insurance claim | INS-5, INS-6, INS-7 |
| Document Upload | Add and manage supporting documents | INS-8, INS-9, INS-10 |
| Claim Tracking | View claim progress and pending actions | INS-11, INS-12, INS-13 |
| Settlement Notifications | Receive decisions and settlement information | INS-14, INS-15, INS-16 |

## 6. User Stories and Acceptance Criteria

### Epic 1 – Claim Registration

**INS-5 – Submit a new insurance claim (5 points, High)**  
As a policyholder, I want to submit a new insurance claim so that I can request coverage for an insured event.

Acceptance criteria:
1. Given I am signed in and have entered all required details, when I submit the claim, then the portal creates the claim and displays a claim reference number.
2. Given a required field is missing, when I try to submit, then the portal identifies the missing field and does not submit the claim.
3. Given the submission service is unavailable, when I submit the claim, then the portal displays an error and does not show a false success message.

**INS-6 – Save a claim and continue later (2 points, Medium)**  
As a policyholder, I want to save a partly completed claim so that I can complete it later.

Acceptance criteria:
1. Given I have entered some claim details, when I select Save, then the portal saves the draft.
2. Given I have a saved draft, when I return to the portal, then I can reopen and continue the draft.
3. Given the draft cannot be saved, when I select Save, then the portal displays an error and keeps the entered information on screen.

**INS-7 – Check claim form details before submission (3 points, High)**  
As a policyholder, I want the portal to check my claim details so that I can correct mistakes before submitting.

Acceptance criteria:
1. Given I enter valid details, when I review the form, then the portal displays the information entered.
2. Given a required value is missing or has an invalid format, when I continue, then the portal highlights the field and explains the issue.
3. Given I return to edit the form, when I change a value, then the review reflects the updated information.

### Epic 2 – Document Upload

**INS-8 – Upload documents for a claim (5 points, High)**  
As a policyholder, I want to upload supporting documents so that the insurer can assess my claim.

Acceptance criteria:
1. Given I select an accepted file within the allowed size, when I upload it, then the portal attaches it to the selected claim.
2. Given I select an unsupported file type or a file above the size limit, when I upload it, then the portal rejects it and explains why.
3. Given the upload fails, when the process ends, then the portal shows that the document was not uploaded and allows me to retry.

**INS-9 – View documents already uploaded (2 points, Medium)**  
As a policyholder, I want to view documents uploaded for my claim so that I can confirm what I have provided.

Acceptance criteria:
1. Given my claim has uploaded documents, when I open its document section, then the portal lists those documents.
2. Given no documents have been uploaded, when I open the section, then the portal displays an appropriate empty-state message.
3. Given a document cannot be loaded, when I try to view it, then the portal displays an error instead of a broken preview.

**INS-10 – Replace an incorrect uploaded document (3 points, Medium)**  
As a policyholder, I want to replace an incorrect document so that the insurer receives the correct file.

Acceptance criteria:
1. Given a document is attached to my claim, when I upload a valid replacement, then the portal updates the document for that claim.
2. Given the replacement file is invalid, when I upload it, then the portal rejects it and keeps the existing document.
3. Given the replacement upload fails, when the process ends, then the portal informs me and does not mark the replacement as successful.

### Epic 3 – Claim Tracking

**INS-11 – View the current claim status (3 points, High)**  
As a policyholder, I want to view my claim's current status so that I know where it stands.

Acceptance criteria:
1. Given I have submitted a claim, when I open its details, then the portal displays the latest status.
2. Given the claim reference does not belong to my account, when I try to open it, then the portal denies access.
3. Given the status cannot be retrieved, when I open the claim, then the portal displays an error and does not show outdated information as current.

**INS-12 – View the claim status history (2 points, Low)**  
As a policyholder, I want to view the history of my claim status so that I can understand the progress made.

Acceptance criteria:
1. Given my claim has status updates, when I open its history, then the portal displays the updates in chronological order.
2. Given there is no history available, when I open the history section, then the portal displays an appropriate message.
3. Given the history service is unavailable, when I request the history, then the portal displays an error message.

**INS-13 – See if any action is pending from me (3 points, Medium)**  
As a policyholder, I want to see actions pending from me so that I can provide missing information without delay.

Acceptance criteria:
1. Given the insurer requests additional information, when I view my claim, then the portal shows the pending action and its details.
2. Given there are no pending actions, when I view my claim, then the portal clearly shows that no action is required from me.
3. Given the pending-action details cannot be loaded, when I open the section, then the portal displays an error.

### Epic 4 – Settlement Notifications

**INS-14 – Receive a notification when a claim decision is made (2 points, High)**  
As a policyholder, I want to receive a notification when a decision is made so that I do not have to keep checking the portal.

Acceptance criteria:
1. Given a decision is recorded for my claim, when the notification process runs, then a notification is sent using my enabled channel.
2. Given notifications are disabled for a channel, when a decision is recorded, then no notification is sent through that channel.
3. Given notification delivery fails, when the process ends, then the failure is recorded for retry or support follow-up.

**INS-15 – View the settlement amount and details (3 points, High)**  
As a policyholder, I want to view the settlement amount and details so that I understand the outcome of my claim.

Acceptance criteria:
1. Given a settlement has been approved, when I open the settlement section, then the portal displays the approved amount and available details.
2. Given the claim has not reached settlement, when I open the section, then the portal explains that settlement details are not yet available.
3. Given settlement information cannot be retrieved, when I open the section, then the portal displays an error rather than an incorrect amount.

**INS-16 – Choose how I receive claim updates (3 points, Medium)**  
As a policyholder, I want to choose how I receive claim updates so that I can use my preferred communication channel.

Acceptance criteria:
1. Given I am signed in, when I select an available notification channel and save, then the portal stores my preference.
2. Given I select an unsupported or unavailable channel, when I save, then the portal explains that the choice cannot be applied.
3. Given saving the preference fails, when I save, then the portal displays an error and retains the previous preference.

## 7. Backlog Prioritisation

The team uses a simple priority field to communicate business importance. High-priority stories support the main claim journey or an important customer outcome. Medium-priority stories improve completion and self-service. Low-priority stories add useful supporting detail.

| Priority | Stories | Reason |
|---|---|---|
| High | INS-5, INS-7, INS-8, INS-11, INS-14, INS-15 | Core claim submission, evidence, tracking and decision outcomes |
| Medium | INS-6, INS-9, INS-10, INS-13, INS-16 | Improve claim completion and user control |
| Low | INS-12 | Adds a more detailed view of claim progress |

The Product Owner should review these priorities against business needs and stakeholder feedback before sprint planning.

## 8. Story Point Estimation

Story points represent relative effort, complexity and uncertainty. They are not hours or days.

The team uses the Fibonacci scale: **1, 2, 3, 5, 8, 13**. A story estimated above 13 should be discussed and split into smaller stories.

**Reference story:** INS-6 (Save a claim and continue later) is estimated at 2 points.

| Story | Points |
|---|---:|
| INS-5 | 5 |
| INS-6 | 2 |
| INS-7 | 3 |
| INS-8 | 5 |
| INS-9 | 2 |
| INS-10 | 3 |
| INS-11 | 3 |
| INS-12 | 2 |
| INS-13 | 3 |
| INS-14 | 2 |
| INS-15 | 3 |
| INS-16 | 3 |
| **Total** | **36** |

### Planning Poker – illustrative example

For INS-8 (Upload documents for a claim), an illustrative round of estimates could be **3, 5, 5, 8, 5**. The team discusses the difference between 3 and 8, especially file validation and upload failure handling, and may agree on **5 points**.

This is an example of how Planning Poker works, not a record of actual individual team votes.

Steps:
1. The Product Owner explains the story and its acceptance criteria.
2. Team members ask questions and clarify assumptions.
3. Everyone selects an estimate privately.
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

Original: “As a user, I want claim management so that claims are easy.”

Why it is weak: It is too broad and does not identify a specific outcome that can be tested.

Improved: “As a policyholder, I want to view the current status of my submitted claim so that I know whether it is being reviewed or requires my action.”

Related backlog story: INS-11.

### Weak story 2

Original: “As a policyholder, I want documents to work properly so that the process is smooth.”

Why it is weak: “Work properly” is unclear and cannot be tested.

Improved: “As a policyholder, I want to replace an incorrect uploaded document so that the insurer receives the correct file.”

Related backlog story: INS-10.

## 10. Definition of Ready (DoR)

A story is ready for sprint planning when:

1. It is written in the user story format: As a [user], I want [goal], so that [benefit].
2. The business value is understood.
3. Acceptance criteria are clear and testable.
4. The story is small enough to complete within a sprint.
5. Dependencies and assumptions are identified.
6. The Product Owner is available to clarify questions.
7. Required designs or document formats are available, if needed.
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
- Epic: Claim Registration (INS-1)
  - Story: Submit a new insurance claim (INS-5)
    - Possible sub-task: Build claim form
    - Possible sub-task: Validate required fields
    - Possible sub-task: Test successful and unsuccessful submission

Sub-tasks are implementation examples; they should be created and assigned by the team when planning the work.

## 14. Backlog Review

The INS project backlog contains **4 epics and 12 user stories**, with a total estimate of **36 story points**. Each story is linked to its relevant epic, includes acceptance criteria and has a priority and estimate recorded.

The Jira project currently uses the statuses **To Do, In Progress and Done**. If the team needs an additional review stage, it must be configured in the Jira workflow before it is described as an active status.
