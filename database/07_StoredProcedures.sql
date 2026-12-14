/*
 Stored procedures with transaction management and error handling.
*/
USE GameVaultDB;
GO

CREATE OR ALTER PROCEDURE library.usp_AddGameToLibrary
    @UserID INT,
    @GameID INT,
    @AcquisitionType NVARCHAR(20) = N'Free'
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF NOT EXISTS (SELECT 1 FROM core.Users WHERE UserID=@UserID AND IsActive=1)
        THROW 51001, N'The user does not exist or the account is inactive.', 1;
    IF NOT EXISTS (SELECT 1 FROM catalog.Games WHERE GameID=@GameID AND IsPublished=1)
        THROW 51002, N'The requested game does not exist or has not been published.', 1;
    IF EXISTS (SELECT 1 FROM library.UserGames WHERE UserID=@UserID AND GameID=@GameID)
        THROW 51003, N'This game is already in the user's library.', 1;
    IF @AcquisitionType NOT IN (N'Purchase',N'Free',N'Gift',N'Key')
        THROW 51004, N'The acquisition type is invalid.', 1;

    INSERT INTO library.UserGames(UserID,GameID,AcquisitionType)
    VALUES(@UserID,@GameID,@AcquisitionType);

    INSERT INTO audit.ActivityLogs(UserID,ActionName,EntityName,EntityID,Details)
    VALUES(@UserID,N'ADD_TO_LIBRARY',N'UserGames',CONVERT(NVARCHAR(100),SCOPE_IDENTITY()),N'Game added to digital library.');
END;
GO

CREATE OR ALTER PROCEDURE library.usp_AddToWishlist
    @UserID INT,
    @GameID INT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM core.Users WHERE UserID=@UserID AND IsActive=1)
        THROW 51011, N'The user does not exist or the account is inactive.', 1;
    IF NOT EXISTS (SELECT 1 FROM catalog.Games WHERE GameID=@GameID AND IsPublished=1)
        THROW 51012, N'The requested game does not exist or has not been published.', 1;
    IF EXISTS (SELECT 1 FROM library.Wishlists WHERE UserID=@UserID AND GameID=@GameID)
        THROW 51013, N'This game is already on the wishlist.', 1;

    INSERT INTO library.Wishlists(UserID,GameID) VALUES(@UserID,@GameID);
END;
GO

CREATE OR ALTER PROCEDURE library.usp_SubmitReview
    @UserID INT,
    @GameID INT,
    @Rating TINYINT,
    @ReviewTitle NVARCHAR(120)=NULL,
    @ReviewText NVARCHAR(2000)=NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM library.UserGames WHERE UserID=@UserID AND GameID=@GameID AND LicenseStatus=N'Active')
        THROW 51021, N'Only users who own this game can submit a review.', 1;
    IF @Rating NOT BETWEEN 1 AND 10
        THROW 51022, N'The rating must be between 1 and 10.', 1;
    IF EXISTS (SELECT 1 FROM library.Reviews WHERE UserID=@UserID AND GameID=@GameID)
        UPDATE library.Reviews
        SET Rating=@Rating, ReviewTitle=@ReviewTitle, ReviewText=@ReviewText,
            UpdatedAt=SYSUTCDATETIME(), IsVisible=1
        WHERE UserID=@UserID AND GameID=@GameID;
    ELSE
        INSERT INTO library.Reviews(UserID,GameID,Rating,ReviewTitle,ReviewText)
        VALUES(@UserID,@GameID,@Rating,@ReviewTitle,@ReviewText);
END;
GO

CREATE OR ALTER PROCEDURE commerce.usp_PurchaseGame
    @UserID INT,
    @GameID INT,
    @CurrencyCode CHAR(3)='USD'
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @Price DECIMAL(10,2), @TransactionID BIGINT;
    BEGIN TRY
        BEGIN TRANSACTION;

        IF NOT EXISTS (SELECT 1 FROM core.Users WITH (UPDLOCK,HOLDLOCK) WHERE UserID=@UserID AND IsActive=1)
            THROW 51031, N'The user does not exist or the account is inactive.', 1;

        SELECT @Price=ListPrice
        FROM catalog.Games WITH (UPDLOCK,HOLDLOCK)
        WHERE GameID=@GameID AND IsPublished=1;

        IF @Price IS NULL THROW 51032, N'This game is not available for purchase.', 1;
        IF EXISTS (SELECT 1 FROM library.UserGames WHERE UserID=@UserID AND GameID=@GameID)
            THROW 51033, N'This user already owns this game.', 1;

        INSERT INTO commerce.Transactions(UserID,CurrencyCode,Subtotal,DiscountAmount,PaymentStatus)
        VALUES(@UserID,@CurrencyCode,@Price,0,N'Completed');

        SET @TransactionID = SCOPE_IDENTITY();

        INSERT INTO commerce.TransactionItems(TransactionID,GameID,UnitPrice)
        VALUES(@TransactionID,@GameID,@Price);

        INSERT INTO library.UserGames(UserID,GameID,AcquisitionType)
        VALUES(@UserID,@GameID,CASE WHEN @Price=0 THEN N'Free' ELSE N'Purchase' END);

        INSERT INTO audit.ActivityLogs(UserID,ActionName,EntityName,EntityID,Details)
        VALUES(@UserID,N'PURCHASE_GAME',N'Transactions',CONVERT(NVARCHAR(100),@TransactionID),
               CONCAT(N'GameID=',@GameID,N'; Amount=',@Price,N' ',@CurrencyCode));

        COMMIT TRANSACTION;
        SELECT @TransactionID AS TransactionID;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

CREATE OR ALTER PROCEDURE catalog.usp_SearchGames
    @SearchTerm NVARCHAR(160)=NULL,
    @GenreID INT=NULL,
    @PlatformID INT=NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT DISTINCT g.GameID,g.Title,g.ReleaseDate,g.ListPrice,
           p.PublisherName,d.DeveloperName
    FROM catalog.Games AS g
    LEFT JOIN catalog.Publishers AS p ON p.PublisherID=g.PublisherID
    LEFT JOIN catalog.Developers AS d ON d.DeveloperID=g.DeveloperID
    LEFT JOIN catalog.GameGenres AS gg ON gg.GameID=g.GameID
    LEFT JOIN catalog.GamePlatforms AS gp ON gp.GameID=g.GameID
    WHERE g.IsPublished=1
      AND (@SearchTerm IS NULL OR g.Title LIKE N'%'+@SearchTerm+N'%')
      AND (@GenreID IS NULL OR gg.GenreID=@GenreID)
      AND (@PlatformID IS NULL OR gp.PlatformID=@PlatformID)
    ORDER BY g.Title;
END;
GO
