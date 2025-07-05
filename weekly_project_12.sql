-- Project 12: Donation and NGO System

CREATE DATABASE IF NOT EXISTS DonationDB;
USE DonationDB;

CREATE TABLE Donors (
    donor_id INT PRIMARY KEY,
    donor_name VARCHAR(100),
    contact VARCHAR(15)
);

CREATE TABLE Campaigns (
    campaign_id INT PRIMARY KEY,
    campaign_name VARCHAR(100),
    goal_amount DECIMAL(10,2)
);

CREATE TABLE Donations (
    donation_id INT PRIMARY KEY,
    donor_id INT,
    campaign_id INT,
    amount DECIMAL(10,2) CHECK (amount > 0),
    donation_date DATE,
    FOREIGN KEY (donor_id) REFERENCES Donors(donor_id),
    FOREIGN KEY (campaign_id) REFERENCES Campaigns(campaign_id)
);

INSERT INTO Donors (donor_id, donor_name, contact) VALUES
(1, 'Rahul Verma', '9876543210'),
(2, 'Sneha Agarwal', '9123456789');

INSERT INTO Campaigns (campaign_id, campaign_name, goal_amount) VALUES
(101, 'Clean Water', 50000.00),
(102, 'Education Fund', 100000.00);

INSERT INTO Donations (donation_id, donor_id, campaign_id, amount, donation_date) VALUES
(1001, 1, 101, 5000.00, '2025-07-01'),
(1002, 2, 102, 15000.00, '2025-07-02'),
(1003, 1, 102, 3000.00, '2025-07-03');

SELECT donor_name, campaign_name, amount,
    CASE
        WHEN amount >= 10000 THEN 'Large'
        WHEN amount >= 5000 THEN 'Medium'
        ELSE 'Small'
    END AS donation_size
FROM Donations d
JOIN Donors ON d.donor_id = Donors.donor_id
JOIN Campaigns ON d.campaign_id = Campaigns.campaign_id;

SELECT donor_id, SUM(amount) AS total_donated
FROM Donations
GROUP BY donor_id;

SELECT campaign_id, SUM(amount) AS total_collected
FROM Donations
GROUP BY campaign_id;

SELECT donor_id, SUM(amount) AS total
FROM Donations
GROUP BY donor_id
ORDER BY total DESC
LIMIT 1;
