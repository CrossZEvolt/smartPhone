USE Master
GO
IF EXISTS(SELECT name FROM sys.databases WHERE name = 'shop')
    DROP DATABASE shop
GO

CREATE DATABASE shop
GO

USE shop;
GO
-- ============================
--  BẢNG CHUCVU
-- ============================
CREATE TABLE CHUCVU (
    MaCV    INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Ten     NVARCHAR(100)     NOT NULL,
    HeSo    FLOAT             NULL
);
GO

-- ============================
--  BẢNG CUAHANG
-- ============================
CREATE TABLE CUAHANG (
    MaCH      INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Ten       NVARCHAR(100)     NOT NULL,
    DienThoai VARCHAR(20)       NULL,
    DiaChi    NVARCHAR(100)     NULL
);
GO

-- ============================
--  BẢNG DANHMUC
-- ============================
CREATE TABLE DANHMUC (
    MaDM INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Ten  NVARCHAR(100)     NOT NULL
);
GO

-- ============================
--  BẢNG KHACHHANG
-- ============================
CREATE TABLE KHACHHANG (
    MaKH     INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Ten      NVARCHAR(100)     NOT NULL,
    DienThoai VARCHAR(20)      NULL,
    Email    VARCHAR(50)       NULL,
    MatKhau  VARCHAR(50)       NULL
);
GO

-- ============================
--  BẢNG NHANVIEN
-- ============================
CREATE TABLE NHANVIEN (
    MaNV     INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Ten      NVARCHAR(100)     NOT NULL,
    MaCV     INT               NOT NULL,
    DienThoai VARCHAR(20)      NULL,
    Email    VARCHAR(50)       NULL,
    MatKhau  VARCHAR(50)       NULL,
    CONSTRAINT FK_NHANVIEN_CHUCVU
        FOREIGN KEY (MaCV) REFERENCES CHUCVU(MaCV)
);
GO

-- ============================
--  BẢNG HOADON
-- ============================
CREATE TABLE HOADON (
    MaHD      INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Ngay      DATETIME          NULL,
    TongTien  INT               NULL,
    MaKH      INT               NOT NULL,
    TrangThai INT               NULL,
    MaNvDuyet INT               NULL,
    NgayDuyet DATETIME          NULL,
    CONSTRAINT FK_HOADON_KHACHHANG
        FOREIGN KEY (MaKH) REFERENCES KHACHHANG(MaKH),
    CONSTRAINT FK_HOADON_NHANVIEN_DUYET
        FOREIGN KEY (MaNvDuyet) REFERENCES NHANVIEN(MaNV)
);
GO

-- ============================
--  BẢNG DIACHI
-- ============================
CREATE TABLE DIACHI (
    MaDC      INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    MaKH      INT               NOT NULL,
    DiaChi    NVARCHAR(100)     NOT NULL,
    PhuongXa  VARCHAR(20)       NULL,
    QuanHuyen VARCHAR(50)       NULL,
    TinhThanh VARCHAR(50)       NULL,
    MacDinh   INT               NULL,
    CONSTRAINT FK_DIACHI_KHACHHANG
        FOREIGN KEY (MaKH) REFERENCES KHACHHANG(MaKH)
);
GO

-- ============================
--  BẢNG MATHANG
-- ============================
CREATE TABLE MATHANG (
    MaMH     INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Ten      NVARCHAR(100)     NOT NULL,
    GiaGoc   INT               NULL,
    GiaBan   INT               NULL,
    SoLuong  SMALLINT          NULL,
    MoTa     NVARCHAR(1000)    NULL,
    HinhAnh  VARCHAR(255)      NULL,
    MaDM     INT               NOT NULL,
    LuotXem  INT               NULL,
    LuotMua  INT               NULL,
    CONSTRAINT FK_MATHANG_DANHMUC
        FOREIGN KEY (MaDM) REFERENCES DANHMUC(MaDM)
);
GO

-- ============================
--  BẢNG CTHOADON
-- ============================
CREATE TABLE CTHOADON (
    MaCTHD   INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    MaHD     INT               NOT NULL,
    MaMH     INT               NOT NULL,
    DonGia   INT               NULL,
    SoLuong  INT               NOT NULL,
    ThanhTien INT              NULL,
    CONSTRAINT FK_CTHOADON_HOADON
        FOREIGN KEY (MaHD) REFERENCES HOADON(MaHD),
    CONSTRAINT FK_CTHOADON_MATHANG
        FOREIGN KEY (MaMH) REFERENCES MATHANG(MaMH)
);
GO

-- ============================
--  BẢNG THONGSO
-- ============================
CREATE TABLE THONGSO (
    MaMH        INT            NOT NULL PRIMARY KEY,
    ManHinh     NVARCHAR(255)  NULL,
    HeDieuHanh  NVARCHAR(255)  NULL,
    CameraSau   NVARCHAR(500)  NULL,
    CameraTruoc NVARCHAR(255)  NULL,
    CPU         NVARCHAR(255)  NULL,
    RAM         NVARCHAR(50)   NULL,
    BoNho       NVARCHAR(50)   NULL,
    TheSim      NVARCHAR(255)  NULL,
    Pin         NVARCHAR(255)  NULL,
    ThietKe     NVARCHAR(255)  NULL,
    CONSTRAINT FK_THONGSO_MATHANG
        FOREIGN KEY (MaMH) REFERENCES MATHANG(MaMH)
);
GO

-- ============================
--  DỮ LIỆU MẪU CHO SHOP ĐIỆN THOẠI
-- ============================

-- 1. CỬA HÀNG
INSERT INTO CUAHANG(Ten, DienThoai, DiaChi) 
VALUES
(N'SmartStore - Hệ Thống Kinh Doanh SmartPhone', '0877979281',
 N'Số 18, đường Ung Văn Khiêm, phường Long Xuyên, tỉnh An Giang');
go

-- 2. DANH MỤC: HÃNG / LOẠI
-- MaDM:
--  1 = Điện thoại iPhone
--  2 = Điện thoại Samsung
--  3 = Điện thoại Xiaomi
--  4 = Phụ kiện điện thoại
--  5 = Máy tính bảng
--  6 = Tai nghe

INSERT INTO DANHMUC(Ten) VALUES(N'Điện thoại iPhone');   -- MaDM = 1
INSERT INTO DANHMUC(Ten) VALUES(N'Điện thoại Samsung');  -- MaDM = 2
INSERT INTO DANHMUC(Ten) VALUES(N'Điện thoại Xiaomi');   -- MaDM = 3
INSERT INTO DANHMUC(Ten) VALUES(N'Phụ kiện điện thoại'); -- MaDM = 4
INSERT INTO DANHMUC(Ten) VALUES(N'Máy tính bảng');       -- MaDM = 5
INSERT INTO DANHMUC(Ten) VALUES(N'Tai nghe');            -- MaDM = 6
GO

-- 3. CHỨC VỤ MẪU (CHO ADMIN / NHÂN VIÊN)
INSERT INTO CHUCVU(Ten) VALUES(N'Quản lý');              -- MaCV = 1
INSERT INTO CHUCVU(Ten) VALUES(N'Nhân viên bán hàng');   -- MaCV = 2
INSERT INTO CHUCVU(Ten) VALUES(N'Nhân viên kho');        -- MaCV = 3
GO

-- 4. NHÂN VIÊN (phụ thuộc CHUCVU)
INSERT INTO NHANVIEN(Ten, MaCV, DienThoai, Email, MatKhau)
VALUES (N'Quản trị hệ thống', 1, '0909000000', 'admin@gmail.com', '123');
GO

-- 5. KHÁCH HÀNG
INSERT INTO KHACHHANG (Ten, DienThoai, Email, MatKhau)
VALUES
(N'Nguyễn Văn A', '0901234567', 'vana@example.com', '123456'),
(N'Trần Thị B', '0912345678', 'thib@example.com', '123456');
GO


-- ======================================================
--  6. MẶT HÀNG: ĐIỆN THOẠI + PHỤ KIỆN (ĐỢT 1)
--  Giữ nguyên thứ tự để MaMH khớp THONGSO (1–15)
-- ======================================================

-- iPHONE (MaDM = 1)  => MaMH 1–4
INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'iPhone 15 Pro Max 256GB Chính hãng VN/A',
 N'Chip A17 Pro, màn hình 6.7" OLED 120Hz, 3 camera 48MP, sạc nhanh, 2 SIM (nano + eSIM).',
 34990000, 31990000, 20, 'ip15pm-256.jpg', 1, 0, 5);

INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'iPhone 15 128GB Chính hãng VN/A',
 N'Chip A16 Bionic, màn hình 6.1" OLED, camera 48MP, pin tốt, nhiều màu trẻ trung.',
 22990000, 19990000, 30, 'ip15-128.jpg', 1, 0, 10);

INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'iPhone 14 128GB Chính hãng VN/A',
 N'Chip A15 Bionic, màn 6.1" Super Retina XDR, hỗ trợ 5G, quay phim 4K ổn định.',
 19990000, 16990000, 25, 'ip14-128.jpg', 1, 0, 15);

INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'iPhone 13 128GB Chính hãng VN/A',
 N'Chip A15 Bionic, màn 6.1", camera kép 12MP, pin trâu, hiệu năng vẫn rất mạnh.',
 16990000, 13990000, 40, 'ip13-128.jpg', 1, 0, 25);

-- SAMSUNG (MaDM = 2) => MaMH 5–8
INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'Samsung Galaxy S24 Ultra 12GB/256GB',
 N'Snapdragon 8 Gen 3, màn 6.8" QHD+ 120Hz, bút S Pen, camera 200MP, pin 5000mAh.',
 32990000, 29990000, 15, 'ss-s24u-256.jpg', 2, 0, 8);

INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'Samsung Galaxy S24 8GB/256GB',
 N'Màn 6.2" Dynamic AMOLED 2X 120Hz, Snapdragon 8 Gen 3, chống nước IP68.',
 23990000, 20990000, 20, 'ss-s24-256.jpg', 2, 0, 12);

INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'Samsung Galaxy A55 5G 8GB/256GB',
 N'Màn 6.6" Super AMOLED 120Hz, camera 50MP, pin 5000mAh, sạc nhanh 25W.',
 10990000, 8990000, 35, 'ss-a55-5g.jpg', 2, 0, 30);

INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'Samsung Galaxy A15 5G 8GB/128GB',
 N'Màn 6.5" 90Hz, chip Dimensity, pin 5000mAh, phù hợp học tập và giải trí cơ bản.',
 6490000, 5490000, 50, 'ss-a15-5g.jpg', 2, 0, 40);

-- XIAOMI (MaDM = 3) => MaMH 9–11
INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'Xiaomi Redmi Note 13 Pro 5G 8GB/256GB',
 N'Màn 6.67" AMOLED 120Hz, Snapdragon, camera 200MP, pin 5100mAh, sạc nhanh 67W.',
 9990000, 8490000, 40, 'mi-note13pro.jpg', 3, 0, 35);

INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'Xiaomi Redmi Note 13 8GB/256GB',
 N'Màn 6.67" AMOLED, camera 108MP, pin 5000mAh, hiệu năng ổn trong tầm giá.',
 7990000, 6790000, 45, 'mi-note13.jpg', 3, 0, 28);

INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'Xiaomi Redmi 13C 6GB/128GB',
 N'Màn 6.74" 90Hz, pin 5000mAh, cấu hình đủ dùng cho nhu cầu cơ bản, máy cho học sinh.',
 3990000, 3290000, 60, 'mi-13c.jpg', 3, 0, 22);

-- PHỤ KIỆN ĐIỆN THOẠI (MaDM = 4) => MaMH 12–15
INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'Ốp lưng iPhone 15 Pro Max trong suốt',
 N'Chất liệu TPU trong suốt, chống ố vàng, bảo vệ camera, ôm sát máy, cầm chắc tay.',
 250000, 150000, 100, 'pk-op-ip15pm.jpg', 4, 0, 60);

INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'Cường lực iPhone 15/15 Pro 9H',
 N'Kính cường lực full viền, độ cứng 9H, hạn chế trầy xước, hạn chế vỡ màn hình khi rơi.',
 200000, 120000, 150, 'pk-cuongluc-ip15.jpg', 4, 0, 80);

INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'Sạc nhanh 25W Type-C chính hãng Samsung',
 N'Hỗ trợ sạc nhanh cho các dòng Galaxy và nhiều thiết bị hỗ trợ Power Delivery.',
 550000, 390000, 80, 'pk-sac-ss25w.jpg', 4, 0, 45);

INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua) 
VALUES
(N'Pin sạc dự phòng 20.000mAh 22.5W',
 N'Hỗ trợ sạc nhanh nhiều cổng, dung lượng 20.000mAh, phù hợp đi chơi và du lịch.',
 790000, 590000, 70, 'pk-pin-20000.jpg', 4, 0, 35);
GO


-- ======================================================
--  7. 20 ĐIỆN THOẠI MỚI 2025
--  MaDM: 1 iPhone | 2 Samsung | 3 Xiaomi
--  Giữ nguyên thứ tự để MaMH tiếp tục 16–35
-- ======================================================
INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua)
VALUES
-- iPhone (7 cái)  => MaMH 16–22
(N'iPhone 16 128GB Chính hãng VN/A',
 N'Màn 6.1" OLED, chip A18, camera 48MP, pin tối ưu, iOS 18.', 22990000, 21490000, 30, 'ip16-128.jpg', 1, 0, 0),
(N'iPhone 16 256GB Chính hãng VN/A',
 N'Chip A18, camera 48MP, sạc USB-C, hiệu năng mạnh cho 2025.', 25990000, 24490000, 25, 'ip16-256.jpg', 1, 0, 0),
(N'iPhone 16 Plus 256GB Chính hãng VN/A',
 N'Màn 6.7" OLED, pin trâu, camera 48MP, phù hợp giải trí.', 28990000, 27490000, 20, 'ip16plus-256.jpg', 1, 0, 0),
(N'iPhone 16 Pro 256GB Chính hãng VN/A',
 N'Màn 120Hz, chip A18 Pro, khung Titan, camera tele nâng cấp.', 32990000, 31490000, 18, 'ip16pro-256.jpg', 1, 0, 0),
(N'iPhone 16 Pro Max 256GB Chính hãng VN/A',
 N'Màn 6.9" 120Hz, A18 Pro, 5x tele, quay phim ProRes.', 34990000, 33490000, 15, 'ip16pm-256.jpg', 1, 0, 0),
(N'iPhone 16e 128GB Chính hãng VN/A',
 N'Phiên bản giá tốt 2025, chip A18, pin tốt, camera 48MP.', 18990000, 17490000, 35, 'ip16e-128.jpg', 1, 0, 0),
(N'iPhone 15 Pro 128GB Chính hãng VN/A',
 N'Chip A17 Pro, màn 120Hz, camera 48MP, khung Titan.', 27990000, 24990000, 20, 'ip15pro-128.jpg', 1, 0, 0),

-- Samsung (7 cái) => MaMH 23–29
(N'Samsung Galaxy S25 12GB/256GB',
 N'Snapdragon 8 Gen 4, màn 6.2" Dynamic AMOLED 120Hz, AI 2025.', 23990000, 22490000, 25, 'ss-s25-256.jpg', 2, 0, 0),
(N'Samsung Galaxy S25+ 12GB/256GB',
 N'Màn 6.7" AMOLED 120Hz, pin 4900mAh, sạc nhanh 45W.', 27990000, 26490000, 20, 'ss-s25p-256.jpg', 2, 0, 0),
(N'Samsung Galaxy S25 Ultra 12GB/512GB',
 N'Màn 6.8" QHD+ 120Hz, camera 200MP, S Pen, AI mạnh.', 36990000, 34990000, 12, 'ss-s25u-512.jpg', 2, 0, 0),
(N'Samsung Galaxy Z Fold7 12GB/512GB',
 N'Màn gập lớn, đa nhiệm, camera flagship, chống nước IPX8.', 45990000, 42990000, 8, 'ss-fold7-512.jpg', 2, 0, 0),
(N'Samsung Galaxy Z Flip7 8GB/256GB',
 N'Màn gập nhỏ gọn, camera kép, pin tối ưu, OneUI mới.', 27990000, 25990000, 12, 'ss-flip7-256.jpg', 2, 0, 0),
(N'Samsung Galaxy A56 5G 8GB/256GB',
 N'Màn 6.6" AMOLED 120Hz, camera 50MP OIS, pin 5000mAh.', 10990000, 9990000, 40, 'ss-a56-256.jpg', 2, 0, 0),
(N'Samsung Galaxy M55s 5G 8GB/256GB',
 N'Pin 6000mAh, Snapdragon, màn 120Hz, giá tốt.', 9990000, 8990000, 35, 'ss-m55s-256.jpg', 2, 0, 0),

-- Xiaomi (6 cái) => MaMH 30–35
(N'Xiaomi 15 12GB/256GB',
 N'Snapdragon 8 Gen 4, màn AMOLED 120Hz, Leica camera 50MP.', 19990000, 18490000, 18, 'mi15-256.jpg', 3, 0, 0),
(N'Xiaomi 15 Pro 12GB/512GB',
 N'Màn LTPO 2K, sạc nhanh 120W, Leica tele nâng cấp.', 24990000, 23490000, 15, 'mi15pro-512.jpg', 3, 0, 0),
(N'Xiaomi 15 Ultra 16GB/512GB',
 N'Camera Leica 1 inch, zoom xa, quay 8K, pin 5300mAh.', 32990000, 30990000, 10, 'mi15ultra-512.jpg', 3, 0, 0),
(N'Redmi Note 14 Pro 5G 8GB/256GB',
 N'Màn AMOLED 120Hz, camera 200MP, pin 5100mAh.', 9990000, 8990000, 50, 'rn14pro-256.jpg', 3, 0, 0),
(N'POCO F7 12GB/256GB',
 N'Hiệu năng gaming, màn 120Hz, tản nhiệt tốt.', 10990000, 9990000, 30, 'pocof7-256.jpg', 3, 0, 0),
(N'Xiaomi Redmi 14C 6GB/128GB',
 N'Màn 6.8" 90Hz, pin 5000mAh, máy phổ thông 2025.', 3590000, 3190000, 80, 'r14c-128.jpg', 3, 0, 0);
GO


-- ======================================================
--  8. 20 MÁY TÍNH BẢNG 2025 (MaDM = 5)
--  Các tablet sẽ có MaMH từ 36 trở đi (không dùng trong THONGSO hiện tại)
-- ======================================================
INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua)
VALUES
(N'iPad Pro 11" 2025 WiFi 256GB',
 N'Chip Apple M4/M5 dòng 2025, màn OLED 120Hz, FaceID.', 28990000, 27490000, 12, 'ipadpro11-2025.jpg', 5, 0, 0),
(N'iPad Pro 13" 2025 WiFi 256GB',
 N'Màn OLED lớn, Apple Pencil Pro, đa nhiệm mạnh.', 34990000, 33490000, 10, 'ipadpro13-2025.jpg', 5, 0, 0),
(N'iPad Air 11" 2025 WiFi 128GB',
 N'Chip M3, màn 60Hz, nhẹ, pin tốt.', 17990000, 16990000, 18, 'ipadair11-2025.jpg', 5, 0, 0),
(N'iPad Air 13" 2025 WiFi 256GB',
 N'Màn lớn, M3, phù hợp học tập/văn phòng.', 22990000, 21490000, 15, 'ipadair13-2025.jpg', 5, 0, 0),
(N'iPad Gen 11 2025 WiFi 128GB',
 N'Giá tốt, màn 10.9", pin bền.', 10990000, 9990000, 30, 'ipad11-2025.jpg', 5, 0, 0),

(N'Samsung Galaxy Tab S10 Ultra 12GB/256GB',
 N'Màn 14.6" AMOLED 120Hz, S Pen, AI Note.', 30990000, 28990000, 10, 'tabs10u-256.jpg', 5, 0, 0),
(N'Samsung Galaxy Tab S10+ 12GB/256GB',
 N'Màn 12.4" AMOLED, pin trâu, hỗ trợ DeX.', 23990000, 22490000, 12, 'tabs10p-256.jpg', 5, 0, 0),
(N'Samsung Galaxy Tab S10 FE+ 8GB/128GB',
 N'Màn 13.1" LCD 90Hz, bút S Pen, chống nước IP68.', 16990000, 15990000, 18, 'tabs10feplus-128.jpg', 5, 0, 0),
(N'Samsung Galaxy Tab S10 FE 8GB/128GB',
 N'Màn 10.9" LCD 90Hz, pin 8000mAh.', 13990000, 12990000, 22, 'tabs10fe-128.jpg', 5, 0, 0),

(N'Xiaomi Pad 7 Pro 8GB/256GB',
 N'Màn 11" 144Hz, Snapdragon, bút cảm ứng.', 12990000, 11990000, 20, 'mipad7pro-256.jpg', 5, 0, 0),
(N'Xiaomi Pad 7 8GB/128GB',
 N'Màn 120Hz, pin 8600mAh, loa stereo.', 8990000, 8290000, 25, 'mipad7-128.jpg', 5, 0, 0),

(N'Lenovo Tab P13 Pro 8GB/256GB 2025',
 N'Màn OLED 12.7", loa JBL, pin bền.', 13990000, 12990000, 15, 'lenovop13pro-256.jpg', 5, 0, 0),
(N'Lenovo Tab M11 6GB/128GB',
 N'Màn 11", pin 7000mAh, học tập.', 5990000, 5490000, 35, 'lenovom11-128.jpg', 5, 0, 0),

(N'Huawei MatePad 12.2" 2025 8GB/256GB',
 N'Màn 120Hz, bút M-Pencil, loa 4 kênh.', 15990000, 14990000, 14, 'matepad122-256.jpg', 5, 0, 0),
(N'Huawei MatePad SE 11" 6GB/128GB',
 N'Giá rẻ, pin 7700mAh, giải trí.', 4990000, 4590000, 40, 'matepadse11-128.jpg', 5, 0, 0),

(N'OPPO Pad 3 8GB/256GB',
 N'Màn 11.6" 144Hz, pin 9500mAh.', 12990000, 11990000, 18, 'oppopad3-256.jpg', 5, 0, 0),
(N'Realme Pad 2 8GB/128GB 2025',
 N'Màn 11.5" 120Hz, loa Dolby.', 6990000, 6490000, 30, 'realmepad2-128.jpg', 5, 0, 0),

(N'Xiaomi Redmi Pad Pro 6GB/128GB',
 N'Màn 12.1" 120Hz, pin 10000mAh.', 7990000, 7390000, 28, 'redmipadpro-128.jpg', 5, 0, 0),
(N'Samsung Galaxy Tab A9+ 8GB/128GB',
 N'Màn 11", pin tốt, giải trí.', 7990000, 7490000, 30, 'taba9plus-128.jpg', 5, 0, 0),
(N'iPad mini 7 2025 WiFi 128GB',
 N'Màn 8.3", chip A17/A18, nhỏ gọn.', 13990000, 12990000, 18, 'ipadmini7-128.jpg', 5, 0, 0),
(N'iPad Gen 10 2025 WiFi 64GB',
 N'Màn 10.9", pin trâu, học tập.', 9990000, 9490000, 25, 'ipad10-64.jpg', 5, 0, 0);
GO


-- ======================================================
--  9. 20 TAI NGHE 2025 (MaDM = 6)
-- ======================================================
INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua)
VALUES
(N'AirPods Pro 3 (2025) Chính hãng',
 N'Chống ồn ANC thế hệ mới, Spatial Audio, USB-C.', 6990000, 6490000, 30, 'airpodspro3.jpg', 6, 0, 0),
(N'AirPods 4 (2025) Chính hãng',
 N'Thiết kế mới, âm thanh cải thiện, pin tốt.', 4990000, 4590000, 35, 'airpods4.jpg', 6, 0, 0),
(N'Samsung Galaxy Buds3 Pro',
 N'ANC mạnh, âm bass tốt, tối ưu Galaxy AI.', 4990000, 4490000, 40, 'buds3pro.jpg', 6, 0, 0),
(N'Samsung Galaxy Buds3',
 N'Tai nghe TWS 2025, pin bền, chống nước IPX7.', 3490000, 3190000, 50, 'buds3.jpg', 6, 0, 0),
(N'Sony WF-1000XM6',
 N'Flagship chống ồn, âm thanh Hi-Res, pin ~8h.', 6990000, 6590000, 15, 'sony-xm6.jpg', 6, 0, 0),
(N'Bose QuietComfort Ultra Earbuds 2',
 N'Chống ồn đỉnh, âm thanh rộng, fit tai tốt.', 7490000, 6990000, 12, 'bose-qc-ultra2.jpg', 6, 0, 0),
(N'JBL Tour Pro 3',
 N'Âm mạnh, ANC, hộp sạc màn hình mini.', 4990000, 4590000, 20, 'jbl-tourpro3.jpg', 6, 0, 0),
(N'Soundcore Liberty 5',
 N'Giá tốt, ANC, pin trâu, bass mạnh.', 2490000, 2190000, 60, 'liberty5.jpg', 6, 0, 0),
(N'Sennheiser Momentum True Wireless 4',
 N'Âm chi tiết, aptX Lossless, chống ồn tốt.', 7990000, 7490000, 10, 'mtw4.jpg', 6, 0, 0),
(N'Beats Studio Buds+ 2025',
 N'Bass dày, ANC, tương thích iOS/Android.', 3990000, 3690000, 25, 'beats-studiobudsplus.jpg', 6, 0, 0),

(N'Xiaomi Buds 5 Pro',
 N'ANC, LDAC, pin tốt, giá mềm.', 2990000, 2690000, 45, 'mibuds5pro.jpg', 6, 0, 0),
(N'Redmi Buds 6 Lite',
 N'TWS bình dân, pin 7h, chống nước.', 690000, 590000, 120, 'redmibuds6lite.jpg', 6, 0, 0),
(N'OPPO Enco Air4 Pro',
 N'ANC, âm to rõ, pin lâu.', 1490000, 1290000, 70, 'encoair4pro.jpg', 6, 0, 0),
(N'Nothing Ear (3) 2025',
 N'Thiết kế trong suốt, âm cân bằng, ANC.', 3490000, 3190000, 30, 'nothing-ear3.jpg', 6, 0, 0),
(N'Jabra Elite 10 Gen 2',
 N'Chống ồn, mic đàm thoại tốt.', 5490000, 5090000, 18, 'jabra-elite10g2.jpg', 6, 0, 0),
(N'Anker Soundcore R50i 2025',
 N'Giá rẻ, pin trâu, bass mạnh.', 590000, 490000, 150, 'r50i-2025.jpg', 6, 0, 0),
(N'Sony WH-1000XM6 (Over-ear)',
 N'Tai nghe chụp tai flagship, ANC cực mạnh.', 10990000, 9990000, 8, 'sony-whxm6.jpg', 6, 0, 0),
(N'Bose QC Ultra Headphones 2025',
 N'Chụp tai chống ồn cao cấp, âm ấm.', 10990000, 10290000, 6, 'bose-qcultra-2025.jpg', 6, 0, 0),
(N'JBL Live Beam 3',
 N'Âm EDM mạnh, chống ồn, pin trâu.', 2990000, 2690000, 35, 'jbl-livebeam3.jpg', 6, 0, 0),
(N'Baseus Bowie MA20 Pro',
 N'Giá mềm, ANC, pin 8h.', 1290000, 1090000, 70, 'baseus-ma20pro.jpg', 6, 0, 0);
GO


-- ======================================================
-- 10. 20 PHỤ KIỆN 2025 (MaDM = 4)
-- ======================================================
INSERT INTO MATHANG(Ten,MoTa,GiaGoc,GiaBan,SoLuong,HinhAnh,MaDM,LuotXem,LuotMua)
VALUES
(N'Ốp lưng iPhone 16 Pro Max MagSafe chính hãng',
 N'Ốp trong suốt chống ố, hỗ trợ MagSafe, bảo vệ camera.', 490000, 390000, 200, 'op-ip16pm-magsafe.jpg', 4, 0, 0),
(N'Ốp lưng Samsung S25 Ultra chống sốc',
 N'Ốp TPU chống va đập, viền bảo vệ camera.', 450000, 350000, 180, 'op-s25u-antishock.jpg', 4, 0, 0),
(N'Kính cường lực iPhone 16 9H full viền',
 N'Độ cứng 9H, chống vỡ, chống bám vân tay.', 250000, 150000, 300, 'cuongluc-ip16.jpg', 4, 0, 0),
(N'Kính cường lực Samsung S25 Ultra UV',
 N'Kính UV full keo, bám sát, chống trầy.', 350000, 250000, 220, 'cuongluc-s25u-uv.jpg', 4, 0, 0),

(N'Sạc nhanh Apple 30W USB-C 2025',
 N'Sạc chuẩn PD, tối ưu iPhone/iPad.', 990000, 890000, 100, 'sac-apple-30w.jpg', 4, 0, 0),
(N'Sạc nhanh Samsung 45W Type-C',
 N'Sạc Super Fast Charge 2.0 chính hãng.', 890000, 790000, 120, 'sac-ss-45w.jpg', 4, 0, 0),
(N'Cáp C-to-C 100W Baseus 2025',
 N'Cáp dù bền, hỗ trợ sạc nhanh 100W.', 290000, 199000, 250, 'cap-cc-100w.jpg', 4, 0, 0),
(N'Cáp Lightning MFi iPhone 2025',
 N'Cáp chuẩn MFi, chống đứt gãy.', 390000, 290000, 180, 'cap-lightning-mfi.jpg', 4, 0, 0),

(N'Pin dự phòng 20.000mAh 45W PD',
 N'Sạc nhanh laptop/điện thoại, 2 cổng.', 990000, 790000, 90, 'pin-20000-45w.jpg', 4, 0, 0),
(N'Pin dự phòng MagSafe 10.000mAh',
 N'Hít MagSafe, sạc không dây 15W.', 1190000, 990000, 70, 'pin-magsafe-10000.jpg', 4, 0, 0),

(N'Đế sạc không dây 3-in-1 MagSafe',
 N'Sạc iPhone + AirPods + Watch cùng lúc.', 1990000, 1690000, 40, 'dock-3in1.jpg', 4, 0, 0),
(N'Đế sạc không dây Samsung 2-in-1',
 N'Sạc điện thoại + tai nghe, chuẩn Qi.', 1290000, 1090000, 60, 'dock-2in1-ss.jpg', 4, 0, 0),

(N'Tai nghe dây Type-C AKG',
 N'Tai nghe có mic, âm cân bằng.', 590000, 490000, 120, 'akg-typec.jpg', 4, 0, 0),
(N'Giá đỡ điện thoại ô tô 2025',
 N'Kẹp chắc, xoay 360°, chống rung.', 350000, 250000, 150, 'giadodt-oto.jpg', 4, 0, 0),

(N'Ốp lưng Xiaomi 15 Ultra da PU',
 N'Ốp da sang, chống trầy, ôm máy.', 450000, 350000, 140, 'op-mi15ultra-da.jpg', 4, 0, 0),
(N'Bộ vệ sinh điện thoại 6 món',
 N'Chổi + giấy lau + bình xịt mini.', 120000, 90000, 300, 'vesinh-6mon.jpg', 4, 0, 0),

(N'Adapter chuyển USB-C to 3.5mm',
 N'Nghe nhạc cho máy không có jack.', 190000, 150000, 200, 'adapter-c-35.jpg', 4, 0, 0),
(N'Loa Bluetooth mini 2025',
 N'Loa nhỏ gọn, pin 6h, chống nước.', 590000, 490000, 120, 'loa-bt-mini.jpg', 4, 0, 0),

(N'Chuột không dây Silent 2025',
 N'Chuột êm, pin lâu, kết nối USB.', 290000, 220000, 150, 'chuot-silent.jpg', 4, 0, 0),
(N'Bàn phím Bluetooth gọn nhẹ',
 N'Kết nối đa thiết bị, pin bền.', 590000, 490000, 80, 'banphim-bt.jpg', 4, 0, 0);
GO


-- ======================================================
-- 11. THÔNG SỐ KỸ THUẬT (THONGSO)
--     CHỈ gán cho các MATHANG là điện thoại (MaMH 1–11, 16–35)
--     Thứ tự MaMH đã khớp với các đoạn insert MATHANG phía trên
-- ======================================================
INSERT INTO THONGSO
    (MaMH, ManHinh, HeDieuHanh, CameraSau, CameraTruoc, CPU, RAM, BoNho, TheSim, Pin, ThietKe)
VALUES
-- ================= iPHONE THẾ HỆ 13–15 =================
(1,  -- iPhone 15 Pro Max 256GB
 N'6.7" OLED, Super Retina XDR, 1–120Hz, Always-On',
 N'iOS 17, hỗ trợ nâng cấp iOS 18',
 N'3 camera sau: 48MP chính + tele + góc siêu rộng, chống rung quang học, quay 4K/ProRes',
 N'12MP TrueDepth, hỗ trợ Face ID, quay 4K',
 N'Apple A17 Pro, 6 nhân CPU, GPU mới',
 N'8GB (tham khảo, đa nhiệm rất tốt)',
 N'256GB bộ nhớ trong',
 N'2 SIM (nano + eSIM), 5G, Wi-Fi 6E',
 N'Pin lớn, dùng thoải mái 1 ngày, sạc nhanh & MagSafe',
 N'Khung titan, mặt lưng kính mờ, chống nước IP68'),

(2,  -- iPhone 15 128GB
 N'6.1" OLED, Super Retina XDR',
 N'iOS 17, nâng cấp dài lâu',
 N'Camera sau 48MP + 12MP góc rộng, quay 4K',
 N'12MP TrueDepth, Face ID',
 N'Apple A16 Bionic',
 N'6GB (tham khảo)',
 N'128GB',
 N'2 SIM (nano + eSIM), 5G',
 N'Pin tốt, hỗ trợ sạc nhanh & MagSafe/USB-C',
 N'Khung nhôm, nhiều màu trẻ trung'),

(3,  -- iPhone 14 128GB
 N'6.1" OLED, Super Retina XDR',
 N'iOS 16, hỗ trợ iOS mới',
 N'Camera kép 12MP, chống rung quang học, quay 4K',
 N'12MP TrueDepth',
 N'Apple A15 Bionic',
 N'6GB (tham khảo)',
 N'128GB',
 N'2 SIM (nano + eSIM), 5G',
 N'Pin đủ dùng 1 ngày, sạc nhanh 20W',
 N'Khung nhôm, chống nước IP68'),

(4,  -- iPhone 13 128GB
 N'6.1" OLED, Super Retina XDR',
 N'iOS 15, nâng cấp dài lâu',
 N'Camera kép 12MP, Deep Fusion, Night Mode',
 N'12MP TrueDepth',
 N'Apple A15 Bionic',
 N'4–6GB (tham khảo)',
 N'128GB',
 N'1 nano SIM + 1 eSIM (tùy thị trường), 5G',
 N'Pin khá trâu, sạc nhanh 20W',
 N'Khung nhôm, kính Ceramic Shield phía trước'),

-- ================= SAMSUNG HIỆN TẠI =================
(5,  -- Galaxy S24 Ultra 12GB/256GB
 N'6.8" Dynamic AMOLED 2X, QHD+, 1–120Hz',
 N'Android 14, One UI mới, nhiều tính năng AI',
 N'4 camera sau: 200MP chính + góc rộng + tele + periscope, quay 8K',
 N'Camera trước độ phân giải cao, quay 4K',
 N'Snapdragon 8 Gen 3 for Galaxy',
 N'12GB RAM',
 N'256GB UFS tốc độ cao',
 N'2 SIM (nano/eSIM), 5G, Wi-Fi 7',
 N'Pin 5000mAh, sạc nhanh, sạc không dây & sạc ngược',
 N'Khung vuông, hỗ trợ bút S Pen, kính Gorilla Glass thế hệ mới'),

(6,  -- Galaxy S24 8GB/256GB
 N'6.2" Dynamic AMOLED 2X, FHD+, 1–120Hz',
 N'Android 14, One UI, cập nhật lâu dài',
 N'3 camera: chính 50MP + góc rộng + tele, zoom quang, quay 8K/4K',
 N'Camera trước hỗ trợ 4K',
 N'Snapdragon 8 Gen 3 / Exynos 2400 (tùy thị trường)',
 N'8GB RAM',
 N'256GB bộ nhớ trong',
 N'2 SIM, 5G, Wi-Fi 6E/7',
 N'Pin ~4000mAh, sạc nhanh 25W',
 N'Khung kim loại, mặt lưng kính phẳng'),

(7,  -- Galaxy A55 5G 8GB/256GB
 N'6.6" Super AMOLED, FHD+, 120Hz',
 N'Android 14, One UI tầm trung',
 N'Camera sau 50MP + góc rộng + macro, chống rung OIS',
 N'Camera selfie độ phân giải cao, làm đẹp AI',
 N'Exynos tầm trung (A55 series)',
 N'8GB RAM',
 N'256GB, hỗ trợ thẻ nhớ microSD',
 N'2 SIM 5G',
 N'Pin 5000mAh, sạc nhanh 25W',
 N'Thiết kế vuông vức, khung kim loại, mặt lưng kính'),

(8,  -- Galaxy A15 5G 8GB/128GB
 N'6.5" Super AMOLED/LCD, FHD+, 90Hz',
 N'Android 14, One UI Core',
 N'Camera 50MP + cảm biến phụ, đủ dùng chụp hằng ngày',
 N'Camera selfie hỗ trợ làm đẹp',
 N'MediaTek Dimensity dòng tầm trung',
 N'8GB RAM',
 N'128GB, hỗ trợ thẻ nhớ',
 N'2 SIM 5G',
 N'Pin 5000mAh, sạc nhanh',
 N'Thiết kế trẻ trung, nhiều màu'),

-- ================= XIAOMI HIỆN TẠI =================
(9,  -- Redmi Note 13 Pro 5G 8GB/256GB
 N'6.67" AMOLED, FHD+, 120Hz',
 N'Android/HyperOS (MIUI), hỗ trợ 5G',
 N'Camera sau 200MP + góc rộng + macro, quay 4K',
 N'Camera selfie độ phân giải cao, AI',
 N'Snapdragon tầm trung-cao',
 N'8GB RAM',
 N'256GB (có thể không hỗ trợ thẻ nhớ tùy bản)',
 N'2 SIM 5G',
 N'Pin 5100mAh, sạc nhanh 67W',
 N'Mặt lưng kính phẳng, viền mỏng'),

(10, -- Redmi Note 13 8GB/256GB
 N'6.67" AMOLED, FHD+, 120Hz',
 N'Android/MIUI hoặc HyperOS',
 N'Camera 108MP + góc rộng + macro',
 N'Camera selfie AI',
 N'Chip tầm trung (Snapdragon/MediaTek tùy mã)',
 N'8GB RAM',
 N'256GB',
 N'2 SIM 4G/5G',
 N'Pin 5000mAh, sạc nhanh',
 N'Thiết kế phẳng, nhiều màu nổi bật'),

(11, -- Redmi 13C 6GB/128GB
 N'6.74" LCD, HD+, 90Hz',
 N'Android, giao diện MIUI/HyperOS rút gọn',
 N'Camera kép 50MP + phụ, đủ dùng cơ bản',
 N'Camera trước cho selfie/học online',
 N'Chip giá rẻ tiết kiệm điện',
 N'6GB RAM',
 N'128GB, hỗ trợ thẻ nhớ',
 N'2 SIM 4G',
 N'Pin 5000mAh, sạc cơ bản',
 N'Thiết kế đơn giản, phù hợp học sinh'),

-- =================================================================
--                    iPHONE 16 SERIES (GIẢ LẬP 2025)
-- =================================================================
(16, -- iPhone 16 128GB
 N'6.1" OLED, Super Retina, viền mỏng',
 N'iOS 18 (dự kiến), bổ sung nhiều tính năng AI',
 N'Camera chính 48MP, hỗ trợ quay 4K/60',
 N'Camera selfie TrueDepth, Face ID',
 N'Chip Apple A18',
 N'8GB (giả lập)',
 N'128GB',
 N'2 SIM (nano + eSIM), 5G',
 N'Pin tối ưu, sạc nhanh & sạc không dây',
 N'Khung nhôm, nhiều màu pastel'),

(17, -- iPhone 16 256GB
 N'6.1" OLED, độ sáng cao',
 N'iOS 18',
 N'Camera 48MP, chống rung tốt',
 N'Camera trước TrueDepth',
 N'Apple A18',
 N'8GB (giả lập)',
 N'256GB',
 N'2 SIM, 5G',
 N'Pin tốt, sạc nhanh, MagSafe',
 N'Thiết kế giống bản 128GB'),

(18, -- iPhone 16 Plus 256GB
 N'6.7" OLED, FHD+, 60Hz',
 N'iOS 18',
 N'Camera 48MP + ống kính phụ',
 N'Camera trước TrueDepth',
 N'Apple A18',
 N'8GB (giả lập)',
 N'256GB',
 N'2 SIM',
 N'Pin lớn, ưu tiên giải trí, xem phim',
 N'Thiết kế màn lớn, cạnh vuông'),

(19, -- iPhone 16 Pro 256GB
 N'~6.3" OLED, ProMotion 1–120Hz',
 N'iOS 18 Pro',
 N'3 camera sau 48MP, tele nâng cấp, quay ProRes',
 N'Camera trước 12MP TrueDepth',
 N'Chip A18 Pro',
 N'8–12GB (giả lập)',
 N'256GB',
 N'2 SIM, 5G',
 N'Pin khá lớn, sạc nhanh, MagSafe',
 N'Khung titan, viền siêu mỏng'),

(20, -- iPhone 16 Pro Max 256GB
 N'~6.9" OLED, ProMotion 1–120Hz',
 N'iOS 18 Pro',
 N'Camera 48MP, tele 5x, quay ProRes/Log',
 N'Camera trước TrueDepth',
 N'A18 Pro',
 N'12GB (giả lập)',
 N'256GB',
 N'2 SIM, 5G',
 N'Pin rất lớn, tối ưu chơi game & quay phim',
 N'Khung titan, màn siêu lớn, cạnh vuông'),

(21, -- iPhone 16e 128GB
 N'6.1" OLED/LCD, tần số quét tiêu chuẩn',
 N'iOS 18, phiên bản giá tốt',
 N'Camera chính 48MP, thuật toán chụp đêm tốt',
 N'Camera selfie đủ dùng, Face ID/Touch ID (tùy thiết kế)',
 N'Chip A18 hoặc A17 tinh chỉnh',
 N'6–8GB (giả lập)',
 N'128GB',
 N'2 SIM',
 N'Pin tốt, hướng tới người dùng phổ thông',
 N'Thiết kế đơn giản, nhiều màu trẻ'),

(22, -- iPhone 15 Pro 128GB
 N'6.1" OLED, Super Retina XDR, 1–120Hz',
 N'iOS 17, hỗ trợ iOS 18',
 N'3 camera sau 48MP, chống rung quang học, quay 4K/ProRes',
 N'12MP TrueDepth',
 N'A17 Pro',
 N'8GB (tham khảo)',
 N'128GB',
 N'2 SIM (nano + eSIM), 5G',
 N'Pin khá trâu, sạc nhanh & MagSafe',
 N'Khung titan, thiết kế cao cấp'),

-- =================================================================
--                  SAMSUNG 2025 (S25, Z FOLD/FLIP, A56, M55s)
-- =================================================================
(23, -- Galaxy S25 12GB/256GB (giả lập)
 N'~6.2" Dynamic AMOLED 2X, 1–120Hz',
 N'Android 15, One UI mới, nhiều AI',
 N'3 camera: chính độ phân giải cao + góc rộng + tele',
 N'Camera selfie hỗ trợ 4K',
 N'Snapdragon 8 Gen 4 for Galaxy (dự kiến)',
 N'12GB RAM',
 N'256GB UFS',
 N'2 SIM 5G',
 N'Pin ~4200–4500mAh, sạc nhanh',
 N'Khung kim loại, chống nước IP68'),

(24, -- Galaxy S25+ 12GB/256GB (giả lập)
 N'~6.7" Dynamic AMOLED 2X, 120Hz',
 N'Android 15, One UI',
 N'3 camera sau, zoom quang xa hơn bản thường',
 N'Camera selfie góc rộng',
 N'Snapdragon 8 Gen 4',
 N'12GB RAM',
 N'256GB',
 N'2 SIM 5G',
 N'Pin ~4800–5000mAh, sạc nhanh 45W',
 N'Thiết kế bản lớn của S25'),

(25, -- Galaxy S25 Ultra 12GB/512GB (giả lập)
 N'6.8" Dynamic AMOLED 2X, QHD+, 1–120Hz',
 N'Android 15, One UI, AI mạnh',
 N'4 camera: 200MP + góc rộng + tele + periscope, zoom xa',
 N'Camera trước độ phân giải cao, hỗ trợ 4K',
 N'Snapdragon 8 Gen 4 for Galaxy',
 N'12GB RAM',
 N'512GB',
 N'2 SIM 5G',
 N'Pin ~5000mAh, sạc nhanh & sạc không dây',
 N'Khung vuông, bút S Pen, cao cấp nhất dòng S'),

(26, -- Galaxy Z Fold7 12GB/512GB (giả lập)
 N'Màn ngoài ~6.3", màn trong ~7.8" Dynamic AMOLED, 120Hz, gập được',
 N'Android 15, One UI for Fold',
 N'Camera triple flagship, hỗ trợ zoom & chụp đêm tốt',
 N'Camera selfie màn ngoài + camera dưới màn hình bên trong',
 N'Snapdragon 8 Gen 4 dòng cao cấp',
 N'12GB RAM',
 N'512GB',
 N'2 SIM 5G',
 N'Pin ~4400–4800mAh, sạc nhanh',
 N'Thiết kế màn gập dạng cuốn sách, hỗ trợ bút (tùy bản'),

(27, -- Galaxy Z Flip7 8GB/256GB (giả lập)
 N'Màn ngoài nhỏ hiển thị thông báo + màn trong ~6.7" 120Hz',
 N'Android 15, One UI cho máy gập vỏ sò',
 N'Camera kép sau, chụp selfie bằng màn phụ',
 N'Camera trước đục lỗ',
 N'Snapdragon 8 Gen 4',
 N'8GB RAM',
 N'256GB',
 N'2 SIM 5G',
 N'Pin ~3700–4000mAh, tối ưu cho máy gập',
 N'Máy gập vỏ sò nhỏ gọn, nhiều màu thời trang'),

(28, -- Galaxy A56 5G 8GB/256GB (giả lập)
 N'6.6" AMOLED, 120Hz',
 N'Android 15, One UI tầm trung',
 N'Camera 50MP OIS + góc rộng + macro',
 N'Camera selfie độ phân giải cao',
 N'Chip tầm trung mới (Exynos/Snapdragon)',
 N'8GB RAM',
 N'256GB, hỗ trợ thẻ nhớ',
 N'2 SIM 5G',
 N'Pin 5000mAh, sạc nhanh',
 N'Thiết kế kế nhiệm A55, khung phẳng'),

(29, -- Galaxy M55s 5G 8GB/256GB (giả lập)
 N'~6.7" AMOLED, 120Hz',
 N'Android 15, One UI Core',
 N'Camera 108MP/50MP (tùy dòng M), chụp tốt ban ngày',
 N'Camera selfie độ phân giải cao',
 N'Snapdragon tầm trung, tiết kiệm pin',
 N'8GB RAM',
 N'256GB, hỗ trợ thẻ nhớ',
 N'2 SIM 5G',
 N'Pin 6000mAh, sạc nhanh',
 N'Thiết kế pin trâu, phù hợp game & xem phim'),

-- =================================================================
--                    XIAOMI 15 / POCO / REDMI 14 SERIES
-- =================================================================
(30, -- Xiaomi 15 12GB/256GB (giả lập)
 N'~6.4–6.7" AMOLED, 1–120Hz',
 N'Android, HyperOS, tối ưu Leica',
 N'Camera Leica 50MP + góc rộng + tele',
 N'Camera selfie độ phân giải cao',
 N'Snapdragon 8 Gen 4',
 N'12GB RAM',
 N'256GB UFS',
 N'2 SIM 5G',
 N'Pin ~4800–5000mAh, sạc nhanh 90W (giả lập)',
 N'Thiết kế cao cấp, viền mỏng, cụm camera Leica'),

(31, -- Xiaomi 15 Pro 12GB/512GB (giả lập)
 N'AMOLED LTPO 2K, 1–120Hz',
 N'Android, HyperOS',
 N'Camera Leica với tele cao cấp, zoom xa',
 N'Camera selfie hỗ trợ quay 4K',
 N'Snapdragon 8 Gen 4',
 N'12GB RAM',
 N'512GB',
 N'2 SIM 5G',
 N'Pin ~5000mAh, sạc siêu nhanh 120W',
 N'Khung kim loại, mặt lưng kính/da, chống nước cơ bản'),

(32, -- Xiaomi 15 Ultra 16GB/512GB (giả lập)
 N'AMOLED 2K, 1–120Hz, độ sáng rất cao',
 N'Android, HyperOS',
 N'Camera Leica cảm biến 1", nhiều tiêu cự, quay 8K',
 N'Camera selfie chất lượng cao',
 N'Snapdragon 8 Gen 4',
 N'16GB RAM',
 N'512GB',
 N'2 SIM 5G',
 N'Pin ~5300mAh, sạc nhanh có dây & không dây',
 N'Thiết kế flagship camera lớn, tối ưu chụp ảnh'),

(33, -- Redmi Note 14 Pro 5G 8GB/256GB (giả lập)
 N'6.67" AMOLED, FHD+, 120Hz',
 N'Android, HyperOS',
 N'Camera 200MP + góc rộng + macro',
 N'Camera selfie AI',
 N'Chip tầm trung mới (Snapdragon/MediaTek)',
 N'8GB RAM',
 N'256GB',
 N'2 SIM 5G',
 N'Pin 5100mAh, sạc nhanh',
 N'Thiết kế phẳng, giá tầm trung'),

(34, -- POCO F7 12GB/256GB (giả lập)
 N'AMOLED, FHD+, 120Hz, tối ưu chơi game',
 N'Android, HyperOS/Poco UI',
 N'Camera chính ~64MP, quay 4K',
 N'Camera selfie tốt cho livestream/game',
 N'Chip Snapdragon dòng 8 hoặc 7 mạnh cho gaming',
 N'12GB RAM',
 N'256GB',
 N'2 SIM 5G',
 N'Pin ~5000mAh, sạc nhanh 67–90W',
 N'Thiết kế hầm hố, tối ưu tản nhiệt'),

(35, -- Redmi 14C 6GB/128GB (giả lập)
 N'6.8" LCD, HD+, 90Hz',
 N'Android, giao diện HyperOS rút gọn',
 N'Camera chính ~50MP, đủ dùng phổ thông',
 N'Camera selfie cơ bản',
 N'Chip giá rẻ tiết kiệm điện',
 N'6GB RAM',
 N'128GB, hỗ trợ thẻ nhớ',
 N'2 SIM 4G/5G (tùy thị trường)',
 N'Pin 5000mAh, sạc nhanh cơ bản',
 N'Thiết kế máy phổ thông 2025, nhiều màu cho học sinh');
GO


select * from CHUCVU
select * from CUAHANG
select * from DANHMUC
select * from KHACHHANG
select * from NHANVIEN
select * from HOADON
select * from DIACHI
select * from MATHANG
select * from CTHOADON
select * from THONGSO