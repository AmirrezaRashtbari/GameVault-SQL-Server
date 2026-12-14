# فرهنگ داده (جداول اصلی)

| جدول | ستون‌های کلیدی | کاربرد |
|---|---|---|
| `core.Users` | `UserID` (کلید اصلی)، `Username`، `Email` | اطلاعات حساب کاربر و هش گذرواژه |
| `core.Roles` | `RoleID` (کلید اصلی)، `RoleName` | فهرست نقش‌های سامانه و پایگاه داده |
| `core.UserRoles` | `(UserID, RoleID)` (کلید اصلی/خارجی) | ارتباط کاربران با نقش‌ها |
| `catalog.Publishers` | `PublisherID` (کلید اصلی) | اطلاعات ناشران بازی |
| `catalog.Developers` | `DeveloperID` (کلید اصلی) | اطلاعات استودیوهای سازنده بازی |
| `catalog.Genres` | `GenreID` (کلید اصلی) | فهرست ژانرهای بازی |
| `catalog.Platforms` | `PlatformID` (کلید اصلی) | پلتفرم‌های قابل پشتیبانی |
| `catalog.Games` | `GameID` (کلید اصلی)، `PublisherID` و `DeveloperID` (کلید خارجی) | اطلاعات کاتالوگ بازی‌ها |
| `catalog.GameGenres` | `(GameID, GenreID)` (کلید اصلی/خارجی) | ارتباط بازی‌ها با ژانرها |
| `catalog.GamePlatforms` | `(GameID, PlatformID)` (کلید اصلی/خارجی) | ارتباط بازی‌ها با پلتفرم‌ها و نیازمندی‌های سخت‌افزاری |
| `library.UserGames` | `UserGameID` (کلید اصلی)، `UserID` و `GameID` (کلید خارجی) | مالکیت دیجیتال بازی و زمان بازی کاربر |
| `library.Wishlists` | `(UserID, GameID)` (کلید اصلی/خارجی) | فهرست علاقه‌مندی‌های کاربران |
| `library.Reviews` | `ReviewID` (کلید اصلی)، `UserID` و `GameID` (کلید خارجی) | امتیازدهی و ثبت دیدگاه کاربران |
| `commerce.Transactions` | `TransactionID` (کلید اصلی)، `UserID` (کلید خارجی) | اطلاعات اصلی تراکنش خرید |
| `commerce.TransactionItems` | `TransactionItemID` (کلید اصلی)، `TransactionID` و `GameID` (کلید خارجی) | اقلام بازی خریداری‌شده |
| `audit.ActivityLogs` | `LogID` (کلید اصلی)، `UserID` (کلید خارجی) | ثبت رویدادها و فعالیت‌های قابل ممیزی |

## اطلاعات حساس
ستون `PasswordHash` باید فقط شامل هش گذرواژه تولیدشده در لایه برنامه باشد. هرگز گذرواژه خام را ذخیره نکنید. شماره کارت بانکی و کد امنیتی کارت در این پایگاه داده ذخیره نمی‌شود.
