# GameVault — Digital Game Library Management System

## Overview
GameVault is an advanced academic database project built with Microsoft SQL Server and T-SQL. It models a digital video-game catalog and the user-facing services around it: personal libraries, wishlists, reviews, purchases, and administrative reporting.

## Objectives
- Design a relational database normalized to Third Normal Form (3NF).
- Model catalog entities and many-to-many relationships.
- Enforce data integrity through keys, constraints, and transactions.
- Encapsulate business operations in stored procedures.
- Provide reusable reporting views and scalar functions.
- Record important activity in an audit log.
- Apply least-privilege database roles.

## Main modules
1. Identity and access: users, roles, user-role assignments.
2. Catalog: games, publishers, developers, genres, platforms.
3. Digital library: ownership entitlements, wishlists, reviews.
4. Commerce: transaction headers and transaction line items.
5. Audit and reporting: activity logs, catalog/library/rating/purchase views.

## Scope and assumptions
- GameVault is a database-focused academic system, not a payment processor or game-download service.
- A successful purchase procedure records a completed transaction and creates a digital library entitlement. A production payment gateway would require a separate trusted integration and verified payment callback.
- PasswordHash is supplied by an application layer using Argon2id, bcrypt, or PBKDF2. SQL scripts do not implement password storage or authentication.
- Payment card information is intentionally excluded.
- Currency amounts are stored as decimal values with a currency code.

## Technology
- Microsoft SQL Server 2019 or later
- T-SQL
- SQL Server Management Studio (SSMS)

## Quick start
Run the scripts in database/ in numerical order, from 01_CreateDatabase.sql through 11_TestQueries.sql. Run each script in SSMS. The first script creates the database; later scripts target GameVaultDB.

## Important demo-data warning
The demo user's password hash is a placeholder, not a valid authentication credential. Replace it with a real application-generated hash before using any authentication layer.

## Academic extensions
Possible next iterations include downloadable content (DLC), achievements, game editions, regional pricing, moderation workflows, soft deletion, row-level security, temporal tables, and automated backup/restore exercises.