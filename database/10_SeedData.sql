/*
 داده‌های نمونه و نمایشی. این اسکریپت را یک‌بار روی پایگاه داده تازه اجرا کنید.
*/
USE GameVaultDB;
GO

INSERT INTO core.Roles(RoleName,Description)
SELECT v.RoleName,v.Description
FROM (VALUES
 (N'Administrator',N'دسترسی کامل مدیریتی به پایگاه داده'),
 (N'Member',N'کاربر عادی سامانه گیم‌ولت'),
 (N'Moderator',N'مدیریت و نظارت بر محتوای ثبت‌شده توسط کاربران')
) AS v(RoleName,Description)
WHERE NOT EXISTS (SELECT 1 FROM core.Roles r WHERE r.RoleName=v.RoleName);
GO

INSERT INTO catalog.Publishers(PublisherName,Website)
SELECT v.PublisherName,v.Website
FROM (VALUES
 (N'CD Projekt',N'https://www.cdprojekt.com'),
 (N'Valve',N'https://www.valvesoftware.com'),
 (N'Rockstar Games',N'https://www.rockstargames.com'),
 (N'FromSoftware',N'https://www.fromsoftware.jp')
) AS v(PublisherName,Website)
WHERE NOT EXISTS (SELECT 1 FROM catalog.Publishers p WHERE p.PublisherName=v.PublisherName);
GO

INSERT INTO catalog.Developers(DeveloperName,CountryCode)
SELECT v.DeveloperName,v.CountryCode
FROM (VALUES
 (N'CD Projekt Red','PL'),
 (N'Valve','US'),
 (N'Rockstar North','GB'),
 (N'FromSoftware','JP')
) AS v(DeveloperName,CountryCode)
WHERE NOT EXISTS (SELECT 1 FROM catalog.Developers d WHERE d.DeveloperName=v.DeveloperName);
GO

INSERT INTO catalog.Genres(GenreName)
SELECT v.GenreName FROM (VALUES
 (N'RPG'),(N'Action'),(N'Adventure'),(N'Shooter'),(N'Soulslike'),(N'Open World')
) AS v(GenreName)
WHERE NOT EXISTS (SELECT 1 FROM catalog.Genres g WHERE g.GenreName=v.GenreName);
GO

INSERT INTO catalog.Platforms(PlatformName,PlatformFamily)
SELECT v.PlatformName,v.PlatformFamily FROM (VALUES
 (N'PC','Computer'),(N'PlayStation 5','Console'),(N'Xbox Series X|S','Console'),(N'Nintendo Switch','Console')
) AS v(PlatformName,PlatformFamily)
WHERE NOT EXISTS (SELECT 1 FROM catalog.Platforms p WHERE p.PlatformName=v.PlatformName);
GO

INSERT INTO catalog.Games(Title,PublisherID,DeveloperID,ReleaseDate,Description,AgeRating,ListPrice,IsFreeToPlay)
SELECT v.Title,p.PublisherID,d.DeveloperID,v.ReleaseDate,v.Description,v.AgeRating,v.ListPrice,0
FROM (VALUES
 (N'The Witcher 3: Wild Hunt',N'CD Projekt',N'CD Projekt Red',CONVERT(date,'2015-05-19'),N'یک بازی نقش‌آفرینی در دنیای جهان‌باز.',N'M',39.99),
 (N'Half-Life 2',N'Valve',N'Valve',CONVERT(date,'2004-11-16'),N'یک بازی تیراندازی اول‌شخص شاخص.',N'M',9.99),
 (N'Red Dead Redemption 2',N'Rockstar Games',N'Rockstar North',CONVERT(date,'2018-10-26'),N'یک بازی ماجراجویی و اکشن در دنیای جهان‌باز.',N'M',59.99),
 (N'Elden Ring',N'FromSoftware',N'FromSoftware',CONVERT(date,'2022-02-25'),N'یک بازی نقش‌آفرینی و اکشن در دنیایی فانتزی و تاریک.',N'M',59.99)
) AS v(Title,PublisherName,DeveloperName,ReleaseDate,Description,AgeRating,ListPrice)
JOIN catalog.Publishers p ON p.PublisherName=v.PublisherName
JOIN catalog.Developers d ON d.DeveloperName=v.DeveloperName
WHERE NOT EXISTS (SELECT 1 FROM catalog.Games g WHERE g.Title=v.Title);
GO

INSERT INTO catalog.GameGenres(GameID,GenreID)
SELECT g.GameID,ge.GenreID
FROM (VALUES
 (N'The Witcher 3: Wild Hunt',N'RPG'),(N'The Witcher 3: Wild Hunt',N'Open World'),
 (N'Half-Life 2',N'Shooter'),(N'Half-Life 2',N'Action'),
 (N'Red Dead Redemption 2',N'Action'),(N'Red Dead Redemption 2',N'Open World'),
 (N'Elden Ring',N'RPG'),(N'Elden Ring',N'Soulslike')
) v(Title,GenreName)
JOIN catalog.Games g ON g.Title=v.Title
JOIN catalog.Genres ge ON ge.GenreName=v.GenreName
WHERE NOT EXISTS (SELECT 1 FROM catalog.GameGenres x WHERE x.GameID=g.GameID AND x.GenreID=ge.GenreID);
GO

INSERT INTO catalog.GamePlatforms(GameID,PlatformID)
SELECT g.GameID,p.PlatformID
FROM (VALUES
 (N'The Witcher 3: Wild Hunt',N'PC'),(N'The Witcher 3: Wild Hunt',N'PlayStation 5'),
 (N'Half-Life 2',N'PC'),
 (N'Red Dead Redemption 2',N'PC'),(N'Red Dead Redemption 2',N'PlayStation 5'),(N'Red Dead Redemption 2',N'Xbox Series X|S'),
 (N'Elden Ring',N'PC'),(N'Elden Ring',N'PlayStation 5'),(N'Elden Ring',N'Xbox Series X|S')
) v(Title,PlatformName)
JOIN catalog.Games g ON g.Title=v.Title
JOIN catalog.Platforms p ON p.PlatformName=v.PlatformName
WHERE NOT EXISTS (SELECT 1 FROM catalog.GamePlatforms x WHERE x.GameID=g.GameID AND x.PlatformID=p.PlatformID);
GO

/*
 حساب نمایشی از یک هش جایگزین استفاده می‌کند. پیش از استفاده واقعی، آن را با هش
 تولیدشده در برنامه جایگزین کنید. این مقدار برای ورود واقعی معتبر نیست.
*/
IF NOT EXISTS (SELECT 1 FROM core.Users WHERE Username=N'demo_gamer')
BEGIN
    INSERT INTO core.Users(Username,Email,PasswordHash,DisplayName,CountryCode)
    VALUES(N'demo_gamer',N'demo@example.com',0x01020304,N'Demo Gamer','US');
END;
GO

INSERT INTO core.UserRoles(UserID,RoleID)
SELECT u.UserID,r.RoleID FROM core.Users u CROSS JOIN core.Roles r
WHERE u.Username=N'demo_gamer' AND r.RoleName=N'Member'
AND NOT EXISTS (SELECT 1 FROM core.UserRoles ur WHERE ur.UserID=u.UserID AND ur.RoleID=r.RoleID);
GO

INSERT INTO library.UserGames(UserID,GameID,AcquisitionType)
SELECT u.UserID,g.GameID,N'Purchase'
FROM core.Users u
JOIN catalog.Games g ON g.Title IN (N'The Witcher 3: Wild Hunt',N'Elden Ring')
WHERE u.Username=N'demo_gamer'
AND NOT EXISTS (SELECT 1 FROM library.UserGames ug WHERE ug.UserID=u.UserID AND ug.GameID=g.GameID);
GO
