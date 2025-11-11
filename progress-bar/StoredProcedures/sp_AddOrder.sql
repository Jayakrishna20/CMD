CREATE OR ALTER PROCEDURE dbo.sp_AddOrder
    @CustomerId INT,
    @Items dbo.OrderItemType READONLY
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @OrderId INT;

    INSERT INTO dbo.Orders (CustomerId, OrderDate, TotalAmount)
    VALUES (@CustomerId, GETDATE(), 0);

    SET @OrderId = SCOPE_IDENTITY();

    INSERT INTO dbo.OrderItems (OrderId, ProductId, Quantity, UnitPrice)
    SELECT @OrderId, ProductId, Quantity, UnitPrice FROM @Items;

    UPDATE o
    SET o.TotalAmount = (SELECT SUM(Quantity * UnitPrice) FROM dbo.OrderItems WHERE OrderId = o.OrderId)
    FROM dbo.Orders o WHERE o.OrderId = @OrderId;

    SELECT @OrderId AS NewOrderId;
END;
