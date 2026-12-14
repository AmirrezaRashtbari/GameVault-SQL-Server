# Data Dictionary (Core Tables)

| Table | Key columns | Purpose |
|---|---|---|
| core.Users | UserID (PK), Username, Email | User account profile and password hash |
| core.Roles | RoleID (PK), RoleName | Database/application role catalog |
| core.UserRoles | (UserID, RoleID) (PK/FK) | User-to-role assignments |
| catalog.Publishers | PublisherID (PK) | Game publishers |
| catalog.Developers | DeveloperID (PK) | Game development studios |
| catalog.Genres | GenreID (PK) | Genre lookup |
| catalog.Platforms | PlatformID (PK) | Supported gaming platforms |
| catalog.Games | GameID (PK), PublisherID (FK), DeveloperID (FK) | Game catalog records |
| catalog.GameGenres | (GameID, GenreID) (PK/FK) | Game-to-genre mapping |
| catalog.GamePlatforms | (GameID, PlatformID) (PK/FK) | Game-to-platform mapping and requirements |
| library.UserGames | UserGameID (PK), UserID (FK), GameID (FK) | User digital ownership and playtime |
| library.Wishlists | (UserID, GameID) (PK/FK) | User wishlists |
| library.Reviews | ReviewID (PK), UserID (FK), GameID (FK) | User ratings and reviews |
| commerce.Transactions | TransactionID (PK), UserID (FK) | Purchase transaction header |
| commerce.TransactionItems | TransactionItemID (PK), TransactionID (FK), GameID (FK) | Purchased game lines |
| audit.ActivityLogs | LogID (PK), UserID (FK) | Auditable application events |

## Sensitive data
PasswordHash must contain only an application-generated password hash. Never store plaintext passwords. No payment card numbers or security codes are stored.