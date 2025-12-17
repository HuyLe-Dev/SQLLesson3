-- Tạo Database (nếu chưa có)
CREATE DATABASE IF NOT EXISTS HeThongTMDT;
USE HeThongTMDT;

-- Xóa bảng cũ nếu tồn tại
DROP TABLE IF EXISTS SanPham;
DROP TABLE IF EXISTS DanhMuc;

-- Tạo bảng DanhMuc (Bảng cha - Phải tạo trước)
CREATE TABLE DanhMuc (
    MaDM INT PRIMARY KEY,              -- Khóa chính
    TenDM VARCHAR(100) NOT NULL        -- Tên danh mục không được để trống
);

-- Tạo bảng SanPham (Bảng con - Tạo sau)
CREATE TABLE SanPham (
    MaSP INT PRIMARY KEY,
    TenSP VARCHAR(100) NOT NULL,
    Gia DECIMAL(10, 2) NOT NULL,       -- Giá tiền, không được để trống
    MaDM INT,                          -- Cột này dùng để chứa khóa ngoại
    
    -- Thiết lập khóa ngoại: Cột MaDM của bảng này tham chiếu tới MaDM của bảng DanhMuc
    CONSTRAINT FK_SanPham_DanhMuc FOREIGN KEY (MaDM) REFERENCES DanhMuc(MaDM)
);

-- Chèn 3 Danh mục
INSERT INTO DanhMuc (MaDM, TenDM) VALUES 
(1, 'Dien Tu'),
(2, 'Thoi Trang'),
(3, 'Gia Dung');

-- Chèn 3 Sản phẩm
INSERT INTO SanPham (MaSP, TenSP, Gia, MaDM) VALUES 
(101, 'Dien thoai iPhone 15', 25000000, 1),   -- Thuộc danh mục Điện tử (MaDM = 1)
(102, 'Laptop Dell XPS', 30000000, 1),        -- Thuộc danh mục Điện tử (MaDM = 1)
(103, 'Ao Thun Nam', 150000, 2);              -- Thuộc danh mục Thời trang (MaDM = 2)

-- Truy vấn danh sách sản phẩm thuộc danh mục cụ thể (MaDM = 1)
SELECT * 
FROM SanPham 
WHERE MaDM = 1;