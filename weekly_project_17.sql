-- Project 17: Movie Ticket Booking System

CREATE DATABASE IF NOT EXISTS MovieDB;
USE MovieDB;

CREATE TABLE Movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(100)
);

CREATE TABLE Shows (
    show_id INT PRIMARY KEY,
    movie_id INT,
    show_time DATETIME,
    screen_no INT,
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id)
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE Tickets (
    ticket_id INT PRIMARY KEY,
    show_id INT,
    customer_id INT,
    seat_no INT,
    FOREIGN KEY (show_id) REFERENCES Shows(show_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Movies (movie_id, title) VALUES
(1, 'Pathaan'),
(2, 'Jawan');

INSERT INTO Shows (show_id, movie_id, show_time, screen_no) VALUES
(101, 1, '2025-07-05 18:00:00', 1),
(102, 2, '2025-07-05 21:00:00', 2);

INSERT INTO Customers (customer_id, customer_name) VALUES
(201, 'Kiran Rao'),
(202, 'Sameer Khan');

INSERT INTO Tickets (ticket_id, show_id, customer_id, seat_no) VALUES
(301, 101, 201, 5),
(302, 102, 202, 8),
(303, 101, 202, 6);

SELECT t.ticket_id, c.customer_name, m.title, s.show_time, s.screen_no, t.seat_no
FROM Tickets t
JOIN Customers c ON t.customer_id = c.customer_id
JOIN Shows s ON t.show_id = s.show_id
JOIN Movies m ON s.movie_id = m.movie_id;

SELECT m.title, COUNT(*) AS total_tickets
FROM Tickets t
JOIN Shows s ON t.show_id = s.show_id
JOIN Movies m ON s.movie_id = m.movie_id
GROUP BY m.title;

START TRANSACTION;
INSERT INTO Tickets (ticket_id, show_id, customer_id, seat_no) VALUES
(304, 101, 201, 7),
(305, 102, 202, 9);
ROLLBACK;
