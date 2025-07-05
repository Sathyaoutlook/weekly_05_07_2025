-- Project 18: Freelance Project Tracker

CREATE DATABASE IF NOT EXISTS FreelanceDB;
USE FreelanceDB;

CREATE TABLE Freelancers (
    freelancer_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    freelancer_id INT,
    project_title VARCHAR(100),
    status VARCHAR(50),
    FOREIGN KEY (freelancer_id) REFERENCES Freelancers(freelancer_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    project_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);

INSERT INTO Freelancers (freelancer_id, name) VALUES
(1, 'Rohan Verma'),
(2, 'Neha Jain');

INSERT INTO Projects (project_id, freelancer_id, project_title, status) VALUES
(101, 1, 'Website Redesign', 'Completed'),
(102, 1, 'Mobile App UI', 'Pending'),
(103, 2, 'Logo Design', 'Completed');

INSERT INTO Payments (payment_id, project_id, amount, payment_date) VALUES
(201, 101, 15000.00, '2025-07-01'),
(202, 103, 8000.00, '2025-07-02');

SELECT freelancer_id, project_title,
    CASE
        WHEN status = 'Completed' THEN 'Done'
        WHEN status = 'Pending' THEN 'In Progress'
        ELSE 'Unknown'
    END AS project_status
FROM Projects;

SELECT freelancer_id, SUM(amount) AS total_earned
FROM Projects p
JOIN Payments pay ON p.project_id = pay.project_id
GROUP BY freelancer_id;

SELECT f.name, SUM(pay.amount) AS earnings
FROM Freelancers f
JOIN Projects p ON f.freelancer_id = p.freelancer_id
JOIN Payments pay ON p.project_id = pay.project_id
GROUP BY f.name
ORDER BY earnings DESC
LIMIT 1;
