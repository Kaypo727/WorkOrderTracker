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

        Assert.NotNull(repository.GetById(1));
    }

    [Fact]
    public void NotFoundIsNull()
    {
        var repository = CreateTestRepository();
        var order = CreateTestOrder(1);

        Assert.Null(repository.GetById(2));
    }

    //[Fact]
    //public void GetAllReturnsAll()
    //{
    //    var repository = CreateTestRepository();
    //    var order1 = CreateTestOrder(1);
    //    var order2 = CreateTestOrder(2);
    //}

}
