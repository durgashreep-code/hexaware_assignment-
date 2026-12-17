# Set 3 – E-Learning Platform – Scope Change

## 1. Sprint Planning

**Project:** E-Learning Platform  
**Sprint Duration:** 10 working days  
**Previous Average Velocity:** 30 Story Points  
**Team Size:** 5 members

The team uses the previous sprint velocity of 30 points as a reference while selecting the work for this sprint.

### Sample Product Backlog

| Story ID | User Story | Story Points | Priority |
|---|---|---:|---|
| EL-01 | As a learner, I want to log in securely so that I can access my account. | 3 | High |
| EL-02 | As a learner, I want to browse and enrol in courses so that I can choose what to learn. | 5 | High |
| EL-03 | As a learner, I want to watch course videos so that I can understand the lessons. | 8 | High |
| EL-04 | As a learner, I want to track my course progress so that I know how much I have completed. | 5 | High |
| EL-05 | As a learner, I want to take quizzes so that I can test my understanding. | 5 | Medium |
| EL-06 | As a learner, I want to receive course notifications so that I do not miss updates. | 2 | Low |
| EL-07 | As a learner, I want to update my profile so that my personal details stay current. | 2 | Low |

### Selected Sprint Backlog

The team selects all seven stories, totalling 30 points.

**Sprint Goal:**

Enable learners to securely access the platform, enrol in courses, watch lessons and track their learning progress.

The team considers its past velocity, availability and the effort involved before committing to the sprint backlog.

---

## 2. Day 6 – Certificate Download Request

On Day 6, the Product Owner receives a request to add a certificate download option for learners who complete a course.

**New User Story:**

As a learner, I want to download my course completion certificate so that I can save and share proof of my learning.

**Estimated Effort:** 5 Story Points

### Impact Analysis

| Item | Decision | Reason |
|---|---|---|
| EL-05 – Take quizzes | Removed from current sprint | Makes room for the new request without increasing the planned workload. |
| EL-08 – Download certificate | Added to sprint backlog | The feature provides immediate value to learners who complete courses. |
| EL-06 – Notifications | Remains in backlog | It is a lower-priority enhancement. |

The original sprint commitment was 30 points. The team removes the 5-point quiz story and adds the 5-point certificate story, keeping the planned scope at 30 points.

### How the Team Protects the Sprint Goal

- The Product Owner discusses the new requirement with the developers.
- The team checks the effort and technical dependencies involved.
- The existing Sprint Goal remains unchanged.
- The quiz feature is moved back to the Product Backlog.
- The certificate feature is added only after the team agrees that it can be completed within the remaining sprint capacity.

The team does not simply add extra work on top of the existing commitment. Any further scope adjustment is discussed with the Product Owner.

---

## 3. Daily Stand-up – Missing API Contract

### Developer's Stand-up Update

**Yesterday:** I completed the course progress tracking API integration and tested the response using sample data.

**Today:** I plan to connect the course completion details with the certificate generation module.

**Impediment:** I am blocked because the certificate service API contract has not been shared by the backend team. I cannot confirm the request fields or response format.

### Scrum Master's Follow-up

The Scrum Master contacts the backend team to obtain the API contract and arranges a short discussion between both developers.

Until the contract is available, the developer can prepare the certificate download screen and work with a temporary mock response.

The Scrum Master tracks the issue in the impediment log and follows up until the dependency is resolved.

---

## 4. Velocity Calculation

Velocity is calculated using the total story points of stories that meet the Definition of Done during the sprint.

### Sample Completed-Points Table

| Story ID | Story Points | Completion Status | Points Counted |
|---|---:|---|---:|
| EL-01 | 3 | Done | 3 |
| EL-02 | 5 | Done | 5 |
| EL-03 | 8 | Done | 8 |
| EL-04 | 5 | Done | 5 |
| EL-05 | 5 | 80% Complete | 0 |
| EL-06 | 2 | Done | 2 |
| EL-07 | 2 | Done | 2 |
| **Total** | **30** | | **25** |

**Velocity = Total Story Points of Completed Stories**

\[
3+5+8+5+2+2 = 25
\]

**Actual Sprint Velocity = 25 Story Points**

### Why is the 80% completed story not counted?

Even though EL-05 is 80% complete, it has not met all the acceptance criteria and the Definition of Done.

Scrum does not count partially completed stories as completed velocity. The 5-point story will return to the Product Backlog for future planning.

Therefore, the team's velocity is 25 points, not 29 points.

---

## 5. Sprint Retrospective – Start, Stop, Continue

At the end of the sprint, the team discusses what should change in its working process.

### Start
- Start discussing API dependencies during backlog refinement.
- Start testing integrations earlier instead of waiting until the end of the sprint.

### Stop
- Stop accepting new work without checking its impact on sprint capacity.
- Stop keeping blockers unreported for multiple days.

### Continue
- Continue communicating blockers during daily stand-ups.
