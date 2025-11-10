CREATE OR ALTER FUNCTION dbo.fn_GetCustomerTotal(@CustomerId INT)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @Total DECIMAL(10,2);

    SELECT @Total = SUM(TotalAmount)
    FROM dbo.Orders
    WHERE CustomerId = @CustomerId;

    RETURN ISNULL(@Total, 0);
END;
