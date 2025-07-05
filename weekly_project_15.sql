-- Project 15: Retail Customer Loyalty Tracker

CREATE DATABASE IF NOT EXISTS LoyaltyDB;
USE LoyaltyDB;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2),
    transaction_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Rewards (
    reward_id INT PRIMARY KEY,
    customer_id INT,
    points INT,
    tier VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Customers (customer_id, customer_name) VALUES
(1, 'Arjun Das'),
(2, 'Nisha Mehta');

INSERT INTO Transactions (transaction_id, customer_id, amount, transaction_date) VALUES
(101, 1, 5000.00, '2025-07-01'),
(102, 1, 3000.00, '2025-07-02'),
(103, 2, 8000.00, '2025-07-03');

INSERT INTO Rewards (reward_id, customer_id, points, tier) VALUES
(201, 1, 80, 'Silver'),
(202, 2, 120, 'Gold');

UPDATE Rewards
SET points = points + 20
WHERE customer_id = 1;

SELECT customer_name, SUM(amount) AS total_spent
FROM Transactions
JOIN Customers ON Transactions.customer_id = Customers.customer_id
GROUP BY customer_name;

SELECT customer_id, points,
    CASE
        WHEN points >= 100 THEN 'Gold'
        WHEN points >= 50 THEN 'Silver'
        ELSE 'Bronze'
    END AS current_tier
FROM Rewards;
