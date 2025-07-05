-- Project 3: Online Shopping Platform Database

CREATE DATABASE IF NOT EXISTS ShoppingDB;
USE ShoppingDB;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) CHECK (price > 0),
    stock INT CHECK (stock >= 0)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE OrderItems (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT CHECK (quantity > 0),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Customers (customer_id, customer_name, email) VALUES
(1, 'Ankit Desai', 'ankit@example.com'),
(2, 'Smita Rao', 'smita@example.com');

INSERT INTO Products (product_id, product_name, price, stock) VALUES
(101, 'Wireless Mouse', 899.00, 50),
(102, 'Keyboard', 1299.00, 40),
(103, 'USB-C Cable', 299.00, 100);

INSERT INTO Orders (order_id, customer_id, order_date) VALUES
(201, 1, '2025-07-05'),
(202, 2, '2025-07-06');

INSERT INTO OrderItems (item_id, order_id, product_id, quantity) VALUES
(301, 201, 101, 2),
(302, 201, 103, 1),
(303, 202, 102, 1);

SELECT c.customer_name, o.order_id, p.product_name, oi.quantity
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN OrderItems oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id;

SELECT o.order_id, SUM(p.price * oi.quantity) AS total_order_value
FROM Orders o
JOIN OrderItems oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY o.order_id;

SELECT * FROM Products
WHERE price BETWEEN 500 AND 1500;

SELECT * FROM Products
WHERE stock IS NOT NULL;

SELECT o.order_id, c.customer_name, oi.quantity, p.product_name
FROM Orders o
LEFT JOIN OrderItems oi ON o.order_id = oi.order_id
LEFT JOIN Products p ON oi.product_id = p.product_id
LEFT JOIN Customers c ON o.customer_id = c.customer_id;

SELECT product_id
FROM OrderItems
GROUP BY product_id
ORDER BY SUM(quantity) DESC
LIMIT 1;
