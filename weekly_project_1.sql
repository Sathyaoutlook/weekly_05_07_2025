-- Project 1: Employee Management System

CREATE DATABASE IF NOT EXISTS EmployeeDB;
USE EmployeeDB;

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary DECIMAL(10,2) CHECK (salary > 3000),
    department_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES Departments(dept_id)
);

INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Human Resources'),
(2, 'Finance'),
(3, 'Engineering');

INSERT INTO Employees (emp_id, emp_name, email, salary, department_id) VALUES
(101, 'Aarav Sharma', 'aarav.sharma@example.com', 5500.00, 1),
(102, 'Meera Iyer', 'meera.iyer@example.com', 7200.00, 2),
(103, 'Rohit Verma', 'rohit.verma@example.com', 6400.00, 3);

UPDATE Employees
SET department_id = 2, salary = 7600.00
WHERE emp_id = 103;

DELETE FROM Employees
WHERE emp_id = 102;

SELECT e.emp_name, e.email, d.dept_name, e.salary
FROM Employees e
JOIN Departments d ON e.department_id = d.dept_id;

SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM Employees e
JOIN Departments d ON e.department_id = d.dept_id
GROUP BY d.dept_name;

START TRANSACTION;

SAVEPOINT before_update;

UPDATE Employees
SET salary = salary + 1000
WHERE department_id = 3;

COMMIT;
