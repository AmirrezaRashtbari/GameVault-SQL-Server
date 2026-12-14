/*
 ایجاد نماهای گزارش‌گیری و بهینه‌شده برای خواندن اطلاعات.
*/
USE GameVaultDB;
GO
CREATE OR ALTER VIEW catalog.vw_GameCatalog
AS
SELECT g.GameID, g.Title, g.ReleaseDate, g.ListPrice, g.IsFreeToPlay,
       p.PublisherName, d.DeveloperName,
       genre_list.Genres
FROM catalog.Games AS g
LEFT JOIN catalog.Publishers AS p ON p.PublisherID = g.PublisherID
LEFT JOIN catalog.Developers AS d ON d.DeveloperID = g.DeveloperID
OUTER APPLY (
    SELECT STRING_AGG(x.GenreName, N', ') AS Genres
    FROM (
        SELECT DISTINCT ge.GenreName
        FROM catalog.GameGenres AS gg
        JOIN catalog.Genres AS ge ON ge.GenreID = gg.GenreID
        WHERE gg.GameID = g.GameID
    ) AS x
) AS genre_list
WHERE g.IsPublished = 1;
GO

CREATE OR ALTER VIEW library.vw_UserLibrary
AS
SELECT u.UserID, u.Username, g.GameID, g.Title, ug.AcquisitionType,
       ug.AcquiredAt, ug.LicenseStatus, ug.PlaytimeMinutes, ug.LastPlayedAt
FROM library.UserGames AS ug
JOIN core.Users AS u ON u.UserID = ug.UserID
JOIN catalog.Games AS g ON g.GameID = ug.GameID;
GO

CREATE OR ALTER VIEW library.vw_GameRatings
AS
SELECT g.GameID, g.Title, COUNT(r.ReviewID) AS ReviewCount,
       CAST(AVG(CAST(r.Rating AS DECIMAL(5,2))) AS DECIMAL(4,2)) AS AverageRating
FROM catalog.Games AS g
LEFT JOIN library.Reviews AS r ON r.GameID = g.GameID AND r.IsVisible = 1
GROUP BY g.GameID, g.Title;
GO

CREATE OR ALTER VIEW commerce.vw_UserPurchaseHistory
AS
SELECT t.TransactionID, t.TransactionNumber, t.UserID, u.Username,
       t.TransactionDate, t.CurrencyCode, t.Subtotal, t.DiscountAmount,
       t.TotalAmount, t.PaymentStatus, COUNT(ti.TransactionItemID) AS ItemCount
FROM commerce.Transactions AS t
JOIN core.Users AS u ON u.UserID = t.UserID
LEFT JOIN commerce.TransactionItems AS ti ON ti.TransactionID = t.TransactionID
GROUP BY t.TransactionID, t.TransactionNumber, t.UserID, u.Username,
         t.TransactionDate, t.CurrencyCode, t.Subtotal, t.DiscountAmount,
         t.TotalAmount, t.PaymentStatus;
GO
