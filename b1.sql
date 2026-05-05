DROP DATABASE IF EXISTS Hospital_Management;
CREATE DATABASE Hospital_Management;
USE Hospital_Management;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255)
);

INSERT INTO Patients
(Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History) VALUES
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hong Van', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cuong', 25, 103, 'Negative', 'None');

-- TẠO VIEW BẢO MẬT
CREATE VIEW Reception_Patient_View AS
SELECT
    Patient_ID,
    Full_Name,
    Age,
    Room_Number
FROM Patients
WHERE Age >= 0
WITH CHECK OPTION;
/* WITH CHECK OPTION là cơ chế bảo vệ dữ liệu khi thao tác qua VIEW.
Nó bắt buộc: mọi INSERT hoặc UPDATE thực hiện qua VIEW phải thỏa điều kiện trong VIEW */

-- KIỂM TRA VIEW
-- Xác nhận các cột nhạy cảm đã bị ẩn
SELECT *
FROM Reception_Patient_View;

-- KIỂM TRA UPDATE HỢP LỆ
UPDATE Reception_Patient_View
SET Age = 35
WHERE Patient_ID = 1;

-- KIỂM TRA DỮ LIỆU SAU UPDATE
SELECT *
FROM Patients;

-- KIỂM TRA UPDATE KHÔNG HỢP LỆ
-- Age < 0 sẽ bị chặn bởi WITH CHECK OPTION
UPDATE Reception_Patient_View
SET Age = -5
WHERE Patient_ID = 2;

-- 9. XEM DỮ LIỆU GỐC
SELECT *
FROM Patients;

-- 10. XÓA VIEW (NẾU CẦN)
DROP VIEW Reception_Patient_View;