CREATE OR ALTER PROCEDURE dbo.sp_UpdateProductStock
    @ProductId INT,
    @ChangeAmount INT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Products
    SET UnitsInStock = UnitsInStock + @ChangeAmount
    WHERE ProductId = @ProductId;
END;
