# Online Grocery Delivery — Agile and Scrum Assignment

## 1. Product vision

**FOR** customers who want to buy their daily groceries without spending time travelling to a store,

**WHO** need a simple way to find products, place an order and follow its delivery,

**THE** Online Grocery Delivery application

**IS A** mobile and web-based grocery shopping platform

**THAT** helps customers browse grocery items, manage a cart, pay securely and track orders from home.

**UNLIKE** shopping only at a physical store,

**OUR PRODUCT** lets customers order from their chosen location and stay informed about the order until delivery.

## 2. Scrum roles and responsibilities

| Scrum role | Responsibility in this project |
|---|---|
| Product Owner | Represents customer needs, maintains and orders the product backlog, clarifies requirements and accepts completed work. |
| Scrum Master | Helps the team follow Scrum, facilitates Scrum events, removes blockers and supports continuous improvement. |
| Developers | Design, build, test and integrate the product increment, and organise their work to meet the Sprint Goal. |

### Role-related anti-patterns to avoid

- **Product Owner:** assigning individual tasks to Developers or changing Sprint work without discussion. The PO should focus on product value and backlog ordering.
- **Scrum Master:** acting as the team's manager or only scheduling meetings. The Scrum Master should coach the team and help remove impediments.
- **Developers:** waiting for individual instructions, working in silos or treating testing as somebody else's responsibility. Developers share accountability for a usable, Done increment.

## 3. From raw requirements to epics

| Customer need / requirement | Epic | Expected outcome |
|---|---|---|
| Find grocery products by category, name and product information. | Browse and Search (`GROC-1`) | Customers can find suitable products. |
| Select products, manage quantities, review the total, enter an address and pay. | Cart and Checkout (`GROC-2`) | Customers can place an accurate order. |
| Know whether an order is confirmed and follow delivery progress. | Delivery Tracking (`GROC-3`) | Customers know the status of their order. |

**Backlog hierarchy:** Epic → Story → Sub-task. An epic groups a larger product outcome. A story describes a user-visible piece of value. Sub-tasks can be used to divide the implementation work for a story.

## 4. User stories

All stories follow the format: **As a [user], I want [goal] so that [benefit].** The Jira keys below link each story to its epic.

### Epic 1 — Browse and Search (`GROC-1`)

| Jira key | User story | Points |
|---|---|---:|
| [GROC-4](https://durgashreeprabakaran.atlassian.net/browse/GROC-4) | As a shopper, I want to browse grocery categories so that I can find products by type. | 2 |
| [GROC-5](https://durgashreeprabakaran.atlassian.net/browse/GROC-5) | As a shopper, I want to search for grocery products by name so that I can find items quickly. | 3 |
| [GROC-6](https://durgashreeprabakaran.atlassian.net/browse/GROC-6) | As a shopper, I want to view product details so that I can make an informed purchase. | 2 |
| [GROC-7](https://durgashreeprabakaran.atlassian.net/browse/GROC-7) | As a shopper, I want to filter and sort products so that I can narrow the catalogue to my preferences. | 3 |

### Epic 2 — Cart and Checkout (`GROC-2`)

| Jira key | User story | Points |
|---|---|---:|
| [GROC-8](https://durgashreeprabakaran.atlassian.net/browse/GROC-8) | As a shopper, I want to add products to my cart so that I can purchase selected groceries together. | 5 |
| [GROC-9](https://durgashreeprabakaran.atlassian.net/browse/GROC-9) | As a shopper, I want to change quantities or remove cart items so that my order reflects what I need. | 3 |
| [GROC-10](https://durgashreeprabakaran.atlassian.net/browse/GROC-10) | As a shopper, I want to review my order summary so that I know the amount payable before checkout. | 2 |
| [GROC-11](https://durgashreeprabakaran.atlassian.net/browse/GROC-11) | As a shopper, I want to enter a delivery address and place my order so that groceries are delivered to the correct location. | 3 |
| [GROC-12](https://durgashreeprabakaran.atlassian.net/browse/GROC-12) | As a shopper, I want to complete payment securely so that I can pay for my grocery order. | 2 |

### Epic 3 — Delivery Tracking (`GROC-3`)

| Jira key | User story | Points |
|---|---|---:|
| [GROC-13](https://durgashreeprabakaran.atlassian.net/browse/GROC-13) | As a shopper, I want to view my order status so that I know the progress of my grocery delivery. | 2 |
| [GROC-14](https://durgashreeprabakaran.atlassian.net/browse/GROC-14) | As a shopper, I want to receive an order confirmation so that I know my order was received. | 2 |
| [GROC-15](https://durgashreeprabakaran.atlassian.net/browse/GROC-15) | As a shopper, I want to receive delivery status updates so that I know when my groceries are on the way. | 1 |

## 5. INVEST review

The stories were checked using INVEST during backlog refinement.

| Principle | How it is checked |
|---|---|
| Independent | The story can be worked on without waiting for an unrelated story; real dependencies are discussed. |
| Negotiable | The story describes the outcome and leaves implementation details open for discussion. |
| Valuable | It gives a clear benefit to the shopper or business. |
| Estimable | The goal and acceptance criteria are clear enough for the team to estimate. |
| Small | The work can reasonably fit within a sprint. |
| Testable | Acceptance criteria can be checked as pass or fail. |

### Two examples of improvement

**Example 1 — Too broad**

- Before: “As a shopper, I want to manage my grocery order so that shopping is easy.”
- Issue: “Manage” could mean adding items, changing quantities, removing items, checkout and payment. It is too broad to estimate and complete as one story.
- After: [GROC-8](https://durgashreeprabakaran.atlassian.net/browse/GROC-8) covers adding products, while [GROC-9](https://durgashreeprabakaran.atlassian.net/browse/GROC-9) covers changing quantities or removing items.

**Example 2 — Not testable**

- Before: “As a shopper, I want a better checkout experience so that I can order quickly.”
- Issue: “Better” and “quickly” do not explain what the system must do or how it can be tested.
- After: [GROC-11](https://durgashreeprabakaran.atlassian.net/browse/GROC-11) states that the shopper can enter a delivery address and place an order. Its criteria check valid details, missing or invalid fields and successful order placement.

## 6. Acceptance criteria — Given / When / Then

### GROC-4 — Browse grocery categories

- **Given** I open the catalogue, **when** categories load, **then** I see the available categories.
- **Given** I select a category, **when** it opens, **then** I see products belonging to that category.
- **Given** a category has no products, **when** I open it, **then** I see a clear empty-state message.

### GROC-5 — Search for grocery products

- **Given** the catalogue is available, **when** I enter a matching keyword, **then** matching products are displayed.
- **Given** I enter a keyword with no matches, **when** I submit the search, **then** I see “No products found” and can try another search.
- **Given** the search field is empty, **when** I submit, **then** the application does not show an error or misleading results.

### GROC-8 — Add products to cart

- **Given** a product is available, **when** I add it to the cart, **then** it appears in the cart with the correct price and quantity.
- **Given** the product is already in the cart, **when** I add it again, **then** its quantity is increased.
- **Given** a product is unavailable, **when** I try to add it, **then** it is not added and I see an availability message.

### GROC-11 — Enter delivery address and place order

- **Given** I proceed to checkout, **when** I enter valid required address details, **then** I can continue.
- **Given** required address fields are missing or invalid, **when** I submit, **then** validation messages identify the fields to correct.
- **Given** the address is valid and the order is confirmed, **when** the order is placed, **then** an order confirmation and order reference are displayed.

### GROC-12 — Complete payment securely

- **Given** I reach payment, **when** I choose an available payment method and payment succeeds, **then** the order is marked paid.
- **Given** payment fails or is cancelled, **when** the payment attempt ends, **then** the order is not marked paid and I can retry.
- **Given** payment is processing, **when** I try to submit again, **then** duplicate submissions are prevented.

## 7. Release prioritisation — MoSCoW

| Priority | Stories / scope | Reason |
|---|---|---|
| Must have | GROC-4, GROC-5, GROC-8, GROC-10, GROC-11, GROC-12 | Core browsing and successful order placement must work for the first release. |
| Should have | GROC-6, GROC-9, GROC-13, GROC-14 | Improve product decisions, cart management and order visibility. |
| Could have | GROC-7, GROC-15 | Useful refinements and extra delivery updates if capacity allows. |
| Won't have in this release | Advanced recommendations, subscriptions and loyalty rewards | Kept outside the agreed first-release scope. |

## 8. Story points and Planning Poker

Story points represent **relative effort, complexity and uncertainty**, not hours. The backlog uses Fibonacci values: **1, 2, 3, 5, 8 and 13**. If a story is estimated above 8, the team should discuss splitting it before sprint planning.

**Reference story:** GROC-4 — Browse grocery categories, estimated at **2 points**. The team can compare other stories against this small, clear piece of work.

**Planning Poker example — GROC-8, Add products to cart:**

1. The team reads the story and acceptance criteria.
2. Each person privately selects a Fibonacci estimate.
3. Example first reveal: **3, 5, 5, 8, 5**.
4. The person choosing 3 may be assuming a basic add-to-cart action. The person choosing 8 may be considering unavailable products, quantity rules and total updates.
5. The team discusses the difference and votes again. For this assignment, **5 points** is used as the illustrative agreed estimate, matching Jira.

This is an example to show the Planning Poker process; it is not a claim that an actual team voting session took place.

### Current Jira estimate summary

| Epic | Story point total |
|---|---:|
| Browse and Search | 10 |
| Cart and Checkout | 15 |
| Delivery Tracking | 5 |
| **Total** | **30** |

## 9. Definition of Ready (DoR)

A story can be considered for a sprint when:

- [ ] It follows the user-story format: As a [user], I want [goal] so that [benefit].
- [ ] User value and expected outcome are clear.
- [ ] Acceptance criteria are testable and include important negative cases.
- [ ] The story is independent and small enough for a sprint.
- [ ] Dependencies and assumptions are identified.
- [ ] Required design or workflow details are available.
- [ ] Developers have discussed and understood the story.
- [ ] Story points have been agreed during refinement.

## 10. Definition of Done (DoD)

A story is Done when:

- [ ] Functionality is implemented against the agreed story.
- [ ] All acceptance criteria pass.
- [ ] Code review is completed.
- [ ] Unit and integration tests pass.
- [ ] No critical defects remain open.
- [ ] Error handling and validation are checked.
- [ ] Documentation is updated where needed.
- [ ] Product Owner has reviewed and accepted the result.

## 11. Jira implementation and evidence

The Jira project contains three epics and twelve linked stories. The additional task **[GROC-16 — Product vision, release prioritisation and team working agreements](https://durgashreeprabakaran.atlassian.net/browse/GROC-16)** records the vision, Scrum roles, anti-patterns, epic hierarchy, MoSCoW priorities, estimation approach, Planning Poker example and DoR/DoD. **[GROC-17 — INVEST review and user story refinement](https://durgashreeprabakaran.atlassian.net/browse/GROC-17)** records the INVEST review and story improvements.

Add your own screenshots in the `Screenshots` folder. Suggested evidence:

1. GROC backlog showing the three epics and their stories.
2. One story opened to show its user-story statement and acceptance criteria.
3. GROC-16 showing vision, Scrum roles and MoSCoW priorities.
4. GROC-17 showing the INVEST review and rewrites.
5. Jira story point estimates, if visible on your backlog.

**Note:** The screenshots should be captured from your own Jira account after checking the displayed information. Do not use sample or recreated screenshots as proof of Jira configuration.
