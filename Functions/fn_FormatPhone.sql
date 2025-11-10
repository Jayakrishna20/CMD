CREATE OR ALTER FUNCTION dbo.fn_FormatPhone(@Phone NVARCHAR(15))
RETURNS NVARCHAR(20)
AS
BEGIN
    DECLARE @Formatted NVARCHAR(20);

    SET @Formatted = '(' + SUBSTRING(@Phone, 1, 3) + ') ' +
                     SUBSTRING(@Phone, 4, 3) + '-' +
                     SUBSTRING(@Phone, 7, 4);

    RETURN @Formatted;
END;
