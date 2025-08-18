## 1. Write a CTE that lists the names and quantities of products with a unit price greater than $50.
WITH prod_cte AS (
	SELECT ProductName, Unit
    FROM Products
    WHERE Price > 50
)
SELECT * FROM prod_cte;

## 2. What are the top 5 most profitable products?
SELECT ProductID, ProductName, SUM(Price * Quantity )AS TotalRevenue
FROM Products
INNER JOIN OrderDetails USING(ProductID)
GROUP BY ProductID
ORDER BY TotalRevenue DESC
LIMIT 5;

## 3. Write a CTE that lists the top 5 categories by the number of products they have.
WITH top5_categories AS (
	SELECT CategoryName, COUNT(ProductID) AS ProductCount
    FROM Categories
    INNER JOIN Products USING(CategoryID)
    GROUP BY CategoryID
    ORDER BY COUNT(ProductID) DESC
    LIMIT 5
)
SELECT * FROM top5_categories;

## 4. Write a CTE that shows the average order quantity for each product category.
WITH avg_qty_per_product AS(
	SELECT CategoryName, AVG(Quantity) AS AvgOrderQuantity
    FROM Categories
    INNER JOIN Products USING(CategoryID)
    INNER JOIN OrderDetails USING(ProductID)
    GROUP BY CategoryName
)
SELECT * FROM avg_qty_per_product;

# 5. Create a CTE to calculate the average order amount for each customer.
WITH avg_order AS (
	SELECT CustomerID, CustomerName, AVG(Price * Quantity) AS AvgOrderAmount
    FROM Customers
    INNER JOIN Orders USING(CustomerID)
    INNER JOIN OrderDetails USING(OrderID)
    INNER JOIN Products USING(ProductID)
    GROUP BY CustomerID
    ORDER BY AvgOrderAmount DESC
)
SELECT * FROM avg_order;

## 6. Sales Analysis with CTEs
## Assume we have the Northwind database which contains tables like Orders, OrderDetails, and Products. 
## Create a CTE that calculates the total sales for each product in the year 1997.
WITH sales_analysis AS (
	SELECT ProductName, SUM(Quantity) AS TotalSales
    FROM Products
    INNER JOIN OrderDetails USING(ProductID)
    INNER JOIN Orders USING(OrderID)
    WHERE OrderDate Like "1997%"
    GROUP BY ProductID
    ORDER BY TotalSales DESC
)
SELECT * FROM sales_analysis;
    