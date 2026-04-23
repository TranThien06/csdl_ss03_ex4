
-- truy vấn cho ứng dụng bán hàng 
-- SELECT * FROM ORDERS WHERE IsDelete = 0;

-- truy vấn cho kế toán 
-- SELECT * FROM ORDERS WHERE Status = 'Canceled';

CREATE DATABASE ex4_ss03;
USE ex4_ss03;

CREATE TABLE ORDERS (
	OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20),
    IsDelete TINYINT DEFAULT 0 -- 0 LÀ CHƯA XÓA, 1 LÀ ĐÃ XÓA
);
-- VÍ DỤ: XÓA ĐƠN HÀNG SỐ 10
UPDATE ORDERS
SET IsDelete = 1, Status = 'Canceled'
WHERE OrderId = 10;
-- dành cho ứng dụng
SELECT * FROM ORDERS 
WHERE IsDelete = 0;
-- dành cho bộ phận kế toán
SELECT * FROM ORDERS
WHERE Status = 'Canceled'