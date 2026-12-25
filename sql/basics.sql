USE WorkOrderPractice
GO

SELECT * FROM dbo.WorkOrders
WHERE Status = 'Open';

SELECT * FROM dbo.WorkOrders
WHERE Priority = 'High' AND Status != 'Complete'
ORDER BY DueDate ASC;

SELECT * FROM dbo.WorkOrders
WHERE DueDate IS NULL;

SELECT Title, Priority, DueDate FROM dbo.WorkOrders
WHERE Status <> 'Complete'
ORDER BY CASE Priority 
	WHEN 'Low' THEN 1
	WHEN 'Medium' THEN 2
	WHEN 'High' THEN 3
END DESC, DueDate ASC;