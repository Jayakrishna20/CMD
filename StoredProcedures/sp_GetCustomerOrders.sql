CREATE OR ALTER PROCEDURE dbo.sp_GetCustomerOrders
    @CustomerId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT o.OrderId, o.OrderDate, o.TotalAmount,
           i.ProductId, p.ProductName, i.Quantity, i.UnitPrice
    FROM dbo.Orders o
    JOIN dbo.OrderItems i ON o.OrderId = i.OrderId
    JOIN dbo.Products p ON i.ProductId = p.ProductId
    WHERE o.CustomerId = @CustomerId
    ORDER BY o.OrderDate DESC;
END;
