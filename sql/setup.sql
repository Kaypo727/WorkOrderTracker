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

CREATE TABLE dbo.Assets(
	AssetID int IDENTITY(1,1) PRIMARY KEY NOT NULL,
	AssetName varchar(50) NOT NULL,
	CustomerID int NOT NULL,
	CONSTRAINT FK_Assets_CustomerID FOREIGN KEY (CustomerID)
	REFERENCES dbo.Customers(CustomerID));

CREATE TABLE dbo.Technicians(
	TechnicianID int IDENTITY(1,1) PRIMARY KEY NOT NULL,
	TechnicianName varchar(50) NOT NULL);

ALTER TABLE dbo.WorkOrders
	ADD AssetID int NULL,
	CONSTRAINT FK_WorkOrders_AssetID FOREIGN KEY (AssetID)
	REFERENCES dbo.Assets(AssetID),
	TechnicianID int NULL,
	CONSTRAINT FK_WorkOrders_TechnicianID FOREIGN KEY (TechnicianID)
	REFERENCES dbo.Technicians(TechnicianID);

INSERT INTO dbo.Technicians (TechnicianName)
VALUES
    ('Dana Reyes'),
    ('Marcus Hill'),
    ('Priya Shah'),
    ('Owen Clark');

INSERT INTO dbo.Assets (AssetName, CustomerID)
VALUES
    ('Exam room sink', 1),
    ('Front door', 1),
    ('Elevator', 2),
    ('Furnace', 2),
    ('Parking lot gate', 2),
    ('Car lift', 3),
    ('Shop sign', 3),
    ('Walk-in cooler', 4);

SELECT * FROM dbo.WorkOrders;
SELECT * FROM dbo.Assets;
SELECT * FROM dbo.Technicians;

BEGIN TRANSACTION;

UPDATE dbo.WorkOrders SET AssetID = 1 WHERE OrderID = 2;
UPDATE dbo.WorkOrders SET AssetID = 2 WHERE OrderID = 3;
UPDATE dbo.WorkOrders SET AssetID = 3 WHERE OrderID = 4;
UPDATE dbo.WorkOrders SET AssetID = 4 WHERE OrderID = 6;
UPDATE dbo.WorkOrders SET AssetID = 5 WHERE OrderID = 7;
UPDATE dbo.WorkOrders SET AssetID = 6 WHERE OrderID = 8;
UPDATE dbo.WorkOrders SET AssetID = 7 WHERE OrderID = 9;

UPDATE dbo.WorkOrders SET TechnicianID = 1 WHERE OrderID IN (1,3,6);
UPDATE dbo.WorkOrders SET TechnicianID = 2 WHERE OrderID IN (2,4,5);
UPDATE dbo.WorkOrders SET TechnicianID = 3 WHERE OrderID IN (7,10);

SELECT * FROM dbo.WorkOrders;

COMMIT;