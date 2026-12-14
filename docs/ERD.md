# نمودار موجودیت‌ها و روابط (ERD)

نمودار زیر ارتباط مفهومی موجودیت‌های اصلی سامانه را نشان می‌دهد. نام موجودیت‌ها و روابط در نمودار با نام‌های فنی متناظر در پایگاه داده هماهنگ نگه داشته شده‌اند.

```mermaid
erDiagram
    Users ||--o{ UserRoles : "اختصاص نقش"
    Roles ||--o{ UserRoles : "شامل نقش"
    Publishers ||--o{ Games : "انتشار"
    Developers ||--o{ Games : "توسعه"
    Games ||--o{ GameGenres : "دسته‌بندی"
    Genres ||--o{ GameGenres : "شامل ژانر"
    Games ||--o{ GamePlatforms : "پشتیبانی"
    Platforms ||--o{ GamePlatforms : "اجرا روی"
    Users ||--o{ UserGames : "مالکیت"
    Games ||--o{ UserGames : "مجوز دیجیتال"
    Users ||--o{ Wishlists : "ایجاد فهرست"
    Games ||--o{ Wishlists : "افزودن به علاقه‌مندی"
    Users ||--o{ Reviews : "ثبت دیدگاه"
    Games ||--o{ Reviews : "دریافت دیدگاه"
    Users ||--o{ Transactions : "ثبت خرید"
    Transactions ||--|{ TransactionItems : "شامل اقلام"
    Games ||--o{ TransactionItems : "بازی خریداری‌شده"
    Users ||--o{ ActivityLogs : "ایجاد رویداد"
```

ساختار SQL مرجع نهایی پیاده‌سازی است. این نمودار برای خوانایی، برخی جزئیات مربوط به ستون‌ها را نمایش نمی‌دهد.
