-- Project 7: Hospital Patient Record System

CREATE DATABASE IF NOT EXISTS HospitalDB;
USE HospitalDB;

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100)
);

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    gender VARCHAR(10),
    age INT
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Doctors (doctor_id, doctor_name, specialization) VALUES
(1, 'Dr. Asha Kumar', 'Cardiologist'),
(2, 'Dr. Rakesh Nair', 'Neurologist');

INSERT INTO Patients (patient_id, patient_name, gender, age) VALUES
(101, 'Meera Sen', 'Female', 45),
(102, 'Rohan Singh', 'Male', 30),
(103, 'Anjali Verma', 'Female', 52);

INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(1001, 101, 1, '2025-07-01', 'Completed'),
(1002, 102, 2, '2025-07-05', 'Upcoming'),
(1003, 103, 1, '2025-07-07', 'Cancelled');

SELECT p.patient_name, d.doctor_name, a.appointment_date
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id;

SELECT * FROM Appointments
WHERE appointment_date BETWEEN '2025-07-01' AND '2025-07-10';

SELECT * FROM Appointments
WHERE status LIKE 'Upcoming';

SELECT appointment_id, 
    CASE 
        WHEN status = 'Upcoming' THEN 'Upcoming' 
        WHEN status = 'Completed' THEN 'Completed'
        WHEN status = 'Cancelled' THEN 'Cancelled'
        ELSE 'Unknown'
    END AS appointment_status
FROM Appointments;

START TRANSACTION;

UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 1002;

UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 1003;

ROLLBACK;

COMMIT;
