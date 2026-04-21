CREATE DATABASE CUSTOMER;
USE CUSTOMER;
CREATE TABLE CUSTOMER (
CustomerID INT AUTO_INCREMENT PRIMARY KEY,
FullName VARCHAR(100),
Email VARCHAR(100),
City VARCHAR(50),
LastPurchaseDate DATE,
Startus VARCHAR(20),
Gender VARCHAR(10),
DateOfBirth Date,
Points INT,
Address VARCHAR(255)
);

INSERT INTO CUSTOMER (FullName, Email, City, LastPurchaseDate, Startus)
VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'),
-- khách tiềm năng hơn 6 tháng
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),
-- Mới mua (loại)
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),
-- Lỗi: không có email
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),
-- Tài khoản bị khóa
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');
-- Sai thành phố

SELECT FullName, Email FROM CUSTOMER
WHERE City = 'Hà Nội' AND LastPurchaseDate < '2025-10-01' AND Email IS NOT NULL AND Startus = 'Active';
