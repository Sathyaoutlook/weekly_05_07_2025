-- Project 5: Sales and Inventory System

CREATE DATABASE IF NOT EXISTS SalesInventoryDB;
USE SalesInventoryDB;

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    sale_date DATE
);

CREATE TABLE SalesItems (
    item_id INT PRIMARY KEY,
    sale_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (sale_id) REFERENCES Sales(sale_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Products (product_id, product_name, category, price, stock) VALUES
(1, 'Fan', 'Electronics', 1500.00, 50),
(2, 'Notebook', 'Stationery', 40.00, 500),
(3, 'Pen', 'Stationery', 10.00, 300);

INSERT INTO Sales (sale_id, sale_date) VALUES
(101, '2025-07-01'),
(102, '2025-07-05');

INSERT INTO SalesItems (item_id, sale_id, product_id, quantity) VALUES
(201, 101, 1, 2),
(202, 101, 2, 5),
(203, 102, 3, 20);

UPDATE Products
SET stock = stock - 2
WHERE product_id = 1;

SELECT * FROM Products
ORDER BY category ASC, price DESC;

SELECT category, SUM(price * stock) AS total_value
FROM Products
GROUP BY category
HAVING total_value > 100000;

SELECT p.product_name, SUM(si.quantity) AS total_sold
FROM Products p
JOIN SalesItems si ON p.product_id = si.product_id
GROUP BY p.product_name, p.category;

START TRANSACTION;

INSERT INTO Sales (sale_id, sale_date) VALUES
(103, '2025-07-07');

INSERT INTO SalesItems (item_id, sale_id, product_id, quantity) VALUES
(204, 103, 2, 10),
(205, 103, 3, 15);

UPDATE Products
SET stock = stock - 10
WHERE product_id = 2;

UPDATE Products
SET stock = stock - 15
WHERE product_id = 3;

COMMIT;
