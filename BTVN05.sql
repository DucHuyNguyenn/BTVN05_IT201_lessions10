-- tạo database
CREATE DATABASE hospital_branch_db;
USE hospital_branch_db;



-- =====================================================
-- chi nhánh miền bắc
-- =====================================================

CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);



-- =====================================================
-- chi nhánh miền nam
-- =====================================================

CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);



-- =====================================================
-- dữ liệu mẫu miền bắc
-- =====================================================

INSERT INTO Records_North
VALUES
(1, 'Nguyen Van A', 'Flu', '2026-04-28'),
(2, 'Tran Thi Mai', 'Dengue', '2026-04-29'),
(3, 'Le Hoang Phuc', 'Stomach Pain', '2026-04-30');



-- =====================================================
-- dữ liệu mẫu miền nam
-- có trường hợp trùng ID
-- =====================================================

INSERT INTO Records_South
VALUES
(1, 'Le Thi B', 'Cold', '2026-04-28'),
(4, 'Pham Ngoc Han', 'Covid-19', '2026-05-01'),
(5, 'Vo Minh Khang', 'Headache', '2026-05-02');



-- =====================================================
-- tạo view toàn quốc
-- =====================================================

CREATE VIEW National_Record_View AS

SELECT
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
    'North' AS Branch_Name
FROM Records_North

UNION ALL

SELECT
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
    'South' AS Branch_Name
FROM Records_South;



-- =====================================================
-- xem dữ liệu từ view
-- =====================================================

SELECT * FROM National_Record_View;

-- UNION ALL giúp gộp dữ liệu từ nhiều bảng có cùng cấu trúc mà không cần tạo thêm bảng mới để lưu dữ liệu.
-- Cột ảo Branch_Name giúp xác định bệnh án thuộc chi nhánh Bắc hay Nam.
-- Trong ví dụ trên, Record_ID = 1 xuất hiện ở cả hai chi nhánh.
-- Do sử dụng UNION ALL nên cả hai bản ghi đều được giữ lại đầy đủ, không bị mất dữ liệu.
-- Nếu dùng UNION, MySQL sẽ tự loại bỏ những dòng trùng hoàn toàn nên có thể gây mất dữ liệu trong một số trường hợp.