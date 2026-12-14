# Data Dictionary

| Table | Key Columns | Purpose |
|---|---|---|
| `core.Users` | `UserID` (PK), `Username`, `Email` | User account details and password hash |
| `core.Roles` | `RoleID` (PK), `RoleName` | Application and database role definitions |
| `core.UserRoles` | `(UserID, RoleID)` (PK/FK) | Assigns roles to users |
| `catalog.Publishers` | `PublisherID` (PK) | Game publisher information |
| `catalog.Developers` | `DeveloperID` (PK) | Game development studio information |
| `catalog.Genres` | `GenreID` (PK) | Available game genres |
| `catalog.Platforms` | `PlatformID` (PK) | Supported gaming platforms |
| `catalog.Games` | `GameID` (PK), `PublisherID`, `DeveloperID` (FK) | Game catalog records |
| `catalog.GameGenres` | `(GameID, GenreID)` (PK/FK) | Maps games to genres |
| `catalog.GamePlatforms` | `(GameID, PlatformID)` (PK/FK) | Maps games to platforms and hardware requirements |
| `library.UserGames` | `UserGameID` (PK), `UserID`, `GameID` (FK) | Digital ownership and user playtime |
| `library.Wishlists` | `(UserID, GameID)` (PK/FK) | User wishlist entries |
| `library.Reviews` | `ReviewID` (PK), `UserID`, `GameID` (FK) | User ratings and reviews |
| `commerce.Transactions` | `TransactionID` (PK), `UserID` (FK) | Purchase transaction headers |
| `commerce.TransactionItems` | `TransactionItemID` (PK), `TransactionID`, `GameID` (FK) | Purchased game line items |
| `audit.ActivityLogs` | `LogID` (PK), `UserID` (FK) | Auditable activity and event records |

## Sensitive Information
The `PasswordHash` column must contain only a password hash generated in the application layer. Never store plaintext passwords. Bank-card numbers and card security codes are not stored in this database.

---
**Project Author:** Amirreza Rashtbari
