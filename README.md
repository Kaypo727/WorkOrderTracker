# Work Order Tracker

This program loads and organizes work orders from a json file

## It can 
1. View orders by due date
2. View overdue orders
3. View orders by priority
4. Group orders by status
5. Search orders
6. View most urgent orders

## How to run it

1. Download the .NET 10 SDK
2. clone the repository and run the following commands 
```
git clone https://github.com/Kaypo727/WorkOrderTracker.git
cd WorkOrderTracker
dotnet run --project cli
```

## Tests
This repository also has tests which can be run by typing the following
```
dotnet test
```

The tests test the functionality of the repository methods

## How it was made
This project is made up of 4 main files
- `WorkOrder.cs`: Contains the building blocks of the entire project. It defines our enums, the WorkOrder record, an `IRepository<T>` interface, and the WorkOrderRepository class. The interface is designed such that it can be used as a blueprint for other types of repositories not just work orders.
- `WorkOrderLoader.cs`: Contains the logic for loading json objects and turning them into records, to then be added to an in-memory repository, which can then be queried later.
- `WorkOrderQueries.cs`: Contains the WorkOrderQueries class and methods for querying repositories and takes an IRepository instead of a list so that it can be extended to work with a SQL Database.
- `Program.cs`: Holds only its helper methods and the CLI logic, it's just the interface for the user.

## Example Output
Here is an example of what some of the CLI output looks like
```
Loading work-orders.json
Loaded repository

Please Select an operation
1. View orders by due date
2. View overdue orders
3. View orders by priority
4. Group orders by status
5. Search orders
6. View most urgent orders

Type the number correlating with your operation to proceed
Type exit to exit

6
How many orders would you like to show?

3
WorkOrder { OrderId = 9, Title = Broken parking lot gate, Description = Stuck open, Status = Open, Priority = High, CreatedAt = 12/15/2026 7:50:00 AM, DueDate = 12/19/2026 5:00:00 PM }
WorkOrder { OrderId = 4, Title = Server room AC down, Description = Temp over 85F, Status = Open, Priority = High, CreatedAt = 12/19/2026 10:40:00 PM, DueDate = 12/20/2026 9:00:00 AM }
WorkOrder { OrderId = 2, Title = Fix front door lock, Description = , Status = InProgress, Priority = High, CreatedAt = 12/14/2026 1:30:00 PM, DueDate = 12/21/2026 12:00:00 PM }
Type return to go back or exit to exit
```