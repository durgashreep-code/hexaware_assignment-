# Set 2 – ER Diagram and Normalisation

## ER Diagram

```mermaid
erDiagram
    BRANCHES ||--o{ ACCOUNTS : maintains
    ACCOUNTS ||--o{ ACCOUNT_CUSTOMER : has
    CUSTOMERS ||--o{ ACCOUNT_CUSTOMER : owns
    CUSTOMERS ||--o{ CUSTOMER_ACTIVITY : performs

    BRANCHES {
        int BranchID PK
        string BranchCode UK
        string BranchName
        string City
    }
    CUSTOMERS {
        int CustomerID PK
        string CustomerCode UK
        string FullName
        string Email UK
        string Phone
    }
    ACCOUNTS {
        int AccountID PK
        string AccountNumber UK
        int BranchID FK
        string AccountType
        decimal Balance
        date OpenDate
        string Status
    }
    ACCOUNT_CUSTOMER {
        int AccountID PK, FK
        int CustomerID PK, FK
        string HolderRole
    }
    CUSTOMER_ACTIVITY {
        int ActivityID PK
        int CustomerID FK
        string ActivityType
        datetime ActivityDate
        string ActivityDetails
    }
```

## Keys
- Primary keys: BranchID, CustomerID, AccountID and ActivityID.
- Candidate keys: BranchCode, CustomerCode, Customer Email and AccountNumber are unique candidate keys.
- Composite key: AccountCustomer uses (AccountID, CustomerID) as its composite primary key. It prevents the same customer-account pair from being entered twice.

## Normalisation
- **1NF:** Each column stores a single value; repeating account-holder details are not stored in one field.
- **2NF:** AccountCustomer contains only attributes related to the complete composite key (AccountID, CustomerID).
- **3NF:** Branch, customer and account details are stored separately. BranchName and City depend on BranchID, not on AccountID. Customer details depend on CustomerID.
- **BCNF:** In each main table, every determinant is a candidate key. Unique codes and account numbers are declared as candidate keys using UNIQUE constraints.

## Anomalies avoided
- Update anomaly: Branch or customer details are updated in one place.
- Insertion anomaly: A branch or customer can be added before an account is opened.
- Deletion anomaly: Deleting an account does not delete the customer or branch record.

## Assumptions
1. An account belongs to one branch.
2. A customer can hold multiple accounts, and an account may have joint holders.
3. Customer activity records are retained separately from account balances; login-event history is also stored in a capped MongoDB collection.
