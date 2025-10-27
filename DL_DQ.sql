USE master;
GO

DROP DATABASE IF EXISTS DL_DataQuality;
GO

CREATE DATABASE DL_DataQuality;
GO

USE DL_DataQuality;
GO


-- 1. BẢNG DQ RULES (Quy tắc chất lượng)
CREATE TABLE DQ_Rules (
    RuleID INT PRIMARY KEY IDENTITY(1,1),
    RuleName NVARCHAR(100) NOT NULL,
    RuleDescription NVARCHAR(500),
    TableName NVARCHAR(100),          -- Bảng áp dụng
    ColumnName NVARCHAR(100),         -- Cột áp dụng
    RuleType CHAR(1),                 -- 'E' = Error, 'W' = Warning
    RuleCategory CHAR(1),             -- 'I' = Input validation, 'C' = Cross-reference
    RiskLevel INT CHECK (RiskLevel BETWEEN 1 AND 5),
    Action CHAR(1),                   -- 'R' = Reject, 'A' = Allow, 'F' = Fix
    IsActive BIT DEFAULT 1,
    NgayTao DATETIME DEFAULT GETDATE()
);



-- 3. BẢNG LƯU TRỮ DỮ LIỆU LỖI - TOUR
CREATE TABLE Tour_Bad_Data (
    BadDataID INT PRIMARY KEY IDENTITY(1,1),
    MaTour NVARCHAR(50),
    TenTour NVARCHAR(255),
    Gia Decimal(18,0),             
    NgayDi DateTime,           
    NguonDuLieu INT,
    NgayTao DATETIME DEFAULT GETDATE(),
    NgayCapNhat DATETIME,
    DaXuLy BIT DEFAULT 0
);

-- 4. BẢNG LƯU TRỮ DỮ LIỆU LỖI - KHACHHANG
CREATE TABLE KhachHang_Bad_Data (
    BadDataID INT PRIMARY KEY IDENTITY(1,1),
    MaKH NVARCHAR(50),
    TenKH NVARCHAR(255),
    Email NVARCHAR(255),
    NgaySinh NVARCHAR(50),
    NguonDuLieu INT,
    NgayTao DATETIME DEFAULT GETDATE(),
    NgayCapNhat DATETIME,
    DaXuLy BIT DEFAULT 0
);


-- 5. BẢNG LƯU TRỮ DỮ LIỆU LỖI - DANGKY
CREATE TABLE DangKy_Bad_Data (
    BadDataID INT PRIMARY KEY IDENTITY(1,1),
    MaDK NVARCHAR(50),
    MaKH NVARCHAR(50),
    MaTour NVARCHAR(50),
    SoLuong INT,
    NgayDangKy NVARCHAR(50),
    NguonDuLieu INT,
    NgayTao DATETIME DEFAULT GETDATE(),
    NgayCapNhat DATETIME,
    DaXuLy BIT DEFAULT 0
);

-- Rules cho Tour
INSERT INTO DQ_Rules (RuleName, RuleDescription, TableName, ColumnName, RuleType, RuleCategory, RiskLevel, Action) VALUES
(N'Tour_TenTour_NotNull', N'Tên tour không được NULL', 'Tour', 'TenTour', 'E', 'I', 4, 'R'),
(N'Tour_Gia_NotNull', N'Giá không được NULL', 'Tour', 'Gia', 'E', 'I', 5, 'R'),
(N'Tour_Gia_Positive', N'Giá phải lớn hơn 0', 'Tour', 'Gia', 'E', 'I', 4, 'R'),
(N'Tour_NgayDi_NotNull', N'Ngày đi không được NULL', 'Tour', 'NgayDi', 'E', 'I', 3, 'R'),
(N'Tour_NgayDi_ValidFormat', N'Ngày đi phải đúng format', 'Tour', 'NgayDi', 'E', 'I', 3, 'R');

-- Rules cho KhachHang
INSERT INTO DQ_Rules (RuleName, RuleDescription, TableName, ColumnName, RuleType, RuleCategory, RiskLevel, Action) VALUES
(N'KH_TenKH_NotNull', N'Tên khách hàng không được NULL', 'KhachHang', 'HoTen', 'E', 'I', 4, 'R'),
(N'KH_Email_ValidFormat', N'Email phải có @', 'KhachHang', 'Email', 'W', 'I', 2, 'A'),
(N'KH_Email_NotNull', N'Email không được NULL', 'KhachHang', 'Email', 'W', 'I', 2, 'A');

-- Rules cho DangKy
INSERT INTO DQ_Rules (RuleName, RuleDescription, TableName, ColumnName, RuleType, RuleCategory, RiskLevel, Action) VALUES
(N'DK_SoLuong_Positive', N'Số lượng phải > 0', 'DangKy', 'SoLuong', 'E', 'I', 4, 'R'),
(N'DK_NgayDat_NotNull', N'Ngày đặt không được NULL', 'DangKy', 'NgayDat', 'W', 'I', 2, 'A'),
(N'DK_KhachHang_Exists', N'Khách hàng phải tồn tại', 'DangKy', 'KhachHang_Ma', 'E', 'C', 5, 'R'),
(N'DK_Tour_Exists', N'Tour phải tồn tại', 'DangKy', 'Tour_Ma', 'E', 'C', 5, 'R');



--select * from KhachHang_Bad_Data
--delete from KhachHang_Bad_Data
--select * from DangKy_Bad_Data
