/*  1. Write a CTE that lists the names and quantities of products with a unit price greater than $50. */
WITH HighValueProducts AS (
    SELECT 
        ProductName, 
        QuantityPerUnit AS Unit
    FROM 
        Products
    WHERE 
        UnitPrice > 50
)
SELECT * FROM HighValueProducts;

/* 2. What are the top 5 most profitable products? */
WITH ProductRevenue AS (
    SELECT 
        p.ProductID, 
        p.ProductName, 
        SUM(od.UnitPrice * od.Quantity) AS TotalRevenue
    FROM 
        Products AS p
    INNER JOIN 
        "Order Details" AS od ON p.ProductID = od.ProductID
    GROUP BY 
        p.ProductID, 
        p.ProductName
)
SELECT 
    ProductID, 
    ProductName, 
    ROUND(TotalRevenue, 0) AS TotalRevenue
FROM 
    ProductRevenue
ORDER BY 
    TotalRevenue DESC
LIMIT 5;


-- 3. Top 5 Categories by Product Count

WITH CategoryCounts AS (
    SELECT c.CategoryName, COUNT(p.ProductID) AS ProductCount
    FROM Categories c
    JOIN Products p ON c.CategoryID = p.CategoryID
    GROUP BY c.CategoryName
)
SELECT * FROM CategoryCounts
ORDER BY ProductCount DESC
LIMIT 5;

-- 4. Average Order Quantity per Category

WITH CategoryAvg AS (
    SELECT c.CategoryName, AVG(od.Quantity) AS AvgOrderQuantity
    FROM Categories c
    JOIN Products p ON c.CategoryID = p.CategoryID
    JOIN OrderDetails od ON p.ProductID = od.ProductID
    GROUP BY c.CategoryName
)
SELECT CategoryName, ROUND(AvgOrderQuantity, 4) AS AvgOrderQuantity
FROM CategoryAvg;

-- 5. Average Order Amount per Customer

WITH OrderTotals AS (
    -- Calculate total for each specific order
    SELECT 
        o.CustomerID, 
        o.OrderID, 
        SUM(od.UnitPrice * od.Quantity) AS OrderAmount
    FROM Orders o
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    GROUP BY o.OrderID
),
CustomerAverages AS (
    -- Average those order totals per customer
    SELECT 
        ot.CustomerID, 
        c.CustomerName, 
        AVG(ot.OrderAmount) AS AvgOrderAmount
    FROM OrderTotals ot
    JOIN Customers c ON ot.CustomerID = c.CustomerID
    GROUP BY ot.CustomerID
)
SELECT * FROM CustomerAverages
ORDER BY AvgOrderAmount DESC;