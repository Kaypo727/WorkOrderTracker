USE WorkOrderPractice
GO

SELECT *
FROM dbo.WorkOrders;

SELECT wo.Title, c.CustomerName, a.AssetName, t.TechnicianName 
FROM dbo.WorkOrders AS wo
LEFT JOIN dbo.Customers AS c
	ON wo.CustomerID = c.CustomerID
LEFT JOIN dbo.Assets AS a
	ON wo.AssetID = a.AssetID
LEFT JOIN dbo.Technicians AS t
	ON wo.TechnicianID = t.TechnicianID;

SELECT wo.Title, c.CustomerName, wo.Priority, wo.DueDate
FROM dbo.WorkOrders AS wo
LEFT JOIN dbo.Customers AS c
	ON wo.CustomerID = c.CustomerID
WHERE wo.TechnicianID IS NULL AND wo.Status = 'Open';

SELECT *
FROM dbo.WorkOrders AS wo
INNER JOIN dbo.Assets AS a
	ON wo.AssetID = a.AssetID
WHERE wo.CustomerID <> a.CustomerID;

SELECT t.TechnicianName
FROM dbo.Technicians AS t
LEFT JOIN dbo.WorkOrders AS wo
	ON t.TechnicianID = wo.TechnicianID
WHERE wo.OrderID IS NULL;

SELECT a.AssetName 
FROM dbo.Assets AS a
LEFT JOIN dbo.WorkOrders AS wo
	ON a.AssetID = wo.AssetID
WHERE wo.OrderID IS NULL;

SELECT wo.Title, c.CustomerName, wo.DueDate
FROM dbo.WorkOrders AS wo
INNER JOIN dbo.Customers AS c
	ON wo.CustomerID = c.CustomerID
WHERE wo.Status <> 'Complete' AND wo.DueDate < CAST(GETDATE() AS date);

SELECT wo.Status, COUNT(wo.OrderID) AS order_count
FROM dbo.WorkOrders AS wo
GROUP BY wo.Status;

SELECT t.TechnicianName, COUNT(wo.OrderID) AS order_count
FROM dbo.Technicians AS t
LEFT JOIN dbo.WorkOrders AS wo
	ON wo.TechnicianID = t.TechnicianID
GROUP BY t.TechnicianName;

SELECT c.CustomerID, c.CustomerName, COUNT(a.AssetID) AS asset_count
FROM dbo.Customers AS c
LEFT JOIN dbo.Assets AS a
	ON c.CustomerID = a.CustomerID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY asset_count DESC;

SELECT c.CustomerID, c.CustomerName, COUNT(wo.OrderID) AS high_priority_orders
FROM dbo.Customers AS c
LEFT JOIN dbo.WorkOrders AS wo
	ON c.CustomerID = wo.CustomerID
WHERE wo.Priority = 'High'
GROUP BY c.CustomerID, c.CustomerName
HAVING COUNT(wo.OrderID) >= 2;

SELECT t.TechnicianName, COUNT(wo.OrderID) AS incomplete_order_count
FROM dbo.Technicians AS t
LEFT JOIN dbo.WorkOrders AS wo
	ON t.TechnicianID = wo.TechnicianID
	AND wo.Status <> 'Complete'
GROUP BY t.TechnicianName;

SELECT c.CustomerID, c.CustomerName, MIN(wo.DueDate) AS earliest_due_date
FROM dbo.WorkOrders AS wo
INNER JOIN dbo.Customers AS c
	ON wo.CustomerID = c.CustomerID
WHERE wo.Status <> 'Complete'
GROUP BY c.CustomerID, c.CustomerName;

SELECT wo.OrderID, wo.Title, DATEDIFF(day, wo.CreatedAt, GETDATE()) AS days_since_creation
FROM dbo.WorkOrders AS wo
WHERE wo.Status <> 'Complete'
ORDER BY days_since_creation DESC;

SELECT t.TechnicianName, COUNT(DISTINCT wo.CustomerID) AS customer_count
FROM dbo.Technicians AS t
LEFT JOIN dbo.WorkOrders AS wo
	ON wo.TechnicianID = t.TechnicianID
GROUP BY t.TechnicianName;

SELECT wo.CustomerID, wo.Title, wo.CreatedAt
FROM dbo.WorkOrders AS wo
INNER JOIN (
	SELECT CustomerID, MAX(CreatedAt) AS most_recent_date
	FROM dbo.WorkOrders
	GROUP BY CustomerID
) AS newest
	ON wo.CustomerID = newest.CustomerID
	AND wo.CreatedAt = newest.most_recent_date;
