-- Project 20: Warehouse Product Movement System

CREATE DATABASE IF NOT EXISTS WarehouseDB;
USE WarehouseDB;

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    stock INT CHECK (stock >= 0)
);

CREATE TABLE Inward (
    inward_id INT PRIMARY KEY,
    product_id INT,
    quantity INT CHECK (quantity >= 0),
    inward_date DATE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Outward (
    outward_id INT PRIMARY KEY,
    product_id INT,
    quantity INT CHECK (quantity >= 0),
    outward_date DATE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Products (product_id, product_name, stock) VALUES
(1, 'Steel Rod', 100),
(2, 'Copper Wire', 200);

START TRANSACTION;
INSERT INTO Inward (inward_id, product_id, quantity, inward_date) VALUES
(101, 1, 50, '2025-07-01'),
(102, 2, 30, '2025-07-01');

UPDATE Products SET stock = stock + 50 WHERE product_id = 1;
UPDATE Products SET stock = stock + 30 WHERE product_id = 2;
COMMIT;

START TRANSACTION;
INSERT INTO Outward (outward_id, product_id, quantity, outward_date) VALUES
(201, 1, 20, '2025-07-02'),
(202, 2, 50, '2025-07-02');

UPDATE Products SET stock = stock - 20 WHERE product_id = 1;
UPDATE Products SET stock = stock - 50 WHERE product_id = 2;
COMMIT;

SELECT product_name, stock FROM Products;

SELECT product_id, SUM(quantity) AS total_moved
FROM (
    SELECT product_id, quantity FROM Inward
    UNION ALL
    SELECT product_id, quantity FROM Outward
) AS movements
GROUP BY product_id;
