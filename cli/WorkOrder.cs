namespace WorkOrderTracker;

public enum WorkOrderStatus { Open, InProgress, Complete }
public enum Priority { Low, Medium, High }

public record WorkOrder
(
    int OrderId,
    string Title,
    string? Description,
    WorkOrderStatus Status,
    Priority Priority,
    DateTime CreatedAt,
    DateTime? DueDate = null
);

public interface IRepository<T> where T : class
{
    T Add(T item);
    T? GetById(int itemId);
    IEnumerable<T> GetAll();
    T Update(T updatedItem);
    void Delete(int itemId);
}

public class WorkOrderRepository : IRepository<WorkOrder>
{
    private readonly List<WorkOrder> _workOrders = new();


    public WorkOrder Add(WorkOrder workOrder)
    {
        _workOrders.Add(workOrder);
        return workOrder;
    }

    public WorkOrder? GetById(int orderId)
    {
        return _workOrders.Find(order => order.OrderId == orderId);
    }

    public IEnumerable<WorkOrder> GetAll()
    {
        return _workOrders;
    }

    public WorkOrder Update(WorkOrder updatedOrder)
    {
        int orderIndex = _workOrders.FindIndex(order => order.OrderId == updatedOrder.OrderId);
        if(orderIndex == -1)
        {
            throw new KeyNotFoundException($"Work order {orderIndex} not found");
        }
        return _workOrders[orderIndex] = updatedOrder;
    }

    public void Delete(int orderId)
    {
        var order = _workOrders.Find(order => order.OrderId == orderId);
        if(order != null)
        {
            _workOrders.Remove(order);
        }
    }

}
