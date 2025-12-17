CREATE DATABASE EnergyBI;
GO
USE EnergyBI;

CREATE TABLE Regions (
    RegionID INT PRIMARY KEY,
    RegionName VARCHAR(50)
);

CREATE TABLE TariffPlans (
    TariffID INT PRIMARY KEY,
    PlanName VARCHAR(50),
    TariffRate DECIMAL(6,2)
);

CREATE TABLE Households (
    HouseholdID INT PRIMARY KEY,
    HouseholdType VARCHAR(50),
    RegionID INT,
    TariffID INT,
    FOREIGN KEY (RegionID) REFERENCES Regions(RegionID),
    FOREIGN KEY (TariffID) REFERENCES TariffPlans(TariffID)
);
Go
INSERT INTO Regions VALUES
(1, 'Urban'),
(2, 'Suburban'),
(3, 'Rural');

INSERT INTO TariffPlans VALUES
(1, 'Normal', 0.25),
(2, 'Peak', 0.40);

INSERT INTO Households VALUES
(101, 'Apartment', 1, 1),
(102, 'Villa', 2, 2),
(103, 'Apartment', 3, 1);