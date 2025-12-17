-- 1. Tạo Database
CREATE DATABASE IF NOT EXISTS QuanLyThuVien;
USE QuanLyThuVien;

-- 2. Xóa các bảng cũ nếu tồn tại (theo thứ tự: bảng con xóa trước)
DROP TABLE IF EXISTS Sach_TacGia;
DROP TABLE IF EXISTS Sach;
DROP TABLE IF EXISTS TacGia;

-- 3. Tạo bảng TacGia (Tác Giả) - Tạo trước vì không phụ thuộc ai
CREATE TABLE TacGia (
    MaTacGia INT PRIMARY KEY,
    TenTacGia VARCHAR(100) NOT NULL
);

-- 4. Tạo bảng Sach (Sách) - Tạo trước vì chưa phụ thuộc vào bảng trung gian
CREATE TABLE Sach (
    MaSach INT PRIMARY KEY,
    TenSach VARCHAR(100) NOT NULL,
    NamXuatBan INT
);

-- 5. Tạo bảng trung gian Sach_TacGia
-- Bảng này chứa 2 khóa ngoại trỏ về 2 bảng trên
CREATE TABLE Sach_TacGia (
    MaSach INT,
    MaTacGia INT,
    -- Tạo khóa chính phức hợp (Composite Primary Key) từ 2 cột
    PRIMARY KEY (MaSach, MaTacGia),
    
    -- Tạo khóa ngoại
    CONSTRAINT FK_Sach FOREIGN KEY (MaSach) REFERENCES Sach(MaSach),
    CONSTRAINT FK_TacGia FOREIGN KEY (MaTacGia) REFERENCES TacGia(MaTacGia)
);

-- 6. Chèn dữ liệu mẫu

-- Chèn 2 Tác giả
INSERT INTO TacGia (MaTacGia, TenTacGia) VALUES 
(1, 'To Hoai'),
(2, 'Nam Cao');

-- Chèn 2 Sách
INSERT INTO Sach (MaSach, TenSach, NamXuatBan) VALUES 
(101, 'De Men Phieu Luu Ky', 1941),
(102, 'Chi Pheo', 1941);

-- Chèn 2 bản ghi vào bảng trung gian (Liên kết sách với tác giả)
INSERT INTO Sach_TacGia (MaSach, MaTacGia) VALUES 
(101, 1), -- Sách 'De Men...' (101) của tác giả 'To Hoai' (1)
(102, 2); -- Sách 'Chi Pheo' (102) của tác giả 'Nam Cao' (2)

---GIAI THICH CHI TIET MOI QUAN HE NHIEU - NHIEU

-- 1. Thêm Tác giả mới
-- Ông Nguyễn Nhật Ánh (viết nhiều sách)
INSERT INTO TacGia (MaTacGia, TenTacGia) VALUES (3, 'Nguyen Nhat Anh');
-- Hai tác giả sẽ cùng viết chung một cuốn sách
INSERT INTO TacGia (MaTacGia, TenTacGia) VALUES (4, 'Nguyen Van Hieu');
INSERT INTO TacGia (MaTacGia, TenTacGia) VALUES (5, 'Le Thi Lan');

-- 2. Thêm Sách mới
-- Sách của Nguyễn Nhật Ánh
INSERT INTO Sach (MaSach, TenSach, NamXuatBan) VALUES (103, 'Mat Biec', 1990);
INSERT INTO Sach (MaSach, TenSach, NamXuatBan) VALUES (104, 'Kinh Van Hoa', 2002);
-- Sách Giáo trình (Sách này có 2 tác giả viết chung)
INSERT INTO Sach (MaSach, TenSach, NamXuatBan) VALUES (105, 'Giao Trinh SQL Co Ban', 2024);

-- 3. Thêm dữ liệu vào bảng trung gian Sach_TacGia (QUAN TRỌNG NHẤT)
-- Liên kết: Nguyễn Nhật Ánh (3) viết Mắt Biếc (103)
INSERT INTO Sach_TacGia (MaSach, MaTacGia) VALUES (103, 3);

-- Liên kết: Nguyễn Nhật Ánh (3) cũng viết Kính Vạn Hoa (104) -> 1 Tác giả - Nhiều sách
INSERT INTO Sach_TacGia (MaSach, MaTacGia) VALUES (104, 3);

-- Liên kết: Sách "Giáo Trinh SQL" (105) được viết bởi ông Hiếu (4)
INSERT INTO Sach_TacGia (MaSach, MaTacGia) VALUES (105, 4);

-- Liên kết: Sách "Giáo Trinh SQL" (105) CŨNG được viết bởi bà Lan (5) -> 1 Sách - Nhiều tác giả
INSERT INTO Sach_TacGia (MaSach, MaTacGia) VALUES (105, 5);

-- Kiểm tra kết quả
SELECT * FROM TacGia;
SELECT * FROM Sach;
SELECT * FROM Sach_TacGia;


/*
Ví dụ 1: Tìm tất cả các sách của tác giả "Nguyen Nhat Anh"
(Trường hợp: 1 Tác giả viết nhiều sách)
*/

SELECT 
    TacGia.TenTacGia, 
    Sach.TenSach, 
    Sach.NamXuatBan
FROM TacGia
JOIN Sach_TacGia ON TacGia.MaTacGia = Sach_TacGia.MaTacGia
JOIN Sach ON Sach_TacGia.MaSach = Sach.MaSach
WHERE TacGia.TenTacGia = 'Nguyen Nhat Anh';

/*
Ví dụ 2: Xem ai là tác giả của cuốn "Giao Trinh SQL Co Ban"
(Trường hợp: 1 Sách có nhiều tác giả)
*/

SELECT 
    Sach.TenSach, 
    TacGia.TenTacGia
FROM Sach
JOIN Sach_TacGia ON Sach.MaSach = Sach_TacGia.MaSach
JOIN TacGia ON Sach_TacGia.MaTacGia = TacGia.MaTacGia
WHERE Sach.TenSach = 'Giao Trinh SQL Co Ban';