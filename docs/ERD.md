# Entity Relationship Diagram

```mermaid
erDiagram
    Users ||--o{ UserRoles : assigned
    Roles ||--o{ UserRoles : contains
    Publishers ||--o{ Games : publishes
    Developers ||--o{ Games : develops
    Games ||--o{ GameGenres : classified
    Genres ||--o{ GameGenres : includes
    Games ||--o{ GamePlatforms : supports
    Platforms ||--o{ GamePlatforms : runs_on
    Users ||--o{ UserGames : owns
    Games ||--o{ UserGames : entitlement
    Users ||--o{ Wishlists : creates
    Games ||--o{ Wishlists : listed
    Users ||--o{ Reviews : writes
    Games ||--o{ Reviews : receives
    Users ||--o{ Transactions : places
    Transactions ||--|{ TransactionItems : contains
    Games ||--o{ TransactionItems : purchased
    Users ||--o{ ActivityLogs : generates
```

The SQL schema is authoritative. This conceptual ERD omits some column-level details for readability.