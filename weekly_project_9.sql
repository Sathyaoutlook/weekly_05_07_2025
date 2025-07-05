-- Project 9: Restaurant Order Management System

CREATE DATABASE IF NOT EXISTS RestaurantDB;
USE RestaurantDB;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE MenuItems (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    price DECIMAL(8,2)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE OrderDetails (
    detail_id INT PRIMARY KEY,
    order_id INT,
    item_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (item_id) REFERENCES MenuItems(item_id)
);

INSERT INTO Customers (customer_id, customer_name) VALUES
(1, 'Rahul Jain'),
(2, 'Aditi Kapoor');

INSERT INTO MenuItems (item_id, item_name, price) VALUES
(101, 'Paneer Tikka', 180.00),
(102, 'Masala Dosa', 120.00),
(103, 'Veg Burger', 150.00);

INSERT INTO Orders (order_id, customer_id, order_date) VALUES
(1001, 1, '2025-07-01'),
(1002, 2, '2025-07-02');

INSERT INTO OrderDetails (detail_id, order_id, item_id, quantity) VALUES
(2001, 1001, 101, 2),
(2002, 1001, 103, 1),
(2003, 1002, 102, 3);

SELECT o.order_id, c.customer_name, m.item_name, d.quantity, m.price, (d.quantity * m.price) AS total
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN OrderDetails d ON o.order_id = d.order_id
JOIN MenuItems m ON d.item_id = m.item_id;

SELECT order_id, SUM(d.quantity * m.price) AS order_total
FROM OrderDetails d
JOIN MenuItems m ON d.item_id = m.item_id
GROUP BY order_id;

SELECT c.customer_id, c.customer_name, SUM(d.quantity * m.price) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN OrderDetails d ON o.order_id = d.order_id
JOIN MenuItems m ON d.item_id = m.item_id
GROUP BY c.customer_id, c.customer_name
HAVING total_spent > 300;

START TRANSACTION;

INSERT INTO Orders (order_id, customer_id, order_date) VALUES
(1003, 1, '2025-07-04');

INSERT INTO OrderDetails (detail_id, order_id, item_id, quantity) VALUES
(2004, 1003, 101, 1),
(2005, 1003, 102, 2);

COMMIT;
