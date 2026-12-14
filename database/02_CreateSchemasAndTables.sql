/*
 گیم‌ولت - ایجاد شِماها و جداول اصلی
 پس از اجرای 01_CreateDatabase.sql و انتخاب پایگاه داده GameVaultDB اجرا شود.
*/
USE GameVaultDB;
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'core') EXEC(N'CREATE SCHEMA core');
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'catalog') EXEC(N'CREATE SCHEMA catalog');
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'library') EXEC(N'CREATE SCHEMA library');
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'commerce') EXEC(N'CREATE SCHEMA commerce');
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'audit') EXEC(N'CREATE SCHEMA audit');
GO

CREATE TABLE core.Users (
    UserID INT IDENTITY(1,1) CONSTRAINT PK_Users PRIMARY KEY,
    Username NVARCHAR(50) NOT NULL,
    Email NVARCHAR(254) NOT NULL,
    PasswordHash VARBINARY(256) NOT NULL,
    DisplayName NVARCHAR(80) NULL,
    CountryCode CHAR(2) NULL,
    DateOfBirth DATE NULL,
    CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Users_CreatedAt DEFAULT SYSUTCDATETIME(),
    IsActive BIT NOT NULL CONSTRAINT DF_Users_IsActive DEFAULT (1),
    CONSTRAINT UQ_Users_Username UNIQUE (Username),
    CONSTRAINT UQ_Users_Email UNIQUE (Email)
);
GO

CREATE TABLE core.Roles (
    RoleID TINYINT IDENTITY(1,1) CONSTRAINT PK_Roles PRIMARY KEY,
    RoleName NVARCHAR(30) NOT NULL CONSTRAINT UQ_Roles_RoleName UNIQUE,
    Description NVARCHAR(200) NULL
);
GO

CREATE TABLE core.UserRoles (
    UserID INT NOT NULL,
    RoleID TINYINT NOT NULL,
    AssignedAt DATETIME2(0) NOT NULL CONSTRAINT DF_UserRoles_AssignedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_UserRoles PRIMARY KEY (UserID, RoleID),
    CONSTRAINT FK_UserRoles_Users FOREIGN KEY (UserID) REFERENCES core.Users(UserID),
    CONSTRAINT FK_UserRoles_Roles FOREIGN KEY (RoleID) REFERENCES core.Roles(RoleID)
);
GO

CREATE TABLE catalog.Publishers (
    PublisherID INT IDENTITY(1,1) CONSTRAINT PK_Publishers PRIMARY KEY,
    PublisherName NVARCHAR(120) NOT NULL,
    Website NVARCHAR(300) NULL,
    CONSTRAINT UQ_Publishers_Name UNIQUE (PublisherName)
);
GO

CREATE TABLE catalog.Developers (
    DeveloperID INT IDENTITY(1,1) CONSTRAINT PK_Developers PRIMARY KEY,
    DeveloperName NVARCHAR(120) NOT NULL,
    CountryCode CHAR(2) NULL,
    CONSTRAINT UQ_Developers_Name UNIQUE (DeveloperName)
);
GO

CREATE TABLE catalog.Genres (
    GenreID INT IDENTITY(1,1) CONSTRAINT PK_Genres PRIMARY KEY,
    GenreName NVARCHAR(60) NOT NULL,
    CONSTRAINT UQ_Genres_Name UNIQUE (GenreName)
);
GO

CREATE TABLE catalog.Platforms (
    PlatformID INT IDENTITY(1,1) CONSTRAINT PK_Platforms PRIMARY KEY,
    PlatformName NVARCHAR(60) NOT NULL,
    PlatformFamily NVARCHAR(30) NOT NULL,
    CONSTRAINT UQ_Platforms_Name UNIQUE (PlatformName)
);
GO

CREATE TABLE catalog.Games (
    GameID INT IDENTITY(1,1) CONSTRAINT PK_Games PRIMARY KEY,
    Title NVARCHAR(160) NOT NULL,
    PublisherID INT NULL,
    DeveloperID INT NULL,
    ReleaseDate DATE NULL,
    Description NVARCHAR(2000) NULL,
    AgeRating NVARCHAR(10) NULL,
    ListPrice DECIMAL(10,2) NOT NULL CONSTRAINT DF_Games_ListPrice DEFAULT (0),
    IsFreeToPlay BIT NOT NULL CONSTRAINT DF_Games_IsFree DEFAULT (0),
    IsPublished BIT NOT NULL CONSTRAINT DF_Games_IsPublished DEFAULT (1),
    CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Games_CreatedAt DEFAULT SYSUTCDATETIME(),
    UpdatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Games_UpdatedAt DEFAULT SYSUTCDATETIME(),
    RowVersion ROWVERSION,
    CONSTRAINT FK_Games_Publishers FOREIGN KEY (PublisherID) REFERENCES catalog.Publishers(PublisherID),
    CONSTRAINT FK_Games_Developers FOREIGN KEY (DeveloperID) REFERENCES catalog.Developers(DeveloperID)
);
GO

CREATE TABLE catalog.GameGenres (
    GameID INT NOT NULL,
    GenreID INT NOT NULL,
    CONSTRAINT PK_GameGenres PRIMARY KEY (GameID, GenreID),
    CONSTRAINT FK_GameGenres_Games FOREIGN KEY (GameID) REFERENCES catalog.Games(GameID) ON DELETE CASCADE,
    CONSTRAINT FK_GameGenres_Genres FOREIGN KEY (GenreID) REFERENCES catalog.Genres(GenreID)
);
GO

CREATE TABLE catalog.GamePlatforms (
    GameID INT NOT NULL,
    PlatformID INT NOT NULL,
    MinimumRequirements NVARCHAR(1000) NULL,
    RecommendedRequirements NVARCHAR(1000) NULL,
    CONSTRAINT PK_GamePlatforms PRIMARY KEY (GameID, PlatformID),
    CONSTRAINT FK_GamePlatforms_Games FOREIGN KEY (GameID) REFERENCES catalog.Games(GameID) ON DELETE CASCADE,
    CONSTRAINT FK_GamePlatforms_Platforms FOREIGN KEY (PlatformID) REFERENCES catalog.Platforms(PlatformID)
);
GO

CREATE TABLE library.UserGames (
    UserGameID BIGINT IDENTITY(1,1) CONSTRAINT PK_UserGames PRIMARY KEY,
    UserID INT NOT NULL,
    GameID INT NOT NULL,
    AcquisitionType NVARCHAR(20) NOT NULL,
    AcquiredAt DATETIME2(0) NOT NULL CONSTRAINT DF_UserGames_AcquiredAt DEFAULT SYSUTCDATETIME(),
    LicenseStatus NVARCHAR(20) NOT NULL CONSTRAINT DF_UserGames_LicenseStatus DEFAULT N'Active',
    PlaytimeMinutes INT NOT NULL CONSTRAINT DF_UserGames_Playtime DEFAULT (0),
    LastPlayedAt DATETIME2(0) NULL,
    CONSTRAINT FK_UserGames_Users FOREIGN KEY (UserID) REFERENCES core.Users(UserID),
    CONSTRAINT FK_UserGames_Games FOREIGN KEY (GameID) REFERENCES catalog.Games(GameID),
    CONSTRAINT UQ_UserGames_User_Game UNIQUE (UserID, GameID)
);
GO

CREATE TABLE library.Wishlists (
    UserID INT NOT NULL,
    GameID INT NOT NULL,
    AddedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Wishlists_AddedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Wishlists PRIMARY KEY (UserID, GameID),
    CONSTRAINT FK_Wishlists_Users FOREIGN KEY (UserID) REFERENCES core.Users(UserID) ON DELETE CASCADE,
    CONSTRAINT FK_Wishlists_Games FOREIGN KEY (GameID) REFERENCES catalog.Games(GameID) ON DELETE CASCADE
);
GO

CREATE TABLE library.Reviews (
    ReviewID BIGINT IDENTITY(1,1) CONSTRAINT PK_Reviews PRIMARY KEY,
    UserID INT NOT NULL,
    GameID INT NOT NULL,
    Rating TINYINT NOT NULL,
    ReviewTitle NVARCHAR(120) NULL,
    ReviewText NVARCHAR(2000) NULL,
    CreatedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Reviews_CreatedAt DEFAULT SYSUTCDATETIME(),
    UpdatedAt DATETIME2(0) NULL,
    IsVisible BIT NOT NULL CONSTRAINT DF_Reviews_IsVisible DEFAULT (1),
    CONSTRAINT FK_Reviews_Users FOREIGN KEY (UserID) REFERENCES core.Users(UserID),
    CONSTRAINT FK_Reviews_Games FOREIGN KEY (GameID) REFERENCES catalog.Games(GameID),
    CONSTRAINT UQ_Reviews_User_Game UNIQUE (UserID, GameID),
    CONSTRAINT CK_Reviews_Rating CHECK (Rating BETWEEN 1 AND 10)
);
GO

CREATE TABLE commerce.Transactions (
    TransactionID BIGINT IDENTITY(1,1) CONSTRAINT PK_Transactions PRIMARY KEY,
    UserID INT NOT NULL,
    TransactionNumber UNIQUEIDENTIFIER NOT NULL CONSTRAINT DF_Transactions_Number DEFAULT NEWSEQUENTIALID(),
    TransactionDate DATETIME2(0) NOT NULL CONSTRAINT DF_Transactions_Date DEFAULT SYSUTCDATETIME(),
    CurrencyCode CHAR(3) NOT NULL CONSTRAINT DF_Transactions_Currency DEFAULT ('USD'),
    Subtotal DECIMAL(12,2) NOT NULL,
    DiscountAmount DECIMAL(12,2) NOT NULL CONSTRAINT DF_Transactions_Discount DEFAULT (0),
    TotalAmount AS (Subtotal - DiscountAmount) PERSISTED,
    PaymentStatus NVARCHAR(20) NOT NULL CONSTRAINT DF_Transactions_Status DEFAULT N'Completed',
    CONSTRAINT FK_Transactions_Users FOREIGN KEY (UserID) REFERENCES core.Users(UserID),
    CONSTRAINT UQ_Transactions_Number UNIQUE (TransactionNumber)
);
GO

CREATE TABLE commerce.TransactionItems (
    TransactionItemID BIGINT IDENTITY(1,1) CONSTRAINT PK_TransactionItems PRIMARY KEY,
    TransactionID BIGINT NOT NULL,
    GameID INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_TransactionItems_Transactions FOREIGN KEY (TransactionID) REFERENCES commerce.Transactions(TransactionID),
    CONSTRAINT FK_TransactionItems_Games FOREIGN KEY (GameID) REFERENCES catalog.Games(GameID),
    CONSTRAINT UQ_TransactionItems_Transaction_Game UNIQUE (TransactionID, GameID)
);
GO

CREATE TABLE audit.ActivityLogs (
    LogID BIGINT IDENTITY(1,1) CONSTRAINT PK_ActivityLogs PRIMARY KEY,
    UserID INT NULL,
    ActionName NVARCHAR(80) NOT NULL,
    EntityName NVARCHAR(80) NOT NULL,
    EntityID NVARCHAR(100) NULL,
    Details NVARCHAR(1000) NULL,
    LoggedAt DATETIME2(0) NOT NULL CONSTRAINT DF_ActivityLogs_LoggedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT FK_ActivityLogs_Users FOREIGN KEY (UserID) REFERENCES core.Users(UserID)
);
GO
