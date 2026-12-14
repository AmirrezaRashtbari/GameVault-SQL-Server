/*
 Queries for checking the schema and demonstrating system features.
*/
USE GameVaultDB;
GO

-- 1. View the published game catalog.
SELECT * FROM catalog.vw_GameCatalog ORDER BY Title;

-- 2. View a user's digital library.
SELECT * FROM library.vw_UserLibrary WHERE Username=N'demo_gamer';

-- 3. View game rating summaries.
SELECT * FROM library.vw_GameRatings ORDER BY AverageRating DESC;

-- 4. Search games by title, with optional genre or platform filters.
EXEC catalog.usp_SearchGames @SearchTerm=N'Elden';

-- 5. Use the library game-count function.
SELECT core_user=Username, LibraryCount=library.fn_GetUserLibraryCount(UserID)
FROM core.Users WHERE Username=N'demo_gamer';

-- 6. View the recorded activity log entries.
SELECT TOP (50) * FROM audit.ActivityLogs ORDER BY LoggedAt DESC;
GO
