# Database Design

## Database Schemas
| Schema | Responsibility |
|---|---|
| `core` | User accounts, roles, and user-role assignments |
| `catalog` | Games and descriptive catalog information |
| `library` | Game ownership, wishlists, and reviews |
| `commerce` | Transaction headers and purchased items |
| `audit` | Activity history and audit events |

## Relationship Summary
- A publisher can publish multiple games; each game has at most one publisher.
- A developer can create multiple games; each game has at most one developer.
- Games and genres have a many-to-many relationship implemented by `catalog.GameGenres`.
- Games and platforms have a many-to-many relationship implemented by `catalog.GamePlatforms`.
- Users and roles have a many-to-many relationship stored in `core.UserRoles`.
- Users and games they own have a many-to-many relationship recorded in `library.UserGames`.
- Users and games on their wishlists have a many-to-many relationship stored in `library.Wishlists`.
- Each user can submit only one review per game; `UQ_Reviews_User_Game` enforces this rule.
- Each transaction contains one or more line items, and each line item references a game in the catalog.

## Normalization Notes
- Publisher, developer, genre, and platform names are stored once in their respective tables.
- Multiple genres and supported platforms are represented through junction tables.
- Transaction header data is separated from transaction line items.
- User-role assignments are stored separately from user and role records.
- A user's game ownership is stored as an entitlement record; duplicate game details are not copied into each user's library.
- Derived values are generally not stored. The transaction total is the only stored computed column.

## Data Integrity and Business Rules
- Unique constraints prevent duplicate usernames, email addresses, catalog names, ownership records, wishlist entries, and reviews for the same user/game pair.
- CHECK constraints validate prices, discounts, ratings, license states, and transaction statuses.
- Foreign keys maintain referential integrity between related tables.
- The purchase operation runs inside an explicit transaction and rolls back if an error occurs.
- A review can be submitted only by a user with active ownership of the relevant game.
- The library trigger records insert, update, and delete events in the audit schema.

## Indexing Strategy
Nonclustered indexes support game-title searches, release-date sorting, per-user library lookups, game-rating reports, purchase history, and audit-history queries. The final index selection should be evaluated with execution plans and representative data volumes in the target environment.
