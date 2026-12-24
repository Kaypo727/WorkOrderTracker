using WorkOrderTracker;

void PrintOrders(IEnumerable<WorkOrder> orderQuery)
{
    foreach (var order in orderQuery)
    {
        Console.WriteLine(order);
    }
}

void AwaitExit()
{
    while (true)
    {
        Console.WriteLine("Type return to go back or exit to exit");
        string? input = Console.ReadLine();
        if (input == "return")
        {
            continue;
        } else if (input == "exit")
        {
            break;    
        }
        else
        {
            Console.WriteLine("Invalid option please try again");
        }
    }
}

string path = "cli/work-orders.json";

Console.WriteLine($"Loading {path}");
List<WorkOrder> orders = await WorkOrderLoader.LoadAsync(path);

WorkOrderRepository repository = new();
foreach (WorkOrder order in orders)
{
    repository.Add(order);
}

Console.WriteLine("Loaded repository");

WorkOrderQueries query = new(repository);

while (true)
{
    Console.WriteLine("\nPlease Select an operation");

    Console.WriteLine("1. View orders by due date\n2. View overdue orders\n3. View orders by priority\n4. Group orders by status");
    Console.WriteLine("5. Search orders\n6. View most urgent orders\n");

    Console.WriteLine("Type the number correlating with your operation to proceed\nType exit to exit\n");
    string? input = Console.ReadLine();
    if(input == null)
    {
        Console.WriteLine("Please enter a number\n");
    } else if (input.Equals("exit", StringComparison.OrdinalIgnoreCase))
    {
        break;
    } else if(input == "1")
    {
        PrintOrders(query.GetOpenByDueDate());
        AwaitExit();
    }else if(input == "2")
    {
        PrintOrders(query.GetOverdue(DateTime.Now));
        AwaitExit();
    } else if(input == "3")
    {
        Console.WriteLine("What priority would you like to see\n1. Low\n2. Medium\n3. High\n");
        string? priority = Console.ReadLine();
        Priority p; 
        if(priority == null)
        {
            continue;
        }
        
        if (priority == "1") 
        {
            p = Priority.Low;
        } else if (priority == "2")
        {
            p = Priority.Medium;
        } else if (priority == "3")
        {
            p = Priority.High;
        } else
        {
            Console.WriteLine("Invalid arguments\n\n");
            continue;
        }
            
        PrintOrders(query.GetByPriority(p));
        AwaitExit();

    } else if(input == "4")
    {
        var groups = query.GroupByStatus();
        foreach (var group in groups)
        {
            Console.WriteLine($"Status: {group.Key}");
            PrintOrders(group);
        }
        AwaitExit();
    } else if(input == "5")
    {
        Console.WriteLine("Search: ");
        string? search = Console.ReadLine();
        if(search == null)
        {
            Console.WriteLine("\nInvalid search");
            continue;
        }
        PrintOrders(query.Search(search));
        AwaitExit();
    } else if(input == "6")
    {
        Console.WriteLine("How many orders would you like to show?\n");
        string? number = Console.ReadLine();
        
        if (number == null)
        {
            Console.WriteLine("\nInvalid number\n");
            continue;
        }
        if (int.TryParse(number, out int n))
        {
            PrintOrders(query.GetTopUrgent(n));
            AwaitExit();
        } else
        {
            Console.WriteLine("Invalid arguments, must be only a number");
            continue;
        }
        
    } else
    {
        Console.WriteLine("Invalid operation please try again\n\n");
    }

} 