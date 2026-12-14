/*
 ایندکس‌های موردنیاز برای جست‌وجوهای کاتالوگ، کتابخانه کاربران و گزارش‌گیری.
*/
USE GameVaultDB;
GO
CREATE INDEX IX_Games_Title ON catalog.Games(Title) INCLUDE (ReleaseDate, ListPrice, IsPublished);
CREATE INDEX IX_Games_ReleaseDate ON catalog.Games(ReleaseDate DESC) INCLUDE (Title, PublisherID);
CREATE INDEX IX_UserGames_User_Acquired ON library.UserGames(UserID, AcquiredAt DESC) INCLUDE (GameID, LicenseStatus, PlaytimeMinutes);
CREATE INDEX IX_Reviews_Game_Rating ON library.Reviews(GameID, Rating) INCLUDE (IsVisible, CreatedAt);
CREATE INDEX IX_Transactions_User_Date ON commerce.Transactions(UserID, TransactionDate DESC) INCLUDE (TotalAmount, PaymentStatus);
CREATE INDEX IX_ActivityLogs_Entity_Date ON audit.ActivityLogs(EntityName, EntityID, LoggedAt DESC);
GO
