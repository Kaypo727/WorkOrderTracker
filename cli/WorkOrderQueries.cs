namespace WorkOrderTracker;

public class WorkOrderQueries
{
    private readonly IRepository<WorkOrder> _repository;

    public WorkOrderQueries(IRepository<WorkOrder> repository)
    {
        _repository = repository;
    }

    public IEnumerable<WorkOrder> GetOpenByDueDate()
    {
        IEnumerable<WorkOrder> orderQuery =
                            from order in _repository.GetAll()
                            where order.Status == WorkOrderStatus.Open
                            orderby order.DueDate 
                            select order;
        return orderQuery;
    }

    public IEnumerable<WorkOrder> GetOverdue(DateTime now)
    {
        IEnumerable<WorkOrder> orderQuery =
                            from order in _repository.GetAll()
                            where order.Status != WorkOrderStatus.Complete
                            where order.DueDate < now
                            select order;
        return orderQuery;
    }

    public IEnumerable<WorkOrder> GetByPriority(Priority p)
    {
        IEnumerable<WorkOrder> orderQuery =
                            from order in _repository.GetAll()
                            where order.Priority == p
                            select order;
        return orderQuery;
    }

    public IEnumerable<IGrouping<WorkOrderStatus, WorkOrder>> GroupByStatus()
    {
        IEnumerable<IGrouping<WorkOrderStatus, WorkOrder>> orderQuery =
                            from order in _repository.GetAll()
                            group order by order.Status into newGroup
                            orderby newGroup.Key
                            select newGroup;
        return orderQuery;
    }

    public IEnumerable<WorkOrder> Search(string text)
    {
        IEnumerable<WorkOrder> orderQuery =
                            from order in _repository.GetAll()
                            where order.Title.Contains(text, StringComparison.OrdinalIgnoreCase)
                            select order;
        return orderQuery;
    }

    public IEnumerable<WorkOrder> GetTopUrgent(int n)
    {
        IEnumerable<WorkOrder> orderQuery = (
                            from order in _repository.GetAll()
                            where order.Status != WorkOrderStatus.Complete
                            orderby order.Priority descending, order.DueDate ascending
                            select order).Take(n);
        return orderQuery;
    }
}