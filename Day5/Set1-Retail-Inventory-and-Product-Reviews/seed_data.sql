-- Sample data: at least 10 rows in every table.
-- Run after schema.sql.

INSERT INTO dbo.Categories (CategoryName) VALUES
(N'Electronics'), (N'Home & Kitchen'), (N'Books'), (N'Sports'),
(N'Beauty'), (N'Toys'), (N'Fashion'), (N'Groceries'),
(N'Automotive'), (N'Office Supplies');

INSERT INTO dbo.Suppliers (SupplierName, ContactEmail) VALUES
(N'BrightTech Supplies', N'contact@brighttech.example'),
(N'HomeNeeds Wholesale', N'sales@homeneeds.example'),
(N'PageTurner Distributors', N'orders@pageturner.example'),
(N'ActiveLife Traders', N'hello@activelife.example'),
(N'GlowCare Partners', N'info@glowcare.example'),
(N'PlayWorks Ltd', N'support@playworks.example'),
(N'StyleStreet Supply', N'team@stylestreet.example'),
(N'FreshCart Wholesale', N'orders@freshcart.example'),
(N'AutoHub Parts', N'contact@autohub.example'),
(N'OfficePro Traders', N'sales@officepro.example');

INSERT INTO dbo.Products (SKU, ProductName, CategoryID, SupplierID, UnitPrice) VALUES
(N'EL-001', N'Wireless Mouse', 1, 1, 599.00),
(N'HK-001', N'Steel Water Bottle', 2, 2, 399.00),
(N'BK-001', N'Learning SQL', 3, 3, 550.00),
(N'SP-001', N'Yoga Mat', 4, 4, 799.00),
(N'BE-001', N'Face Moisturizer', 5, 5, 299.00),
(N'TY-001', N'Building Blocks', 6, 6, 499.00),
(N'FA-001', N'Cotton T-Shirt', 7, 7, 450.00),
(N'GR-001', N'Organic Oats', 8, 8, 180.00),
(N'AT-001', N'Car Phone Holder', 9, 9, 350.00),
(N'OF-001', N'Notebook Pack', 10, 10, 120.00);

INSERT INTO dbo.Inventory (ProductID, Quantity) VALUES
(1, 45), (2, 60), (3, 25), (4, 30), (5, 50),
(6, 35), (7, 80), (8, 100), (9, 40), (10, 75);

INSERT INTO dbo.Customers (FullName, Email) VALUES
(N'Aarav Kumar', N'aarav@example.com'),
(N'Ananya Ravi', N'ananya@example.com'),
(N'Kavin Raj', N'kavin@example.com'),
(N'Meera Das', N'meera@example.com'),
(N'Rohan Shah', N'rohan@example.com'),
(N'Sneha Iyer', N'sneha@example.com'),
(N'Vikram Nair', N'vikram@example.com'),
(N'Diya Menon', N'diya@example.com'),
(N'Rahul Bose', N'rahul@example.com'),
(N'Priya Sen', N'priya@example.com');

INSERT INTO dbo.ProductReviews (ProductID, CustomerID, Rating, ReviewText) VALUES
(1, 1, 5, N'Works smoothly and feels comfortable.'),
(2, 2, 4, N'Good quality and easy to carry.'),
(3, 3, 5, N'Clear examples for beginners.'),
(4, 4, 4, N'Good grip for daily workouts.'),
(5, 5, 3, N'Light texture, average packaging.'),
(6, 6, 5, N'Fun and useful building set.'),
(7, 7, 4, N'Comfortable cotton fabric.'),
(8, 8, 5, N'Fresh product and good value.'),
(9, 9, 4, N'Keeps the phone steady.'),
(10, 10, 5, N'Useful notebooks for everyday work.');

-- Verify row counts.
SELECT 'Categories' AS TableName, COUNT(*) AS TotalRows FROM dbo.Categories
UNION ALL SELECT 'Suppliers', COUNT(*) FROM dbo.Suppliers
UNION ALL SELECT 'Products', COUNT(*) FROM dbo.Products
UNION ALL SELECT 'Inventory', COUNT(*) FROM dbo.Inventory
UNION ALL SELECT 'Customers', COUNT(*) FROM dbo.Customers
UNION ALL SELECT 'ProductReviews', COUNT(*) FROM dbo.ProductReviews;
