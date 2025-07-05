-- Project 6: Banking and Account System

CREATE DATABASE IF NOT EXISTS BankingDB;
USE BankingDB;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    balance DECIMAL(12,2) CHECK (balance >= 0),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT NOT NULL,
    transaction_type VARCHAR(10),
    amount DECIMAL(10,2),
    transaction_date DATE,
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);

INSERT INTO Customers (customer_id, customer_name) VALUES
(1, 'Arjun Bhatia'),
(2, 'Sneha Rao');

INSERT INTO Accounts (account_id, customer_id, balance) VALUES
(101, 1, 5000.00),
(102, 2, 7500.00);

INSERT INTO Transactions (transaction_id, account_id, transaction_type, amount, transaction_date) VALUES
(201, 101, 'Credit', 2000.00, '2025-07-05'),
(202, 101, 'Debit', 1000.00, '2025-07-06'),
(203, 102, 'Credit', 2500.00, '2025-07-06');

UPDATE Accounts
SET balance = balance + 2000
WHERE account_id = 101;

UPDATE Accounts
SET balance = balance - 1000
WHERE account_id = 101;

SELECT customer_name, balance
FROM Customers c
JOIN Accounts a ON c.customer_id = a.customer_id
ORDER BY balance DESC
LIMIT 1;

START TRANSACTION;

UPDATE Accounts
SET balance = balance - 3000
WHERE account_id = 101;

UPDATE Accounts
SET balance = balance + 3000
WHERE account_id = 102;

INSERT INTO Transactions (transaction_id, account_id, transaction_type, amount, transaction_date)
VALUES (204, 101, 'Debit', 3000.00, '2025-07-07');

INSERT INTO Transactions (transaction_id, account_id, transaction_type, amount, transaction_date)
VALUES (205, 102, 'Credit', 3000.00, '2025-07-07');

COMMIT;
