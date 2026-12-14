/*
 Additional constraints for enforcing business rules.
*/
USE GameVaultDB;
GO
ALTER TABLE catalog.Games ADD CONSTRAINT CK_Games_ListPrice CHECK (ListPrice >= 0);
ALTER TABLE catalog.Games ADD CONSTRAINT CK_Games_AgeRating CHECK (AgeRating IS NULL OR AgeRating IN (N'E',N'E10+',N'T',N'M',N'AO',N'RP'));
ALTER TABLE library.UserGames ADD CONSTRAINT CK_UserGames_Acquisition CHECK (AcquisitionType IN (N'Purchase',N'Free',N'Gift',N'Key'));
ALTER TABLE library.UserGames ADD CONSTRAINT CK_UserGames_LicenseStatus CHECK (LicenseStatus IN (N'Active',N'Revoked',N'Suspended'));
ALTER TABLE library.UserGames ADD CONSTRAINT CK_UserGames_Playtime CHECK (PlaytimeMinutes >= 0);
ALTER TABLE commerce.Transactions ADD CONSTRAINT CK_Transactions_Amounts CHECK (Subtotal >= 0 AND DiscountAmount >= 0 AND DiscountAmount <= Subtotal);
ALTER TABLE commerce.Transactions ADD CONSTRAINT CK_Transactions_Status CHECK (PaymentStatus IN (N'Pending',N'Completed',N'Refunded',N'Failed'));
ALTER TABLE commerce.TransactionItems ADD CONSTRAINT CK_TransactionItems_UnitPrice CHECK (UnitPrice >= 0);
GO
