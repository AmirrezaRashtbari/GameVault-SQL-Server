/*
 Triggers for event auditing and modification timestamps.
*/
USE GameVaultDB;
GO

CREATE OR ALTER TRIGGER catalog.trg_Games_UpdateTimestamp
ON catalog.Games
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;

    UPDATE g
    SET UpdatedAt=SYSUTCDATETIME()
    FROM catalog.Games AS g
    INNER JOIN inserted AS i ON i.GameID=g.GameID;
END;
GO

CREATE OR ALTER TRIGGER library.trg_UserGames_Audit
ON library.UserGames
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO audit.ActivityLogs(UserID,ActionName,EntityName,EntityID,Details)
    SELECT COALESCE(i.UserID,d.UserID),
           CASE WHEN d.UserGameID IS NULL THEN N'LIBRARY_INSERT'
                WHEN i.UserGameID IS NULL THEN N'LIBRARY_DELETE'
                ELSE N'LIBRARY_UPDATE' END,
           N'UserGames',
           CONVERT(NVARCHAR(100),COALESCE(i.UserGameID,d.UserGameID)),
           CONCAT(N'GameID=',COALESCE(i.GameID,d.GameID))
    FROM inserted AS i
    FULL OUTER JOIN deleted AS d ON d.UserGameID=i.UserGameID;
END;
GO
