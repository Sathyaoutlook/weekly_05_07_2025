-- Project 11: University Grading System

CREATE DATABASE IF NOT EXISTS UniversityDB;
USE UniversityDB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100)
);

CREATE TABLE Subjects (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100)
);

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject_id INT,
    score INT CHECK (score BETWEEN 0 AND 100),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id)
);

INSERT INTO Students (student_id, student_name) VALUES
(1, 'Karan Singh'),
(2, 'Megha Reddy');

INSERT INTO Subjects (subject_id, subject_name) VALUES
(101, 'Mathematics'),
(102, 'Physics'),
(103, 'Chemistry');

INSERT INTO Marks (mark_id, student_id, subject_id, score) VALUES
(1001, 1, 101, 88),
(1002, 1, 102, 92),
(1003, 1, 103, 75),
(1004, 2, 101, 95),
(1005, 2, 102, 98),
(1006, 2, 103, 90);

SELECT student_name, subject_name, score,
    CASE
        WHEN score >= 90 THEN 'A'
        WHEN score >= 75 THEN 'B'
        WHEN score >= 60 THEN 'C'
        ELSE 'F'
    END AS grade
FROM Marks
JOIN Students ON Marks.student_id = Students.student_id
JOIN Subjects ON Marks.subject_id = Subjects.subject_id;

SELECT student_id, AVG(score) AS gpa
FROM Marks
GROUP BY student_id;

SELECT s.student_name, subj.subject_name, m.score
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Subjects subj ON m.subject_id = subj.subject_id;

SELECT student_id, AVG(score) AS avg_score
FROM Marks
GROUP BY student_id
HAVING avg_score > 85;

SELECT s.subject_id, subject_name, MAX(score) AS top_score
FROM Marks m
JOIN Subjects s ON m.subject_id = s.subject_id
GROUP BY s.subject_id, s.subject_name;
