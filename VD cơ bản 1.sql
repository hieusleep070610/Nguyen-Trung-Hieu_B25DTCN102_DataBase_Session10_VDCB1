
CREATE database patient_db;
USE  patient_db;
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255)
);

INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cường', 25, 103, 'Negative', 'None');
-- 1,2 View bảo mật + ràng buộc
CREATE VIEW Patient_View AS
SELECT Patient_ID,Full_Name,Age,Room_Number
FROM Patients
WHERE Age >= 0
WITH CHECK OPTION;
-- 3
SELECT * FROM Patient_View;

UPDATE Patient_View
SET Age = 35
WHERE Patient_ID = 1; -- thành công

UPDATE Patient_View
SET Age = -5
WHERE Patient_ID = 1; -- -5 < 0 lỗi