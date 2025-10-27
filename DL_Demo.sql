-- ==============================
-- DEMO: SOURCE --> STAGE --> NDS
-- ==============================
USE DL_Stage
GO

SELECT * FROM KhachHang_A_Stage
SELECT * FROM KhachHang_B_Stage
SELECT * FROM Tour_A_Stage
SELECT * FROM Tour_B_Stage
SELECT * FROM DangKyTour_A_Stage
SELECT * FROM Booking_B_Stage


USE DL_NDS
GO

SELECT * FROM KhachHang
SELECT * FROM Tour
SELECT * FROM DangKy

-- ========================================
-- DEMO: SOURCE --> STAGE --> NDS + DQ
-- Chạy ETL lần 2
-- ========================================


-- ==================================================================================
USE DL_Source_ERP;
GO


-- TOUR_A: Dữ liệu có lỗi
-- ========================================

-- Lỗi 1: TenTour NULL
INSERT INTO Tour_A (MaTour, TenTour, Gia, NgayDi, NgayTao, NgayCapNhat) VALUES
(N'TA03', NULL, N'5tr', N'2025/12/20', GETDATE(), GETDATE());

-- Lỗi 2: Giá âm
INSERT INTO Tour_A (MaTour, TenTour, Gia, NgayDi, NgayTao, NgayCapNhat) VALUES
(N'TA04', N'Phan Thiết', N'-2tr', N'2025/11/28', GETDATE(), GETDATE());



-- KHACHHANG_A: Dữ liệu có lỗi
-- ========================================
-- Lỗi 3: TenKH rỗng
INSERT INTO KhachHang_A (MaKH, TenKH, Email, NgayTao, NgayCapNhat) VALUES
(N'A006', N'', N'lethi@gmail.com', GETDATE(), GETDATE());




-- DANGKYTOUR_A: Dữ liệu có lỗi
-- ========================================

-- Dữ liệu hợp lệ cho Tour và KhachHang
INSERT INTO Tour_A (MaTour, TenTour, Gia, NgayDi, NgayTao, NgayCapNhat) VALUES
(N'TA99', N'Tour Test', N'1tr', N'2025/12/15', GETDATE(), GETDATE());

INSERT INTO KhachHang_A (MaKH, TenKH, Email, NgayTao, NgayCapNhat) VALUES
(N'A099', N'Khách Test', N'test@gmail.com', GETDATE(), GETDATE());

INSERT INTO DangKyTour_A (MaDK, MaKH, MaTour, SoLuong, NgayDangKy, NgayTao, NgayCapNhat) VALUES
(N'DKA3', N'A001', N'TA01', 5, N'2025/10/25', GETDATE(), GETDATE());


-- Lỗi 1: SoLuong = 0
INSERT INTO DangKyTour_A (MaDK, MaKH, MaTour, SoLuong, NgayDangKy, NgayTao, NgayCapNhat) VALUES
(N'DKA2', N'A001', N'TA01', 0, N'2025/10/25', GETDATE(), GETDATE());


-- ==================================================================================
USE DL_Source_CRM;
GO


-- TOUR_B: Dữ liệu có lỗi
-- ========================================

-- Lỗi 1: Price = 0
INSERT INTO Tour_B (TourCode, Name, Price, StartDate, NgayTao, NgayCapNhat) VALUES
(N'TB06', N'Tour Đà Lạt', 0, '2025-11-28 07:00:00', GETDATE(), GETDATE());

-- Lỗi 2: StartDate NULL
INSERT INTO Tour_B (TourCode, Name, Price, StartDate, NgayTao, NgayCapNhat) VALUES
(N'TB07', N'Tour Phú Quốc', 6000000, NULL, GETDATE(), GETDATE());



-- KHACHHANG_B: Dữ liệu có lỗi
-- ========================================

-- Lỗi 3: Email NULL
INSERT INTO KhachHang_B (CustomerID, FullName, Email, Birthday, NgayTao, NgayCapNhat) VALUES
(N'B005', N'Trần Thị E', NULL, '1995-07-20', GETDATE(), GETDATE());

-- Lỗi 8: Cả FullName và Email đều NULL
INSERT INTO KhachHang_B (CustomerID, FullName, Email, Birthday, NgayTao, NgayCapNhat) VALUES
(N'B010', NULL, NULL, '1980-01-01', GETDATE(), GETDATE());




-- BOOKING_B: Dữ liệu có lỗi
-- ========================================

-- Thêm dữ liệu hợp lệ để test FK
INSERT INTO Tour_B (TourCode, Name, Price, StartDate, NgayTao, NgayCapNhat) VALUES
(N'TB99', N'Tour Test', 2000000, '2025-12-10 10:00:00', GETDATE(), GETDATE());

INSERT INTO KhachHang_B (CustomerID, FullName, Email, Birthday, NgayTao, NgayCapNhat) VALUES
(N'B099', N'Khách Test', N'testcrm@gmail.com', '1985-01-01', GETDATE(), GETDATE());


-- Lỗi 1: Quantity âm
INSERT INTO Booking_B (BookingID, CustomerID, TourCode, Quantity, BookedAt, NgayTao, NgayCapNhat) VALUES
(N'BK03', N'B001', N'TB01', -3, '2025-10-26T11:00:00Z', GETDATE(), GETDATE());

-- Lỗi 2: BookedAt NULL
INSERT INTO Booking_B (BookingID, CustomerID, TourCode, Quantity, BookedAt, NgayTao, NgayCapNhat) VALUES
(N'BK04', N'B001', N'TB01', 2, NULL, GETDATE(), GETDATE());


-- ==================================================================================
USE DL_NDS
GO

SELECT * FROM KhachHang
SELECT * FROM Tour
SELECT * FROM DangKy


-- ==================================================================================
USE DL_DataQuality
GO

SELECT * FROM KhachHang_Bad_Data
SELECT * FROM Tour_Bad_Data
SELECT * FROM DangKy_Bad_Data














select * from KhachHang

select * from DangKy

select * from Tour

delete from KhachHang where MaKhachHang in ('A006', 'B003', 'B005', 'B006', 'B010', 'A003', 'A005', 'A008')

select * from khachHang_B_Stage