# Sound House Music SQL Database Project

## Project Overview

Sound House Music is a fictional music retailer specializing in new and used musical instruments, equipment, and accessories. This project demonstrates the design and implementation of a relational database using Microsoft SQL Server.

The database was developed to support essential retail operations, including customer management, employee records, product inventory, order processing, payment tracking, and business reporting.

## Database Structure

The database consists of seven related tables:

- **Customers:** Stores customer contact information.
- **Employees:** Maintains employee information and job titles.
- **Products:** Stores product descriptions, categories, prices, and product types.
- **Inventory:** Tracks available quantities and product condition.
- **Orders:** Records customer purchases, order dates, and sales channels.
- **OrderDetails:** Stores products and quantities associated with each order.
- **Payments:** Tracks payment methods, statuses, and transaction references.

Primary keys, foreign keys, and CHECK constraints help maintain data integrity and establish relationships between tables.

## Project Files

| File | Description |
|---|---|
| `DDL.sql` | Creates the database tables and inserts sample records. |
| `DML.sql` | Demonstrates DELETE and UPDATE operations. |
| `REPORT.sql` | Contains business reporting queries and a monthly revenue crosstab. |

## SQL Features Demonstrated

- Database and table creation
- Primary and foreign key relationships
- Data integrity constraints
- INSERT, UPDATE, and DELETE statements
- SELECT queries and table joins
- Aggregate functions, including SUM and COUNT
- GROUP BY and ORDER BY clauses
- SQL Server PIVOT for crosstab reporting

## Business Reporting

The reporting scripts provide information to support business decisions, including:

- Monthly revenue by customer
- Monthly revenue by product
- Product counts by category
- Low-inventory identification
- Revenue by sales channel
- Top-selling products
- Monthly revenue by product category using a crosstab

## Technologies Used

- Microsoft SQL Server 2022 Express
- SQL Server Management Studio (SSMS)
- Transact-SQL (T-SQL)
- GitHub Desktop

## Project Purpose

The purpose of this project is to demonstrate how relational database design and SQL queries can support retail operations, improve inventory visibility, maintain accurate transaction records, and provide useful business reporting.
