# GameVault — Digital Game Library Management System

Advanced academic database project built with Microsoft SQL Server 2019+ and T-SQL.

## Project package
The complete source package is provided in `GameVault-SQL-Server.zip.base64`. Decode that file to obtain the ZIP archive, then extract it to access the ordered SQL scripts and documentation.

### Decode the package
- Windows PowerShell: `[IO.File]::WriteAllBytes('GameVault-SQL-Server.zip',[Convert]::FromBase64String((Get-Content .\GameVault-SQL-Server.zip.base64 -Raw)))`
- macOS/Linux: `base64 -d GameVault-SQL-Server.zip.base64 > GameVault-SQL-Server.zip`

## Stack
- Microsoft SQL Server 2019+
- T-SQL
- SQL Server Management Studio (SSMS)

## Features
- Normalized relational schema and constraints
- Users, roles, catalog, genres, platforms and publishers
- Digital ownership, wishlists and reviews
- Purchase transaction records
- Views, functions, stored procedures and triggers
- Indexes, security roles, audit logging and seed/test data

## Installation
Run scripts in `database/` in numerical order (01–11) in SSMS. Read `docs/` for the project overview, ERD, design and data dictionary.

## Important notes
The demo password hash is a placeholder and is not an authentication credential. Generate real password hashes in the application layer (Argon2id, bcrypt or PBKDF2). The purchase procedure records database transactions; it is not a payment gateway.

**Validation status:** SQL scripts are supplied but have not been executed against a live SQL Server instance in this delivery.
