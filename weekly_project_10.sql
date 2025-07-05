-- Project 10: Hotel Booking System

CREATE DATABASE IF NOT EXISTS HotelBookingDB;
USE HotelBookingDB;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_type VARCHAR(50),
    price_per_night DECIMAL(10,2),
    is_available BOOLEAN
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    customer_id INT,
    room_id INT,
    check_in DATE,
    check_out DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id),
    CHECK (check_out > check_in)
);

INSERT INTO Rooms (room_id, room_type, price_per_night, is_available) VALUES
(1, 'Single', 1500.00, TRUE),
(2, 'Double', 2500.00, TRUE),
(3, 'Suite', 4000.00, TRUE);

INSERT INTO Customers (customer_id, customer_name) VALUES
(101, 'Aryan Sharma'),
(102, 'Priya Soni');

INSERT INTO Bookings (booking_id, customer_id, room_id, check_in, check_out) VALUES
(1001, 101, 1, '2025-07-05', '2025-07-07'),
(1002, 102, 2, '2025-07-10', '2025-07-12');

UPDATE Rooms
SET is_available = FALSE
WHERE room_id IN (1, 2);

SELECT * FROM Bookings
WHERE check_in BETWEEN '2025-07-01' AND '2025-07-15';

SELECT * FROM Rooms
WHERE is_available = TRUE;

SELECT room_id, room_type,
    CASE
        WHEN is_available = TRUE THEN 'Available'
        ELSE 'Booked'
    END AS status
FROM Rooms;

SELECT customer_name, check_in, check_out
FROM Customers c
JOIN Bookings b ON c.customer_id = b.customer_id
ORDER BY check_in;
