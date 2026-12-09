
USE SoundHouseMusic;
GO

/* REPORT 1: Total revenue per month grouped by customer. */

SELECT
    YEAR(o.OrderDate) AS SalesYear,
    MONTH(o.OrderDate) AS SalesMonth,
    c.CustomerID,
    c.FirstName + ' ' + c.LastName AS CustomerName,
    SUM(od.Quantity * od.SalePrice - od.DiscountAmount) AS TotalRevenue
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
WHERE o.OrderStatus = 'Completed'
  AND EXISTS (
      SELECT 1
      FROM Payments p
      WHERE p.OrderID = o.OrderID
        AND p.PaymentStatus = 'Paid'
  )
GROUP BY
    YEAR(o.OrderDate),
    MONTH(o.OrderDate),
    c.CustomerID,
    c.FirstName,
    c.LastName
ORDER BY SalesYear, SalesMonth, CustomerName;
GO


/* REPORT 2: Total revenue per month grouped by product. */

SELECT
    YEAR(o.OrderDate) AS SalesYear,
    MONTH(o.OrderDate) AS SalesMonth,
    pr.ProductID,
    pr.ProductName,
    SUM(od.Quantity * od.SalePrice - od.DiscountAmount) AS TotalRevenue
FROM Orders o
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products pr ON od.ProductID = pr.ProductID
WHERE o.OrderStatus = 'Completed'
  AND EXISTS (
      SELECT 1
      FROM Payments p
      WHERE p.OrderID = o.OrderID
        AND p.PaymentStatus = 'Paid'
  )
GROUP BY
    YEAR(o.OrderDate),
    MONTH(o.OrderDate),
    pr.ProductID,
    pr.ProductName
ORDER BY SalesYear, SalesMonth, pr.ProductName;
GO


/* REPORT 3: Total count of products grouped by category. */

SELECT
    Category,
    COUNT(ProductID) AS ProductCount
FROM Products
GROUP BY Category
ORDER BY Category;
GO


/* REPORT 4: Identify products with low inventory. */

SELECT
    pr.ProductID,
    pr.ProductName,
    pr.Category,
    i.QuantityAvailable
FROM Products pr
INNER JOIN Inventory i ON pr.ProductID = i.ProductID
WHERE i.QuantityAvailable <= 5
ORDER BY i.QuantityAvailable, pr.ProductName;
GO


/* REPORT 5: Total revenue grouped by sales channel. */

SELECT
    o.SalesChannel,
    COUNT(DISTINCT o.OrderID) AS CompletedOrders,
    SUM(od.Quantity * od.SalePrice - od.DiscountAmount) AS TotalRevenue
FROM Orders o
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
WHERE o.OrderStatus = 'Completed'
  AND EXISTS (
      SELECT 1
      FROM Payments p
      WHERE p.OrderID = o.OrderID
        AND p.PaymentStatus = 'Paid'
  )
GROUP BY o.SalesChannel
ORDER BY TotalRevenue DESC;
GO


/* REPORT 6: Top-selling products by quantity sold. */

SELECT TOP 10
    pr.ProductID,
    pr.ProductName,
    pr.Category,
    SUM(od.Quantity) AS TotalQuantitySold,
    SUM(od.Quantity * od.SalePrice - od.DiscountAmount) AS TotalRevenue
FROM OrderDetails od
INNER JOIN Products pr ON od.ProductID = pr.ProductID
INNER JOIN Orders o ON od.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
  AND EXISTS (
      SELECT 1
      FROM Payments p
      WHERE p.OrderID = o.OrderID
        AND p.PaymentStatus = 'Paid'
  )
GROUP BY
    pr.ProductID,
    pr.ProductName,
    pr.Category
ORDER BY TotalQuantitySold DESC, TotalRevenue DESC;
GO


/* REPORT 7: CROSSTAB - Monthly revenue grouped by product category.
   Each month appears as a separate column. */

WITH MonthlyCategoryRevenue AS
(
    SELECT
        pr.Category,
        DATENAME(MONTH, o.OrderDate) AS SalesMonth,
        od.Quantity * od.SalePrice - od.DiscountAmount AS Revenue
    FROM Orders o
    INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
    INNER JOIN Products pr ON od.ProductID = pr.ProductID
    WHERE o.OrderStatus = 'Completed'
      AND YEAR(o.OrderDate) = 2026
      AND EXISTS (
          SELECT 1
          FROM Payments p
          WHERE p.OrderID = o.OrderID
            AND p.PaymentStatus = 'Paid'
      )
)
SELECT
    Category,
    ISNULL([January], 0) AS January,
    ISNULL([February], 0) AS February,
    ISNULL([March], 0) AS March,
    ISNULL([April], 0) AS April,
    ISNULL([May], 0) AS May,
    ISNULL([June], 0) AS June,
    ISNULL([July], 0) AS July,
    ISNULL([August], 0) AS August,
    ISNULL([September], 0) AS September,
    ISNULL([October], 0) AS October,
    ISNULL([November], 0) AS November,
    ISNULL([December], 0) AS December
FROM MonthlyCategoryRevenue
PIVOT
(
    SUM(Revenue)
    FOR SalesMonth IN
    (
        [January], [February], [March], [April],
        [May], [June], [July], [August],
        [September], [October], [November], [December]
    )
) AS MonthlySales
ORDER BY Category;
GO
