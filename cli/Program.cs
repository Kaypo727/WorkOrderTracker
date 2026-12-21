using WorkOrderTracker;

string path = "work-orders.json";

Console.WriteLine($"Loading {path}");
List<WorkOrder> orders = await WorkOrderLoader.LoadAsync(path);

WorkOrderRepository repository = new();
foreach (WorkOrder order in orders)
{
    repository.Add(order);
}

Console.WriteLine("Loaded repository");

