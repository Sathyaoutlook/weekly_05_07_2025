-- Project 8: Gym Membership System

CREATE DATABASE IF NOT EXISTS GymDB;
USE GymDB;

CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100),
    contact_number VARCHAR(15)
);

CREATE TABLE MembershipPlans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50),
    plan_fee DECIMAL(10,2)
);

CREATE TABLE ClassBookings (
    booking_id INT PRIMARY KEY,
    member_id INT,
    plan_id INT,
    booking_date DATE CHECK (booking_date >= '2025-01-01'),
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (plan_id) REFERENCES MembershipPlans(plan_id)
);

INSERT INTO Members (member_id, member_name, contact_number) VALUES
(1, 'Anita Sharma', '9876543210'),
(2, 'Ravi Kapoor', '9123456789'),
(3, 'Sweta Bansal', '9988776655');

INSERT INTO MembershipPlans (plan_id, plan_name, plan_fee) VALUES
(101, 'Monthly', 1500.00),
(102, 'Quarterly', 4000.00),
(103, 'Yearly', 12000.00);

INSERT INTO ClassBookings (booking_id, member_id, plan_id, booking_date) VALUES
(1001, 1, 101, '2025-07-01'),
(1002, 2, 103, '2025-07-02');

SELECT plan_id, COUNT(*) AS total_members
FROM ClassBookings
GROUP BY plan_id;

SELECT * FROM Members
WHERE member_name LIKE '%a%';

SELECT * FROM ClassBookings
WHERE booking_date IS NULL;

SELECT member_id
FROM ClassBookings
GROUP BY member_id
ORDER BY COUNT(*) DESC
LIMIT 1;

START TRANSACTION;

INSERT INTO ClassBookings (booking_id, member_id, plan_id, booking_date) VALUES
(1003, 3, 102, '2025-07-05');

INSERT INTO ClassBookings (booking_id, member_id, plan_id, booking_date) VALUES
(1004, 1, 103, '2025-07-06');

COMMIT;
