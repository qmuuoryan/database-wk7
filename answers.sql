-- Database Design and Normalization Assignment
-- Student: [Your Name]
-- Date: [Current Date]

-- ========================================
-- Question 1: Achieving 1NF (First Normal Form)
-- ========================================
-- Task: Transform the ProductDetail table into 1NF by eliminating multiple values in the Products column

-- Original table structure (NOT in 1NF):
-- ProductDetail table:
-- OrderID | CustomerName | Products
-- 101     | John Doe     | Laptop, Mouse
-- 102     | Jane Smith   | Tablet, Keyboard, Mouse
-- 103     | Emily Clark  | Phone

-- Step 1: Create the normalized table structure for 1NF
CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100),
    PRIMARY KEY (OrderID, Product)
);

-- Step 2: Insert the normalized data (each product in a separate row)
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product) VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse'),
(103, 'Emily Clark', 'Phone');

-- Query to view the 1NF table
SELECT * FROM ProductDetail_1NF
ORDER BY OrderID, Product;

-- Note: 1NF is achieved because:
-- 1. Each column contains atomic (single) values
-- 2. No repeating groups or arrays in any column
-- 3. Each row is unique


-- ========================================
-- Question 2: Achieving 2NF (Second Normal Form)
-- ========================================
-- Task: Transform the OrderDetails table into 2NF by removing partial dependencies

-- Original table structure (in 1NF but NOT in 2NF):
-- OrderDetails table:
-- OrderID | CustomerName | Product  | Quantity
-- 101     | John Doe     | Laptop   | 2
-- 101     | John Doe     | Mouse    | 1
-- 102     | Jane Smith   | Tablet   | 3
-- 102     | Jane Smith   | Keyboard | 1
-- 102     | Jane Smith   | Mouse    | 2
-- 103     | Emily Clark  | Phone    | 1

-- Problem: CustomerName depends only on OrderID (partial dependency)
-- Solution: Split into two tables to achieve 2NF

-- Step 1: Create Orders table (for OrderID -> CustomerName dependency)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Step 2: Create OrderItems table (for the remaining attributes)
CREATE TABLE OrderItems (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Step 3: Insert data into Orders table
INSERT INTO Orders (OrderID, CustomerName) VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Step 4: Insert data into OrderItems table
INSERT INTO OrderItems (OrderID, Product, Quantity) VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- Query to view the 2NF structure (joining both tables)
SELECT 
    o.OrderID,
    o.CustomerName,
    oi.Product,
    oi.Quantity
FROM Orders o
JOIN OrderItems oi ON o.OrderID = oi.OrderID
ORDER BY o.OrderID, oi.Product;

-- Query to view Orders table
SELECT * FROM Orders ORDER BY OrderID;

-- Query to view OrderItems table
SELECT * FROM OrderItems ORDER BY OrderID, Product;


-- ========================================
-- Summary of Normalization Rules Applied:
-- ========================================

-- 1NF Requirements (Applied in Question 1):
-- • Eliminate repeating groups
-- • Each column contains atomic values
-- • Each row is unique
-- • Order of rows and columns doesn't matter

-- 2NF Requirements (Applied in Question 2):
-- • Must be in 1NF first
-- • Remove partial dependencies
-- • Every non-key attribute must fully depend on the entire primary key
-- • If composite primary key exists, non-key attributes should depend on ALL parts of the key

-- Benefits of Normalization:
-- • Reduces data redundancy
-- • Eliminates update anomalies
-- • Ensures data consistency
-- • Optimizes storage space
-- • Improves data integrity