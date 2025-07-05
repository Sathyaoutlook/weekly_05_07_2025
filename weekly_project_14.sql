-- Project 14: Transport & Ticket Booking System

CREATE DATABASE IF NOT EXISTS TransportDB;
USE TransportDB;

CREATE TABLE Routes (
    route_id INT PRIMARY KEY,
    origin VARCHAR(100),
    destination VARCHAR(100),
    departure_time TIME
);

CREATE TABLE Passengers (
    passenger_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE Tickets (
    ticket_id INT PRIMARY KEY,
    route_id INT,
    passenger_id INT,
    seat_number INT CHECK (seat_number BETWEEN 1 AND 50),
    booking_time DATETIME,
    FOREIGN KEY (route_id) REFERENCES Routes(route_id),
    FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id)
);

INSERT INTO Routes (route_id, origin, destination, departure_time) VALUES
(1, 'Chennai', 'Bangalore', '08:30:00'),
(2, 'Delhi', 'Jaipur', '14:00:00');

INSERT INTO Passengers (passenger_id, name) VALUES
(101, 'Ravi Kumar'),
(102, 'Anjali Singh'),
(103, 'Karan Bedi');

INSERT INTO Tickets (ticket_id, route_id, passenger_id, seat_number, booking_time) VALUES
(1001, 1, 101, 10, '2025-07-03 09:00:00'),
(1002, 2, 102, 22, '2025-07-04 11:30:00'),
(1003, 1, 103, 15, '2025-07-05 07:45:00');

SELECT t.ticket_id, p.name, r.origin, r.destination, t.seat_number, t.booking_time
FROM Tickets t
JOIN Passengers p ON t.passenger_id = p.passenger_id
JOIN Routes r ON t.route_id = r.route_id;

SELECT * FROM Tickets
WHERE booking_time BETWEEN '2025-07-03' AND '2025-07-05';

SELECT seat_number,
    CASE
        WHEN seat_number IS NULL THEN 'Available'
        ELSE 'Booked'
    END AS status
FROM Tickets;

SELECT * FROM Tickets
WHERE seat_number IS NULL;

SELECT * FROM Tickets
WHERE seat_number BETWEEN 1 AND 10;
