USE ecommerce;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);
INSERT INTO customers VALUES
(1,'Rahul','Mumbai'),
(2,'Priya','Delhi'),
(3,'Anil','Hyderabad');

INSERT INTO orders VALUES
(101,1,'2026-01-05',1200.50),
(102,2,'2026-01-06',2200.00),
(103,1,'2026-01-07',800.00);

INSERT INTO products VALUES
(1,'Laptop','Technology',55000),
(2,'Mouse','Technology',800),
(3,'Chair','Furniture',3500);
SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM orders
WHERE total_amount>1000;
SELECT * FROM customers
WHERE  city='DELHI';
SELECT * FROM products
WHERE price>1000;
SELECT * FROM orders
ORDER BY total_amount DESC;
SELECT AVG(price) AS average_price
FROM products;
SELECT COUNT(*) AS total_customers
FROM customers;
SELECT c.customer_name,
o.order_id,
o.total_amount
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id;