# Entity Relationship Diagram (ERD)

The diagram below shows the main conceptual relationships in GameVault. Entity and relationship names are aligned with the corresponding database objects.

```mermaid
erDiagram
    Users ||--o{ UserRoles : "assigned role"
    Roles ||--o{ UserRoles : "includes role"
    Publishers ||--o{ Games : "publishes"
    Developers ||--o{ Games : "develops"
    Games ||--o{ GameGenres : "categorized by"
    Genres ||--o{ GameGenres : "includes genre"
    Games ||--o{ GamePlatforms : "supports"
    Platforms ||--o{ GamePlatforms : "runs on"
    Users ||--o{ UserGames : "owns"
    Games ||--o{ UserGames : "digital entitlement"
    Users ||--o{ Wishlists : "creates list"
    Games ||--o{ Wishlists : "added to wishlist"
    Users ||--o{ Reviews : "writes review"
    Games ||--o{ Reviews : "receives review"
    Users ||--o{ Transactions : "places purchase"
    Transactions ||--|{ TransactionItems : "contains items"
    Games ||--o{ TransactionItems : "purchased game"
    Users ||--o{ ActivityLogs : "generates event"
```

The SQL schema is the authoritative implementation. For readability, this diagram omits some column-level details.

**Project Author:** Amirreza Rashtbari
