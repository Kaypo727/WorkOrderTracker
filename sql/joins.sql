USE WorkOrderPractice
GO

SELECT c.CustomerName, wo.Title, wo.Status 
FROM dbo.Customers AS c
LEFT JOIN dbo.WorkOrders AS wo
ON wo.CustomerID = c.CustomerID;

SELECT c.CustomerName 
FROM dbo.Customers AS c
LEFT JOIN dbo.WorkOrders AS wo
ON wo.CustomerID = c.CustomerID
WHERE wo.OrderID IS NULL;

SELECT c.CustomerName, wo.Title 
FROM dbo.Customers AS c
INNER JOIN dbo.WorkOrders AS wo
ON wo.CustomerID = c.CustomerID;

SELECT c.CustomerName, wo.Title, wo.DueDate 
FROM dbo.Customers AS c
INNER JOIN dbo.WorkOrders AS wo
ON wo.CustomerID = c.CustomerID
WHERE wo.Status <> 'Complete' AND wo.Priority = 'High'
ORDER BY wo.DueDate ASC;

SELECT c.CustomerName, COUNT(wo.OrderID) AS order_count 
FROM dbo.Customers AS c
LEFT JOIN dbo.WorkOrders AS wo
ON wo.CustomerID = c.CustomerID
GROUP BY c.CustomerName; 

SELECT c.CustomerName, COUNT(wo.OrderID) AS order_count 
FROM dbo.Customers AS c
LEFT JOIN dbo.WorkOrders AS wo
ON wo.CustomerID = c.CustomerID
GROUP BY c.CustomerName
HAVING Count(wo.OrderID) > 3;

SELECT c.CustomerName, COUNT(wo.OrderID) AS order_count 
FROM dbo.Customers AS c
INNER JOIN dbo.WorkOrders AS wo
ON wo.CustomerID = c.CustomerID
WHERE wo.Status != 'Complete'
GROUP BY c.CustomerName
HAVING Count(wo.OrderID) >= 2;