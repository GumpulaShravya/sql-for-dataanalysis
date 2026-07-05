# Task 4: SQL for Data Analysis

## Objective
The objective of this task is to use SQL queries to create, manage, and analyze data in a relational database using MySQL.

## Tools Used
- MySQL Workbench
- MySQL Server

## Database
Database Name: `ecommerce`

## Tables Created
- Customers
- Orders
- Products

## Operations Performed
- Created a database
- Created tables with primary and foreign keys
- Inserted sample data into tables
- Retrieved all records using `SELECT`
- Filtered records using `WHERE`
- Sorted records using `ORDER BY`
- Calculated average using `AVG()`
- Counted records using `COUNT()`
- Joined tables using `INNER JOIN`

## Sample Queries
```sql
SELECT * FROM customers;

SELECT * FROM orders
WHERE total_amount > 1000;

SELECT * FROM products
WHERE price > 1000;

SELECT * FROM orders
ORDER BY total_amount DESC;

SELECT AVG(price) AS average_price
FROM products;

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT c.customer_name, o.order_id, o.total_amount
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;

## Files Included
- `queries.sql` – SQL script containing database creation, table creation, data insertion, and analysis queries.
- `README.md` – Project documentation.
- Screenshots of SQL queries and outputs.

## Outcome
Successfully created an e-commerce database, inserted sample data, and performed SQL queries to analyze and retrieve meaningful business information using MySQL.
