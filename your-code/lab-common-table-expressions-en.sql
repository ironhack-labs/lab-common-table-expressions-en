-- Q1.
WITH cte_products_more_50 AS (
   SELECT ProductName, Unit FROM Products WHERE price > 50
)
-- main query using the cte
SELECT * FROM cte_products_more_50;

-- Q2.
WITH cte_products_units_sold AS (
	SELECT ProductID, SUM(quantity) as unit_sold FROM OrderDetails GROUP BY ProductID ORDER BY unit_sold DESC
)
SELECT p.ProductID, p.ProductName, (p.Price * us.unit_sold) as  TotalRevenue FROM Products as p
	INNER JOIN cte_products_units_sold as us ON p.ProductID = us.ProductID
ORDER BY TotalRevenue DESC
Limit 5; -- To fit with the request
--Limit 6; -- To validate

-- Q3.
WITH cte_numprod_category AS (
	SELECT CategoryID, COUNT(ProductID) as num_prods FROM Products  GROUP BY CategoryID
)
SELECT c.CategoryName, nc.num_prods FROM Categories as c
	INNER JOIN cte_numprod_category as nc ON c.CategoryID = nc.CategoryID
ORDER BY nc.num_prods DESC
LIMIT 5;

-- Q4. 
WITH cte_meanquantity_category AS (
	SELECT p.CategoryID, ROUND(AVG(quantity),4) as order_quantity 
	FROM OrderDetails as o
		INNER JOIN Products AS p on o.ProductID = p.ProductID
	GROUP BY p.CategoryID
)
SELECT c.CategoryName, mc.order_quantity FROM Categories as c
	INNER JOIN cte_meanquantity_category as mc ON c.CategoryID = mc.CategoryID
ORDER BY c.CategoryName ASC;

-- Q5. 
WITH cte_avg_order_price AS (
	SELECT o.OrderID, o.CustomerID, ROUND(AVG(p.Price * od.Quantity), 4) AvgOrderAmount
	FROM OrderDetails as od
		INNER JOIN Orders AS o on od.OrderID = o.OrderID
		INNER JOIN Products AS p on od.ProductID = p.ProductID
	GROUP BY o.CustomerID
)
SELECT c.CustomerID, c.CustomerName, op.AvgOrderAmount
FROM Customers as c
	INNER JOIN cte_avg_order_price AS op ON c.CustomerID = op.CustomerID
GROUP BY c.CustomerID
ORDER BY AvgOrderAmount DESC;

-- Q6.
WITH cte_products_sold_1997 AS (
	SELECT OrderDetails.ProductID, SUM(Quantity) as TotalSales 
	FROM Orders
		INNER JOIN OrderDetails ON Orders.OrderID = OrderDetails.OrderID
	WHERE date(OrderDate) >= '1997-01-01' AND date(OrderDate) < '1998-01-01'
	GROUP BY OrderDetails.ProductID
)
SELECT Products.ProductName, cte_products_sold_1997.TotalSales
FROM Products
	INNER JOIN cte_products_sold_1997 ON Products.ProductID = cte_products_sold_1997.ProductID
ORDER BY cte_products_sold_1997.TotalSales DESC;