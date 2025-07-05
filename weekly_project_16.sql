-- Project 16: Attendance Management System

CREATE DATABASE IF NOT EXISTS AttendanceDB;
USE AttendanceDB;

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100)
);

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    emp_id INT,
    check_in TIME,
    check_out TIME,
    attendance_date DATE,
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id),
    CHECK (check_out >= check_in)
);

INSERT INTO Employees (emp_id, emp_name) VALUES
(1, 'Amit Roy'),
(2, 'Pooja Singh'),
(3, 'Naveen Kumar');

INSERT INTO Attendance (attendance_id, emp_id, check_in, check_out, attendance_date) VALUES
(101, 1, '09:00:00', '17:30:00', '2025-07-01'),
(102, 2, '09:15:00', '18:00:00', '2025-07-01'),
(103, 3, '08:55:00', '17:45:00', '2025-07-01');

SELECT emp_name, check_in
FROM Attendance
JOIN Employees ON Attendance.emp_id = Employees.emp_id
WHERE check_in BETWEEN '08:00:00' AND '09:00:00';

SELECT emp_id
FROM Attendance
GROUP BY emp_id
ORDER BY COUNT(*) DESC
LIMIT 1;

START TRANSACTION;
INSERT INTO Attendance (attendance_id, emp_id, check_in, check_out, attendance_date) VALUES
(104, 1, '09:05:00', '17:15:00', '2025-07-02'),
(105, 2, '09:10:00', '17:50:00', '2025-07-02'),
(106, 3, '08:50:00', '17:40:00', '2025-07-02');
COMMIT;
