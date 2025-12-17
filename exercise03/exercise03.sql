CREATE DATABASE IF NOT EXISTS QuanLyCuaHang;
USE QuanLyCuaHang;

--Tạo bảng SanPham với các cột theo yêu cầu
DROP TABLE IF EXISTS SanPham;

CREATE TABLE SanPham (
    MaSP INT PRIMARY KEY,              -- Mã sản phẩm là số nguyên, khóa chính
    TenSP VARCHAR(100) NOT NULL,       -- Tên không được để trống
    Gia DECIMAL(10,2),                 -- Giá tiền (tổng 10 số, 2 số thập phân)
    SoLuongTon INT DEFAULT 0           -- Nếu không nhập số lượng, tự động điền 0
);

--Thêm một cột mới MoTa (TEXT) vào bảng SanPham
ALTER TABLE SanPham 
ADD MoTa TEXT;

--Chèn 3 bản ghi mẫu vào bảng SanPham
--  1 sản phẩm giá thấp và 2 sản phẩm giá cao để test
INSERT INTO SanPham (MaSP, TenSP, Gia, SoLuongTon, MoTa) VALUES 
(1, 'But Bi Thien Long', 5000.00, 100, 'But muc xanh, viet em'),
(2, 'Ao Thun Cotton', 150000.00, 50, 'Ao thoang mat, size L'),
(3, 'Balo Laptop', 450000.00, 10, 'Balo chong nuoc, dung duoc laptop 15 inch');

--Viết câu lệnh SQL để truy vấn các sản phẩm có giá lớn hơn 50.000
SELECT * 
FROM SanPham 
WHERE Gia > 50000;