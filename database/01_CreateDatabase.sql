/*
 گیم‌ولت - ایجاد پایگاه داده
 نسخه موردنیاز: Microsoft SQL Server 2019 یا جدیدتر
 این اسکریپت را ابتدا در محیط SSMS اجرا کنید.
*/
IF DB_ID(N'GameVaultDB') IS NULL
BEGIN
    CREATE DATABASE GameVaultDB;
END;
GO
