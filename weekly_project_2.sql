-- Project 2: Student Course Registration System

CREATE DATABASE IF NOT EXISTS StudentDB;
USE StudentDB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students (student_id, student_name) VALUES
(1, 'Karan Patel'),
(2, 'Sonal Mehta'),
(3, 'Ravi Prasad');

INSERT INTO Courses (course_id, course_name) VALUES
(101, 'Mathematics'),
(102, 'Physics'),
(103, 'Computer Science');

INSERT INTO Enrollments (enrollment_id, student_id, course_id, enrollment_date) VALUES
(1001, 1, 101, '2025-07-05'),
(1002, 2, 102, '2025-07-05'),
(1003, 3, 103, '2025-07-05'),
(1004, 1, 103, '2025-07-06');

SELECT s.student_name, c.course_name
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id;

SELECT DISTINCT student_name FROM Students;

SELECT * FROM Courses
WHERE course_name LIKE '%Science%';

SELECT * FROM Enrollments
WHERE enrollment_date BETWEEN '2025-07-01' AND '2025-07-31';

SELECT course_id, COUNT(*) AS total_enrolled
FROM Enrollments
GROUP BY course_id;

START TRANSACTION;

SAVEPOINT enroll_batch;

INSERT INTO Enrollments (enrollment_id, student_id, course_id, enrollment_date) VALUES
(1005, 2, 101, '2025-07-06');

ROLLBACK TO enroll_batch;

COMMIT;
