-- ------------------------- NGUỒN A (ERP – Hà Nội)
Drop database DL_Source_ERP;
GO

CREATE DATABASE DL_Source_ERP;
GO
USE DL_Source_ERP;
GO

-- Danh sách tour
CREATE TABLE Tour_A (
  MaTour      NVARCHAR(50) NOT NULL PRIMARY KEY,
  TenTour     NVARCHAR(200) NULL,
  Gia         NVARCHAR(50) NULL,      
  NgayDi      NVARCHAR(50) NULL,      
  NgayTao     DATETIME ,
  NgayCapNhat DATETIME
);

-- Danh sách khách
CREATE TABLE KhachHang_A (
  MaKH        NVARCHAR(50) NOT NULL PRIMARY KEY,
  TenKH       NVARCHAR(200) NULL,
  Email       NVARCHAR(200) NULL,
  NgayTao     DATETIME ,
  NgayCapNhat DATETIME 
);

-- Đăng ký tour
CREATE TABLE DangKyTour_A (
  MaDK        NVARCHAR(50) NOT NULL PRIMARY KEY,
  MaKH        NVARCHAR(50) NOT NULL,
  MaTour      NVARCHAR(50) NOT NULL,
  SoLuong     INT NOT NULL,
  NgayDangKy  NVARCHAR(50) NULL, 
  NgayTao     DATETIME ,
  NgayCapNhat DATETIME ,
  CONSTRAINT FK_DK_A_KH   FOREIGN KEY (MaKH)  REFERENCES KhachHang_A(MaKH),
  CONSTRAINT FK_DK_A_Tour FOREIGN KEY (MaTour) REFERENCES Tour_A(MaTour)
);

-- DỮ LIỆU MẪU (có thêm NgayTao/NgayCapNhat)
-- Giả sử dữ liệu được tạo ra vào ngày 2025-10-15
INSERT INTO Tour_A (MaTour, TenTour, Gia, NgayDi, NgayTao, NgayCapNhat) VALUES
(N'TA01', N'Đà Nẵng 3 ngày', N'2tr', N'2025/11/01', '2025-10-15 10:00:00', '2025-10-15 10:00:00'),
(N'TA02', N'Sapa', N'4.5tr', N'2025/11/05', '2025-10-15 10:05:00', '2025-10-15 10:05:00');

INSERT INTO KhachHang_A (MaKH, TenKH, Email, NgayTao, NgayCapNhat) VALUES
(N'A001', N'Lê Văn A', N'leva@gmail.com', '2025-10-16 09:00:00', '2025-10-16 09:00:00'),
(N'A002', N'Nguyễn Thị B', NULL, '2025-10-16 09:05:00', '2025-10-16 09:05:00');

INSERT INTO DangKyTour_A (MaDK, MaKH, MaTour, SoLuong, NgayDangKy, NgayTao, NgayCapNhat) VALUES
(N'DKA1', N'A001', N'TA01', 2, N'2025/10/20', '2025-10-20 15:30:00', '2025-10-20 15:30:00');
GO



-- ---------------- NGUỒN B (CRM – TP.HCM)
Drop database DL_Source_CRM;
GO
CREATE DATABASE DL_Source_CRM;
GO
USE DL_Source_CRM;
GO

-- Danh sách tour
CREATE TABLE Tour_B (
  TourCode    NVARCHAR(50) NOT NULL PRIMARY KEY,
  Name        NVARCHAR(200) NULL,
  Price       BIGINT NULL,
  StartDate   DATETIME NULL,
  NgayTao     DATETIME,
  NgayCapNhat DATETIME 
);

-- Danh sách khách
CREATE TABLE KhachHang_B (
  CustomerID  NVARCHAR(50) NOT NULL PRIMARY KEY,
  FullName    NVARCHAR(200) NULL,
  Email       NVARCHAR(200) NULL,
  Birthday    DATE NULL,
  NgayTao     DATETIME ,
  NgayCapNhat DATETIME 
);

-- Booking
CREATE TABLE Booking_B (
  BookingID   NVARCHAR(50) NOT NULL PRIMARY KEY,
  CustomerID  NVARCHAR(50) NOT NULL,
  TourCode    NVARCHAR(50) NOT NULL,
  Quantity    INT NOT NULL,
  BookedAt    DATETIMEOFFSET NULL, -- nhận chuỗi có 'Z'
  NgayTao     DATETIME ,
  NgayCapNhat DATETIME ,
  CONSTRAINT FK_Booking_B_Customer FOREIGN KEY (CustomerID) REFERENCES KhachHang_B(CustomerID),
  CONSTRAINT FK_Booking_B_Tour     FOREIGN KEY (TourCode)   REFERENCES Tour_B(TourCode)
);

-- DỮ LIỆU MẪU (có thêm NgayTao/NgayCapNhat)
-- Giả sử dữ liệu được tạo ra vào ngày 2025-10-17
INSERT INTO Tour_B (TourCode, Name, Price, StartDate, NgayTao, NgayCapNhat) VALUES
(N'TB01', N'Tour Hạ Long', 3000000, '2025-11-07 08:00:00', '2025-10-17 11:30:00', '2025-10-17 11:30:00'),
(N'TB02', N'Tour Nha Trang', NULL, NULL, '2025-10-17 11:35:00', '2025-10-17 11:35:00');

INSERT INTO KhachHang_B (CustomerID, FullName, Email, Birthday, NgayTao, NgayCapNhat) VALUES
(N'B001', N'Trần Văn C', N'c@gmail.com', '1990-01-01', '2025-10-18 14:00:00', '2025-10-18 14:00:00'),
(N'B002', NULL, N'b002@gmail.com', '1995-05-10', '2025-10-18 14:05:00', '2025-10-18 14:05:00');

INSERT INTO Booking_B (BookingID, CustomerID, TourCode, Quantity, BookedAt, NgayTao, NgayCapNhat) VALUES
(N'BK01', N'B002', N'TB02', 1, '2025-10-25T09:00:00Z', '2025-10-25 10:00:00', '2025-10-25 10:00:00');
GO