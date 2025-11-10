CREATE OR ALTER VIEW dbo.vw_ProductStockStatus AS
SELECT 
    ProductId,
    ProductName,
    Category,
    UnitsInStock,
    CASE 
        WHEN UnitsInStock <= 5 THEN 'Low Stock'
        WHEN UnitsInStock BETWEEN 6 AND 20 THEN 'Moderate'
        ELSE 'In Stock'
    END AS StockStatus
FROM dbo.Products;
