# GameVault — Digital Game Library Management System

A relational database project built with Microsoft SQL Server 2019+ and T-SQL.

**Project Author:** Amirreza Rashtbari  
**Project Type:** University Database Laboratory Project

## Project Overview
GameVault models a digital game storefront and personal game library. It supports game catalog management, user accounts and roles, digital ownership, wishlists, reviews, purchase records, and activity auditing.

## Technology Stack
- Microsoft SQL Server 2019 or later
- Transact-SQL (T-SQL)
- SQL Server Management Studio (SSMS)

## Main Features
- Normalized relational schema and integrity constraints
- User and role management
- Games, genres, platforms, publishers, and developers
- Personal digital libraries and wishlists
- User ratings and reviews
- Purchase transactions and transaction items
- Views, scalar functions, stored procedures, and triggers
- Indexes, database roles, and activity logs
- Sample data and verification queries

## Repository Structure
- `database/` — ordered SQL scripts
- `docs/` — project overview, database design, data dictionary, and ERD

## Setup and Execution
1. Install and start SQL Server.
2. Open SQL Server Management Studio and connect to your SQL Server instance.
3. Run the scripts in `database/` in numerical order, from `01_CreateDatabase.sql` through `11_TestQueries.sql`.
4. Review the files in `docs/` to understand the schema and relationships.

## Design Notes
The database is organized into five schemas: `core`, `catalog`, `library`, `commerce`, and `audit`. Junction tables represent many-to-many relationships, while constraints and transaction handling protect data consistency. The design intentionally focuses on database-side behavior rather than implementing a web application or a real payment gateway.

## Security and Scope
- The sample account's password hash is a placeholder and cannot be used for authentication.
- A production password hash must be generated in the application layer using a password-hashing algorithm such as Argon2id, bcrypt, or PBKDF2.
- No bank-card information is stored.
- The purchase procedure records a database transaction and grants digital ownership; it does not process a real payment.

## Validation Status
The scripts and documentation are included in the repository. They have not yet been verified by running the complete sequence against a live SQL Server instance.
