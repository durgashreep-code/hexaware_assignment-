# Set 1 – Digital Wallet Application
## Scrum and Jira Simulation Documentation

## 1. Project Overview
A five-developer team uses Scrum to deliver a Digital Wallet Application in a 10-working-day sprint. Previous sprint velocities were 21, 24 and 23 points.

**Average velocity:** (21 + 24 + 23) / 3 = 22.67, rounded to **23 story points**.

**Sprint Goal:** Deliver core wallet operations so users can securely log in, view their balance, add money, review transactions, receive notifications and make merchant payments.

## 2. Product Backlog

| Jira Key | User Story | Points |
|---|---|---:|
| WAL-1 | Secure Login | 3 |
| WAL-2 | View Wallet Balance | 2 |
| WAL-3 | Add Money to Wallet | 5 |
| WAL-4 | View Transaction History | 5 |
| WAL-5 | Transaction Notifications | 3 |
| WAL-6 | Merchant Payments | 5 |
| WAL-7 | Update User Profile | 2 |
| WAL-8 | Refund to Wallet | 5 |
| | **Total** | **30** |

All eight stories have descriptions, acceptance criteria and a Definition of Done recorded in Jira.

## 3. Sprint Planning

Sprint 1 is planned for 10 working days with a 23-point commitment.

| Jira Key | Story | Points |
|---|---|---:|
| WAL-1 | Secure Login | 3 |
| WAL-2 | View Wallet Balance | 2 |
| WAL-3 | Add Money to Wallet | 5 |
| WAL-4 | View Transaction History | 5 |
| WAL-5 | Transaction Notifications | 3 |
| WAL-6 | Merchant Payments | 5 |
| | **Sprint commitment** | **23** |

WAL-7 and WAL-8 remain in the product backlog. The commitment matches the team's historical average velocity.

## 4. Task Breakdown – Add Money to Wallet

WAL-3 has the following linked subtasks:

| Jira Key | Subtask |
|---|---|
| WAL-9 | Design add-money screen |
| WAL-10 | Integrate payment gateway |
| WAL-11 | Test successful and failed payments |

## 5. Day 4 Change Request – Refund to Wallet

The business requests WAL-8, estimated at 5 points, during the sprint. Adding it would raise the commitment from 23 to 28 points and exceed the team's average velocity. WAL-8 is therefore kept in the backlog for refinement and a future sprint unless the Product Owner and Developers explicitly agree on a scope trade-off that protects the Sprint Goal.

- **Product Owner:** Clarifies business value and priority.
- **Developers:** Assess feasibility, capacity and scope trade-offs.
- **Scrum Master:** Facilitates discussion and makes impediments visible.

## 6. Supporting Scrum Activities

These supporting Jira tasks document Scrum practices without increasing the 23-point Sprint 1 commitment.

| Jira Key | Activity | Purpose |
|---|---|---|
| WAL-12 | Day 4 change request – scope decision | Record impact and decision for the refund request |
| WAL-13 | Impediment log – refund API dependency | Track API contract, eligibility and reconciliation dependencies |
| WAL-14 | Sprint burndown – 10-day tracking | Record and interpret progress; sample figures are illustrative |
| WAL-15 | Sprint retrospective – actions and owners | Capture improvements for the next sprint |
| WAL-16 | Definition of Done – CI/CD mapping | Map quality checks to the delivery pipeline |
| WAL-17 | Day 3 async stand-up | Record progress, plans and blockers |

## 7. Impediment Management

The refund feature depends on confirmation of the payment provider's refund/void API contract, eligible transaction states, response codes, idempotency and settlement/reconciliation rules. The Scrum Master coordinates follow-up with the Payment Integration Lead and Product Owner. Unresolved dependencies are escalated through the Engineering Lead and provider/vendor contact. WAL-8 remains outside the sprint until requirements and dependencies are sufficiently clear.

## 8. Burndown and Progress Tracking

The team uses the Jira sprint board and burndown report to monitor remaining work across 10 working days. The ideal line represents a steady reduction from 23 points to zero. Any increase or flattening in remaining work should be discussed in the Daily Scrum to identify scope changes, newly discovered work or blockers.

Training/sample burndown figures are illustrative and must not be presented as live Jira telemetry.

## 9. Sprint Retrospective

Improvement actions:
- Confirm external API contracts and credentials before sprint work begins.
- Include dependency and reconciliation checks in the Definition of Ready.
- Start testing as soon as a story increment is available.
- Raise blockers early and assign a clear owner.
- Review team capacity before accepting mid-sprint scope changes.

## 10. Definition of Done and CI/CD

A story is complete only when its acceptance criteria and the agreed Definition of Done are satisfied.

| Pipeline Stage | DoD Check |
|---|---|
| Code and pull request | Code is committed and reviewed |
| Build | Application builds successfully |
| Automated tests | Required unit and integration tests pass |
| Quality and security | Agreed quality and security checks pass |
| Test deployment | Increment is deployed to the test environment |
| Acceptance | Acceptance criteria are verified |
| Release readiness | Changes are ready for release with rollback considerations documented |

**Pipeline flow:** Code → Build → Test → Quality/Security Checks → Test Deployment → Acceptance → Release Readiness.

## 11. Jira Workspace

- **Project:** Digital Wallet
- **Project key:** WAL
- **Sprint:** Sprint 1
- **Sprint duration:** 10 working days
- **Planned commitment:** 23 story points
- **Board:** https://durgashreeprabakaran.atlassian.net/jira/software/projects/WAL/boards/8

## Conclusion

The simulation demonstrates velocity-based sprint planning, story decomposition, change-request evaluation, impediment tracking, burndown interpretation, retrospectives and CI/CD-aligned Definition of Done practices. The key scope decision is to protect the 23-point Sprint 1 commitment and keep the 5-point refund story in the backlog unless an agreed trade-off is made.
