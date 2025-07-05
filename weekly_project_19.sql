-- Project 19: Clinic and Medical Record System

CREATE DATABASE IF NOT EXISTS ClinicDB;
USE ClinicDB;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    contact VARCHAR(15)
);

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(100)
);

CREATE TABLE Visits (
    visit_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    visit_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Prescriptions (
    prescription_id INT PRIMARY KEY,
    visit_id INT,
    medicine VARCHAR(100),
    dosage VARCHAR(50),
    FOREIGN KEY (visit_id) REFERENCES Visits(visit_id)
);

INSERT INTO Patients (patient_id, name, contact) VALUES
(1, 'Sunita Rao', '9876543210'),
(2, 'Deepak Sharma', '9823456789');

INSERT INTO Doctors (doctor_id, name, specialization) VALUES
(101, 'Dr. Mehta', 'Dermatology'),
(102, 'Dr. Das', 'Cardiology');

INSERT INTO Visits (visit_id, patient_id, doctor_id, visit_date) VALUES
(1001, 1, 101, '2025-07-01'),
(1002, 2, 102, '2025-07-02');

START TRANSACTION;
INSERT INTO Prescriptions (prescription_id, visit_id, medicine, dosage) VALUES
(201, 1001, 'Cetirizine', '1 tablet daily'),
(202, 1002, 'Aspirin', '75mg once a day');
COMMIT;

SELECT p.name AS patient_name, d.name AS doctor_name, v.visit_date
FROM Visits v
JOIN Patients p ON v.patient_id = p.patient_id
JOIN Doctors d ON v.doctor_id = d.doctor_id;

SELECT patient_id
FROM Visits
WHERE visit_id NOT IN (SELECT DISTINCT visit_id FROM Prescriptions);
