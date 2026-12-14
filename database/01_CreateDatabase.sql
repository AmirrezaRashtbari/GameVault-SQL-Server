/*
 GameVault - Database initialization
 Target: Microsoft SQL Server 2019+
 Run this script first in SQL Server Management Studio (SSMS).
*/
IF DB_ID(N'GameVaultDB') IS NULL
BEGIN
    CREATE DATABASE GameVaultDB;
END;
GO
