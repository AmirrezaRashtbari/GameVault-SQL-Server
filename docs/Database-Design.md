# Database Design

## Schemas
| Schema | Responsibility |
|---|---|
| core | Users, roles, and user-role assignments |
| catalog | Games and descriptive catalog entities |
| library | User ownership, wishlists, and reviews |
| commerce | Transaction headers and purchased game lines |
| audit | Activity history |

## Relationship summary
- One publisher can publish many games; a game has zero or one publisher.
- One developer can develop many games; a game has zero or one developer.
- Games and genres have a many-to-many relationship through catalog.GameGenres.
- Games and platforms have a many-to-many relationship through catalog.GamePlatforms.
- Users and roles have a many-to-many relationship through core.UserRoles.
- Users and games have a many-to-many ownership relationship through library.UserGames.
- Users and games have a many-to-many wishlist relationship through library.Wishlists.
- Users can review a game once; UQ_Reviews_User_Game enforces this rule.
- A transaction contains one or more transaction items; each item references a catalog game.

## Normalization notes
- Publisher, developer, genre, and platform names are stored once in their own relations.
- Multi-valued game genres and supported platforms are represented by bridge tables.
- Transaction header attributes are separated from transaction line items.
- User-to-role assignments are separated from user and role entities.
- User-owned games are represented as entitlements rather than repeating game metadata in each user's library.
- The design avoids storing derived totals except for the persisted computed transaction total.

## Integrity and business rules
- Unique constraints prevent duplicate usernames, emails, catalog names, ownership rows, wishlist rows, and per-user game reviews.
- Check constraints validate prices, discounts, ratings, license states, and transaction states.
- Foreign keys enforce referential integrity.
- Purchase operations use an explicit transaction and rollback on error.
- Review submission requires an active ownership entitlement.
- The library trigger writes insert/update/delete events to the audit schema.

## Index strategy
Nonclustered indexes support title lookup, release-date browsing, per-user library browsing, game-rating reports, purchase history, and audit-trail inspection. Index selection should be validated against actual query plans and representative data volumes.