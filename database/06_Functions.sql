/*
 Reusable scalar-valued functions.
*/
USE GameVaultDB;
GO
CREATE OR ALTER FUNCTION library.fn_GetUserLibraryCount (@UserID INT)
RETURNS INT
AS
BEGIN
    DECLARE @Result INT;
    SELECT @Result = COUNT(*) FROM library.UserGames
    WHERE UserID = @UserID AND LicenseStatus = N'Active';
    RETURN COALESCE(@Result, 0);
END;
GO

CREATE OR ALTER FUNCTION library.fn_GetGameAverageRating (@GameID INT)
RETURNS DECIMAL(4,2)
AS
BEGIN
    DECLARE @Result DECIMAL(4,2);
    SELECT @Result = CAST(AVG(CAST(Rating AS DECIMAL(5,2))) AS DECIMAL(4,2))
    FROM library.Reviews WHERE GameID = @GameID AND IsVisible = 1;
    RETURN @Result;
END;
GO
