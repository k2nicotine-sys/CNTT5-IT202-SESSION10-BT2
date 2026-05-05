CREATE TABLE Patients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);
DELIMITER //

CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 500000 DO
        INSERT INTO Patients(Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('090', i),
            FLOOR(RAND()*100),
            'Ho Chi Minh City'
        );
        SET i = i + 1;
    END WHILE;
END //

DELIMITER ;

CALL SeedPatients();

-- Trước: 
SELECT * 
FROM Patients
WHERE Phone = '0901000';
EXPLAIN SELECT * 
FROM Patients
WHERE Phone = '0901000';
-- -> MySQL sẽ dùng: Full Table Scan duyệt toàn bộ 500000 dòng (chậm)
-- tạo index
-- trước 
CREATE INDEX idx_phone ON Patients(Phone);
-- Sau
SELECT * 
FROM Patients
WHERE Phone = '0901000';
EXPLAIN SELECT * 
FROM Patients
WHERE Phone = '0901000';
-- -> MySQL dùng: Index Search không quét toàn bộ bảng (nhanh)
-- Đo lường tốc độ ghi
-- không có index
INSERT INTO Patients (Full_Name, Phone, Age, Address)
VALUES 
('Test 1','0991',20,'HCM'),
('Test 2','0992',21,'HCM'),
('Test 1000','1999',30,'HCM');
-- -> Thời gian: Nhanh hơn
-- có index
CREATE INDEX idx_phone ON Patients(Phone);
INSERT INTO Patients (Full_Name, Phone, Age, Address)
VALUES 
('Test 1','0991',20,'HCM'),
('Test 1000','1999',30,'HCM');
-- ->Thời gian: Chậm hơn