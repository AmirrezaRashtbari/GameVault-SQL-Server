/*
 Verification and demonstration queries.
*/
USE GameVaultDB;
GO

-- 1. Browse the published game catalog.
SELECT * FROM catalog.vw_GameCatalog ORDER BY Title;

-- 2. User digital library.
SELECT * FROM library.vw_UserLibrary WHERE Username=N'demo_gamer';

-- 3. Ratings summary.
SELECT * FROM library.vw_GameRatings ORDER BY AverageRating DESC;

-- 4. Search by title / optional genre / optional platform.
EXEC catalog.usp_SearchGames @SearchTerm=N'Elden';

-- 5. Library count function.
SELECT core_user=Username, LibraryCount=library.fn_GetUserLibraryCount(UserID)
FROM core.Users WHERE Username=N'demo_gamer';

-- 6. Activity audit trail.
SELECT TOP (50) * FROM audit.ActivityLogs ORDER BY LoggedAt DESC;
GO
