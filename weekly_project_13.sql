-- Project 13: Event Registration System

CREATE DATABASE IF NOT EXISTS EventRegDB;
USE EventRegDB;

CREATE TABLE Events (
    event_id INT PRIMARY KEY,
    event_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE Participants (
    participant_id INT PRIMARY KEY,
    participant_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE Registrations (
    registration_id INT PRIMARY KEY,
    event_id INT,
    participant_id INT,
    FOREIGN KEY (event_id) REFERENCES Events(event_id),
    FOREIGN KEY (participant_id) REFERENCES Participants(participant_id),
    UNIQUE (event_id, participant_id)
);

INSERT INTO Events (event_id, event_name, location) VALUES
(1, 'Tech Summit', 'Delhi'),
(2, 'Health Expo', 'Mumbai');

INSERT INTO Participants (participant_id, participant_name, city) VALUES
(101, 'Ankit Mehra', 'Delhi'),
(102, 'Sneha Pillai', 'Chennai'),
(103, 'Rajeev Nair', 'Mumbai');

INSERT INTO Registrations (registration_id, event_id, participant_id) VALUES
(1001, 1, 101),
(1002, 2, 102),
(1003, 1, 103);

SELECT e.event_name, p.participant_name, p.city
FROM Registrations r
JOIN Events e ON r.event_id = e.event_id
JOIN Participants p ON r.participant_id = p.participant_id;

SELECT DISTINCT city FROM Participants;

SELECT event_id, COUNT(*) AS total_participants
FROM Registrations
GROUP BY event_id;

SELECT event_id, COUNT(*) AS registration_count
FROM Registrations
GROUP BY event_id
ORDER BY registration_count DESC
LIMIT 1;
