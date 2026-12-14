/*
 تعریف نقش‌های پایگاه داده و اعطای حداقل سطح دسترسی موردنیاز.
 این اسکریپت را با دسترسی مالک پایگاه داده یا مدیر اجرا کنید.
 در هر محیط استقرار، ورودها و کاربران برنامه باید به‌صورت جداگانه به نقش‌ها متصل شوند.
*/
USE GameVaultDB;
GO

IF DATABASE_PRINCIPAL_ID(N'gv_catalog_reader') IS NULL CREATE ROLE gv_catalog_reader;
IF DATABASE_PRINCIPAL_ID(N'gv_library_operator') IS NULL CREATE ROLE gv_library_operator;
IF DATABASE_PRINCIPAL_ID(N'gv_auditor') IS NULL CREATE ROLE gv_auditor;
GO

GRANT SELECT ON SCHEMA::catalog TO gv_catalog_reader;
GRANT SELECT ON SCHEMA::library TO gv_catalog_reader;

GRANT SELECT ON SCHEMA::catalog TO gv_library_operator;
GRANT SELECT ON SCHEMA::core TO gv_library_operator;
GRANT EXECUTE ON SCHEMA::library TO gv_library_operator;
GRANT EXECUTE ON SCHEMA::commerce TO gv_library_operator;
GRANT SELECT ON SCHEMA::library TO gv_library_operator;

GRANT SELECT ON SCHEMA::audit TO gv_auditor;
GO

/*
 نکات امنیتی:
 - هرگز گذرواژه خام را ذخیره نکنید. مقدار PasswordHash باید توسط یک برنامه
   قابل اعتماد و با الگوریتم هش امن مانند Argon2id،
   bcrypt یا PBKDF2 با پارامترهای مناسب تولید شود.
 - اطلاعات کارت بانکی را در این پایگاه داده ذخیره نکنید.
 - ورودها و کاربران SQL را ایجاد کرده و مطابق سیاست استقرار به نقش مناسب اختصاص دهید.
*/
