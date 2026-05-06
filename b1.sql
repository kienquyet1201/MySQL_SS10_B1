CREATE DATABASE session10_1;
USE session10_1;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255)
);

-- Thêm dữ liệu 
INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cường', 25, 103, 'Negative', 'None');

-- tạo view bảo mật
CREATE VIEW Reception_Patient_View AS
SELECT Patient_ID,Full_Name,Age,Room_Number
FROM Patients
WHERE Age >= 0
WITH CHECK OPTION;

SELECT * FROM Reception_Patient_View;
-- KIỂM TRA UPDATE HỢP LỆ 
UPDATE Reception_Patient_View
SET Age = 20
WHERE Patient_ID = 1;
-- KIỂM TRA UPDATE KHÔNG HỢP LỆ 
UPDATE Reception_Patient_View
SET Age = - 30
WHERE Patient_ID = 3;

SELECT * FROM Patients;
-- UPDATE KHÔNG HỢP LỆ THÌ KHÔNG CẬP NHẬT VÀO DATA