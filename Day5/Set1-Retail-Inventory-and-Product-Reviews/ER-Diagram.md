# Set 1 – ER Diagram

The spreadsheet is separated into six related tables to reduce duplication and avoid update, insert and delete anomalies.

```mermaid
erDiagram
    CATEGORIES ||--o{ PRODUCTS : groups
    SUPPLIERS ||--o{ PRODUCTS : supplies
    PRODUCTS ||--|| INVENTORY : has_stock
    PRODUCTS ||--o{ PRODUCT_REVIEWS : receives
    CUSTOMERS ||--o{ PRODUCT_REVIEWS : writes

    CATEGORIES {
        int CategoryID PK
        string CategoryName UK
    }
    SUPPLIERS {
        int SupplierID PK
        string SupplierName UK
        string ContactEmail UK
    }
    PRODUCTS {
        int ProductID PK
        string SKU UK
        string ProductName
        int CategoryID FK
        int SupplierID FK
        decimal UnitPrice
    }
    INVENTORY {
        int InventoryID PK
        int ProductID FK_UK
        int Quantity
        datetime LastUpdated
    }
    CUSTOMERS {
        int CustomerID PK
        string FullName
        string Email UK
    }
    PRODUCT_REVIEWS {
        int ReviewID PK
        int ProductID FK
        int CustomerID FK
        int Rating
        string ReviewText
        date ReviewDate
    }
```

## Normalisation to 3NF
- **1NF:** Each field stores one value; repeating product/review groups are separated into rows.
- **2NF:** Each table has a primary key, and non-key attributes depend on the whole key. Review-specific data is stored in ProductReviews.
- **3NF:** Category, supplier and customer details are stored separately. Product rows hold only product details and their foreign keys; inventory quantity is stored separately.

## Anomalies avoided
- **Update:** A supplier email is changed once in Suppliers, not in every product row.
- **Insert:** A category or supplier can be added before a product is created.
- **Delete:** Deleting a review does not delete its customer or product.
