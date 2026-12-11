-- Pharmacy Database Project Script
-- Step 1: Create Database
CREATE DATABASE IF NOT EXISTS PharmacyDB;
USE PharmacyDB;
-- Step 2: Create Tables
CREATE TABLE Supplier (
  SupplierID INT PRIMARY KEY AUTO_INCREMENT,
  Name VARCHAR(100) NOT NULL,
  Contact VARCHAR(20),
  Address VARCHAR(150)
);

CREATE TABLE Medicine (
  MedicineID INT PRIMARY KEY AUTO_INCREMENT,
  Name VARCHAR(100) NOT NULL,
  Category VARCHAR(50),
  Price DECIMAL(8,2) NOT NULL,
  Quantity INT NOT NULL,
  ExpiryDate DATE,
  SupplierID INT,
  FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID)
);

CREATE TABLE Customer (
  CustomerID INT PRIMARY KEY AUTO_INCREMENT,
  Name VARCHAR(100) NOT NULL,
  ContactNumber VARCHAR(15)
);

CREATE TABLE Sales (
  SaleID INT PRIMARY KEY AUTO_INCREMENT,
  CustomerID INT,
  SaleDate DATE,
  TotalAmount DECIMAL(10,2),
  FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE SaleDetails (
  SaleDetailID INT PRIMARY KEY AUTO_INCREMENT,
  SaleID INT,
  MedicineID INT,
  QuantitySold INT,
  Subtotal DECIMAL(10,2),
  FOREIGN KEY (SaleID) REFERENCES Sales(SaleID),
  FOREIGN KEY (MedicineID) REFERENCES Medicine(MedicineID)
);

-- Step 3: Insert Sample Data
INSERT INTO Supplier (Name, Contact, Address)
VALUES 
('HealthCare Supply Co.', '012-3456789', 'Kuala Lumpur, Malaysia'),
('PharmaLink Sdn Bhd', '013-6547890', 'Selangor, Malaysia');
INSERT INTO Medicine (Name, Category, Price, Quantity, ExpiryDate, SupplierID)
VALUES 
('Paracetamol', 'Pain Relief', 5.00, 200, '2026-12-31', 1),
('Amoxicillin', 'Antibiotic', 12.50, 150, '2027-01-10', 2),
('Cough Syrup', 'Cold & Flu', 8.00, 100, '2025-10-05', 1);
INSERT INTO Customer (Name, ContactNumber)
VALUES 
('Aisha Ali', '019-9876543'),
('Mohd Amir', '017-4567891');
INSERT INTO Sales (CustomerID, SaleDate, TotalAmount)
VALUES 
(1, '2025-11-01', 25.00),
(2, '2025-11-03', 37.50);
INSERT INTO SaleDetails (SaleID, MedicineID, QuantitySold, Subtotal)
VALUES 
(1, 1, 5, 25.00),
(2, 2, 3, 37.50);




-- Step 4: Test Queries

-- View all medicines
SELECT * FROM Medicine;

-- View joined sales details
SELECT s.SaleID, c.Name AS Customer, m.Name AS Medicine, sd.QuantitySold, s.TotalAmount
FROM Sales s
JOIN Customer c ON s.CustomerID = c.CustomerID
JOIN SaleDetails sd ON s.SaleID = sd.SaleID
JOIN Medicine m ON sd.MedicineID = m.MedicineID;

-- Step 5: Update Example
UPDATE Medicine SET Quantity = Quantity - 5 WHERE MedicineID = 1;

-- Step 6: Delete Example
DELETE FROM Medicine WHERE ExpiryDate < CURDATE();

-- End of Script



