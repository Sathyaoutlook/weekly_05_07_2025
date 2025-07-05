-- Project 4: Library Management System 

CREATE DATABASE IF NOT EXISTS BookVault;
USE BookVault;

CREATE TABLE LibraryItems (
    item_id INT PRIMARY KEY,
    title VARCHAR(100),
    writer VARCHAR(100),
    is_available BOOLEAN DEFAULT TRUE
);

CREATE TABLE CardHolders (
    card_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    contact_email VARCHAR(100) UNIQUE
);

CREATE TABLE IssueLogs (
    log_id INT PRIMARY KEY,
    item_id INT NOT NULL,
    card_id INT NOT NULL,
    issue_date DATE NOT NULL,
    due_back DATE,
    returned_on DATE,
    FOREIGN KEY (item_id) REFERENCES LibraryItems(item_id),
    FOREIGN KEY (card_id) REFERENCES CardHolders(card_id)
);

DELIMITER $$

CREATE TRIGGER trg_due_check_insert
BEFORE INSERT ON IssueLogs
FOR EACH ROW
BEGIN
    IF NEW.due_back < NEW.issue_date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Due date must be on or after issue date';
    END IF;
END $$

CREATE TRIGGER trg_due_check_update
BEFORE UPDATE ON IssueLogs
FOR EACH ROW
BEGIN
    IF NEW.due_back < NEW.issue_date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Due date must be on or after issue date';
    END IF;
END $$

DELIMITER ;

INSERT INTO LibraryItems (item_id, title, writer, is_available) VALUES
(101, 'Sapiens', 'Yuval Noah Harari', TRUE),
(102, 'Atomic Habits', 'James Clear', TRUE),
(103, 'Think Like a Monk', 'Jay Shetty', TRUE);

INSERT INTO CardHolders (card_id, full_name, contact_email) VALUES
(501, 'Divya Narayanan', 'divya.n@example.com'),
(502, 'Akash Menon', 'akash.m@example.com');

START TRANSACTION;
INSERT INTO IssueLogs (log_id, item_id, card_id, issue_date, due_back, returned_on) VALUES
(1001, 101, 501, '2025-07-02', '2025-07-15', NULL),
(1002, 102, 502, '2025-07-03', '2025-07-14', NULL);
COMMIT;

UPDATE LibraryItems SET is_available = FALSE WHERE item_id IN (101, 102);

SELECT ch.full_name AS borrower, li.title AS book, il.issue_date, il.due_back
FROM IssueLogs il
JOIN CardHolders ch ON il.card_id = ch.card_id
JOIN LibraryItems li ON il.item_id = li.item_id;

SELECT item_id,
    CASE
        WHEN returned_on IS NULL THEN 'Borrowed'
        ELSE 'Returned'
    END AS status
FROM IssueLogs;

SELECT card_id, COUNT(*) AS books_issued
FROM IssueLogs
GROUP BY card_id;

SELECT title
FROM LibraryItems
WHERE item_id = (
    SELECT item_id
    FROM IssueLogs
    GROUP BY item_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
);
