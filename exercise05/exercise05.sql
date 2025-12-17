CREATE DATABASE IF NOT EXISTS HeThongTMDT_Full;
USE HeThongTMDT_Full;

-- Xóa bảng cũ (theo thứ tự ngược lại để tránh lỗi khóa ngoại)
DROP TABLE IF EXISTS ChiTietDonHang;
DROP TABLE IF EXISTS DonHang;
DROP TABLE IF EXISTS SanPham;
DROP TABLE IF EXISTS DanhMuc;
DROP TABLE IF EXISTS KhachHang;

-- ====================================================
-- PHẦN 1: TẠO CÁC BẢNG (CREATE TABLES)
-- ====================================================

-- 1. Bảng DanhMuc
CREATE TABLE DanhMuc (
    MaDM INT PRIMARY KEY,
    TenDM VARCHAR(100) NOT NULL
);

-- 2. Bảng KhachHang
CREATE TABLE KhachHang (
    MaKH INT PRIMARY KEY,
    TenKH VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL
);

-- 3. Bảng SanPham
CREATE TABLE SanPham (
    MaSP INT PRIMARY KEY,
    TenSP VARCHAR(100) NOT NULL,
    Gia DECIMAL(10, 2) NOT NULL,
    MaDM INT,
    CONSTRAINT FK_SanPham_DanhMuc FOREIGN KEY (MaDM) REFERENCES DanhMuc(MaDM)
);

-- 4. Bảng DonHang
CREATE TABLE DonHang (
    MaDH INT PRIMARY KEY,
    MaKH INT NOT NULL,     -- Khách hàng nào đặt?
    NgayDat DATE NOT NULL, -- Ngày đặt hàng
    CONSTRAINT FK_DonHang_KhachHang FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH)
);

-- 5. Bảng ChiTietDonHang (Bảng trung gian)
CREATE TABLE ChiTietDonHang (
    MaDH INT,
    MaSP INT,
    SoLuong INT NOT NULL,
    
    -- Khóa chính là sự kết hợp của MaDH và MaSP 
    -- (Một đơn hàng không thể có 2 dòng trùng nhau cho cùng 1 sản phẩm)
    PRIMARY KEY (MaDH, MaSP),
    
    -- Các khóa ngoại
    CONSTRAINT FK_CTDH_DonHang FOREIGN KEY (MaDH) REFERENCES DonHang(MaDH),
    CONSTRAINT FK_CTDH_SanPham FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP)
);

-- ====================================================
-- CHÈN DỮ LIỆU MẪU
-- ====================================================

-- Chèn DanhMuc 
INSERT INTO DanhMuc (MaDM, TenDM) VALUES (1, 'Dien Tu'), (2, 'Thoi Trang');

-- Chèn 2 SanPham
INSERT INTO SanPham (MaSP, TenSP, Gia, MaDM) VALUES 
(101, 'iPhone 15', 25000000, 1),
(102, 'Ao Hoodie', 300000, 2);

-- Chèn 2 KhachHang
INSERT INTO KhachHang (MaKH, TenKH, Email) VALUES 
(1, 'Nguyen Van A', 'anv@gmail.com'),
(2, 'Tran Thi B', 'btt@gmail.com');

-- Chèn 2 DonHang
-- Khách số 1 đặt đơn 501, Khách số 2 đặt đơn 502
INSERT INTO DonHang (MaDH, MaKH, NgayDat) VALUES 
(501, 1, '2023-10-20'),
(502, 2, '2023-10-21');

-- Chèn 2 ChiTietDonHang
-- Đơn 501 mua 1 cái iPhone (SP 101)
INSERT INTO ChiTietDonHang (MaDH, MaSP, SoLuong) VALUES (501, 101, 1);

-- Đơn 502 mua 2 cái Áo Hoodie (SP 102)
INSERT INTO ChiTietDonHang (MaDH, MaSP, SoLuong) VALUES (502, 102, 2);

-- Kiểm tra kết quả toàn bộ
SELECT * FROM KhachHang;
SELECT * FROM DonHang;
SELECT * FROM ChiTietDonHang;