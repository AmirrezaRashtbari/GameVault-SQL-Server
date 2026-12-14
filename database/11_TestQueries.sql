/*
 Queries for checking the schema and demonstrating system features.
*/
USE GameVaultDB;
GO

-- 1. مشاهده کاتالوگ بازی‌های منتشرشده.
SELECT * FROM catalog.vw_GameCatalog ORDER BY Title;

-- 2. مشاهده کتابخانه دیجیتال کاربر.
SELECT * FROM library.vw_UserLibrary WHERE Username=N'demo_gamer';

-- 3. خلاصه امتیازهای بازی‌ها.
SELECT * FROM library.vw_GameRatings ORDER BY AverageRating DESC;

-- 4. جست‌وجوی بازی بر اساس عنوان و به‌صورت اختیاری ژانر یا پلتفرم.
EXEC catalog.usp_SearchGames @SearchTerm=N'Elden';

-- 5. استفاده از تابع شمارش بازی‌های کتابخانه.
SELECT core_user=Username, LibraryCount=library.fn_GetUserLibraryCount(UserID)
FROM core.Users WHERE Username=N'demo_gamer';

-- 6. مشاهده سوابق ثبت‌شده در گزارش فعالیت‌ها.
SELECT TOP (50) * FROM audit.ActivityLogs ORDER BY LoggedAt DESC;
GO
