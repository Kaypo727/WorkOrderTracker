using System.Text.Json;
using System.Text.Json.Serialization;

namespace WorkOrderTracker;

public static class WorkOrderLoader
{

    public static async Task<List<WorkOrder>> LoadAsync(string path)
    {
        await using FileStream openStream = File.OpenRead(path);

        List<WorkOrder> workOrders = [];
        
        var options = new JsonSerializerOptions
        {
            Converters = { new JsonStringEnumConverter() }
        };

        await foreach (WorkOrder? workOrder in JsonSerializer.DeserializeAsyncEnumerable<WorkOrder>(openStream, options))
        {
            if (workOrder == null)
            {
                continue;
            }
            workOrders.Add(workOrder);
        }
        return workOrders;

    } 
}