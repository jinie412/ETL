USE master
GO

DROP DATABASE DL_STAGE;
GO

CREATE DATABASE DL_Stage;
GO


USE DL_Stage;
GO

---- Bảng nguồn dữ liệu 
--CREATE TABLE NguonDuLieu (
--    MaNguon INT PRIMARY KEY IDENTITY(1,1),
--    TenNguon NVARCHAR(100),
--    MoTa NVARCHAR(255),
--    NgayTao DATETIME DEFAULT GETDATE()
--);

---- Insert nguồn dữ liệu
--INSERT INTO NguonDuLieu (TenNguon, MoTa) 
--VALUES 
--    (N'ERP_HaNoi', N'Hệ thống ERP chi nhánh Hà Nội'),
--    (N'CRM_TPHCM', N'Hệ thống CRM chi nhánh TP.HCM');

-- Stage Tables từ Source A (ERP)


CREATE TABLE Tour_A_Stage (
    MaTour NVARCHAR(50),
    TenTour NVARCHAR(255),
    Gia NVARCHAR(50),
    NgayDi DATETIME,
    NgayTao DATETIME,
	NgayCapNhat DATETIME
);

CREATE TABLE KhachHang_A_Stage (
    MaKH NVARCHAR(50),
    TenKH NVARCHAR(255),
    Email NVARCHAR(255),
    NgayTao DATETIME,
	NgayCapNhat DATETIME
);

CREATE TABLE DangKyTour_A_Stage (
    MaDK NVARCHAR(50),
    MaKH NVARCHAR(50),
    MaTour NVARCHAR(50),
    SoLuong INT,
    NgayDangKy DATETIME,
    NgayTao DATETIME,
	NgayCapNhat DATETIME
  
);

-- Stage Tables từ Source B (CRM)
CREATE TABLE Tour_B_Stage (
    TourCode NVARCHAR(50),
    Name NVARCHAR(255),
    Price NVARCHAR(50),
    StartDate DATETIME,
    NgayTao DATETIME,
	NgayCapNhat DATETIME
  
);

CREATE TABLE KhachHang_B_Stage (
    CustomerID NVARCHAR(50),
    FullName NVARCHAR(255),
    Email NVARCHAR(255),
    Birthday DATETIME,
    NgayTao DATETIME, 
	NgayCapNhat DATETIME
    
);

CREATE TABLE Booking_B_Stage (
    BookingID NVARCHAR(50),
    CustomerID NVARCHAR(50),
    TourCode NVARCHAR(50),
    Quantity INT,
    BookedAt DATETIME,
    NgayTao DATETIME,
	NgayCapNhat DATETIME
 
);

