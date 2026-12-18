namespace tests;

using WorkOrderTracker;

public class WorkOrderRepositoryTests
{
    public static WorkOrder CreateTestOrder(int orderId)
    {
        return new WorkOrder(
            OrderId: orderId,
            Title: "Replace hallway light",
            Description: "Bulb flickers near room 204",
            Status: WorkOrderStatus.Open,
            Priority: Priority.Medium,
            CreatedAt: new DateTime(2026, 12, 17),
            DueDate: new DateTime(2026, 12, 20)
        );
    }
    public static WorkOrderRepository CreateTestRepository()
    {
        return new WorkOrderRepository();
    }

    [Fact]
    public void AddedIsFound()
    {
        var repository = CreateTestRepository();
        var order = CreateTestOrder(1);

        repository.Add(order);

        Assert.Equal(order, repository.GetById(1));
    }

    [Fact]
    public void NotFoundIsNull()
    {
        var repository = CreateTestRepository();

        Assert.Null(repository.GetById(2));
    }

    [Fact]
    public void GetAllReturnsEmptyRepository()
    {
        var repository = CreateTestRepository();

        Assert.Empty(repository.GetAll());
    }

    [Fact]
    public void GetAllReturnsAll()
    {
        var repository = CreateTestRepository();
        var order1 = CreateTestOrder(1);
        var order2 = CreateTestOrder(2);
        repository.Add(order1);
        repository.Add(order2);

        var allOrders = repository.GetAll();
        Assert.Contains(order1, allOrders);
        Assert.Contains(order2, allOrders);
    }

    [Fact]
    public void UpdatedValueGetById()
    {
        var repository = CreateTestRepository();
        var order = CreateTestOrder(1);
        repository.Add(order);

        var updatedOrder = order with { Priority = Priority.Low };
        repository.Update(updatedOrder);
        
        var fetchedOrder = repository.GetById(1);
        Assert.Equal(updatedOrder, fetchedOrder);
    }

    [Fact]
    public void UpdateThrowsException()
    {
        var repository = CreateTestRepository();
        var order = CreateTestOrder(1);

        Assert.Throws<KeyNotFoundException>(() => repository.Update(order));
    }

    [Fact]
    public void DeletedOrderReturnsNull()
    {
        var repository = CreateTestRepository();
        var order = CreateTestOrder(1);
        repository.Add(order);
        
        repository.Delete(1);

        Assert.Null(repository.GetById(1));
    }

    [Fact]
    public void DeleteDoesNothingToOrderNotFound()
    {
        var repository = CreateTestRepository();
        var order = CreateTestOrder(1);
        repository.Add(order);

        //Test will fail if an exception is thrown
        repository.Delete(2);

        Assert.Single(repository.GetAll());
    }

}
