USE WorkOrderPractice
GO

CREATE TABLE dbo.Customers(
	CustomerID int IDENTITY(1, 1) PRIMARY KEY NOT NULL,
	CustomerName varchar(50) NOT NULL);

CREATE TABLE dbo.WorkOrders (
	OrderID int IDENTITY(1, 1) PRIMARY KEY NOT NULL,
	CustomerID int NOT NULL,
	CONSTRAINT FK_WorkOrders_CustomerID FOREIGN KEY (CustomerID)
	REFERENCES dbo.Customers(CustomerID),
	Title varchar(50) NOT NULL,
	Description varchar(500) NULL,
	Status varchar(25) NOT NULL CHECK (Status IN ('Open', 'InProgress', 'Complete')),
	Priority varchar(25) NOT NULL CHECK (Priority IN ('Low', 'Medium', 'High')),
	CreatedAt datetime2 NOT NULL,
	DueDate datetime2 NULL);

INSERT INTO dbo.Customers (CustomerName)
VALUES 
	('Maple Street Dental'),
    ('Lakeside Apartments'),
    ('Portage Auto Repair'),
    ('Riverbend Cafe');

INSERT INTO dbo.WorkOrders
VALUES
    (1, 'Replace waiting room lights', 'Two ceiling lights flicker', 'Open', 'Medium', '2026-12-01', '2026-12-30'),
    (1, 'Fix leaking sink', 'Exam room 2', 'InProgress', 'High', '2026-12-10', '2026-12-26'),
    (1, 'Repaint front door', NULL, 'Complete', 'Low', '2026-11-03', '2026-11-20'),
    (2, 'Repair elevator', 'Stops between floors 2 and 3', 'Open', 'High', '2026-12-18', '2026-12-22'),
    (2, 'Replace hallway carpet', NULL, 'Open', 'Low', '2026-11-15', NULL),
    (2, 'Service furnace', 'Yearly check', 'Complete', 'High', '2026-10-05', '2026-10-15'),
    (2, 'Fix parking lot gate', 'Gate stays open', 'InProgress', 'Medium', '2026-12-12', '2027-01-05'),
    (3, 'Inspect car lift', 'Safety inspection', 'Open', 'High', '2026-12-20', '2027-01-08'),
    (3, 'Replace shop sign', NULL, 'Open', 'Low', '2026-12-02', NULL),
    (3, 'Patch roof leak', 'Above bay 1', 'Complete', 'Medium', '2026-11-22', '2026-12-01');