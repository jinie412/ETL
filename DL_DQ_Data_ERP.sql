USE DL_Source_ERP;
GO

-- ========================================
-- TOUR_A: Dữ liệu có lỗi
-- ========================================

-- Lỗi 1: TenTour NULL
INSERT INTO Tour_A (MaTour, TenTour, Gia, NgayDi, NgayTao, NgayCapNhat) VALUES
(N'TA03', NULL, N'5tr', N'2025/11/20', GETDATE(), GETDATE());

-- Lỗi 2: Gia NULL
INSERT INTO Tour_A (MaTour, TenTour, Gia, NgayDi, NgayTao, NgayCapNhat) VALUES
(N'TA04', N'Đà Lạt 4 ngày', NULL, N'2025/11/22', GETDATE(), GETDATE());

-- Lỗi 4: Gia âm
INSERT INTO Tour_A (MaTour, TenTour, Gia, NgayDi, NgayTao, NgayCapNhat) VALUES
(N'TA06', N'Phan Thiết', N'-2tr', N'2025/11/28', GETDATE(), GETDATE());

-- Lỗi 5: NgayDi NULL
INSERT INTO Tour_A (MaTour, TenTour, Gia, NgayDi, NgayTao, NgayCapNhat) VALUES
(N'TA07', N'Cần Thơ 3 ngày', N'3tr', NULL, GETDATE(), GETDATE());


-- ========================================
-- KHACHHANG_A: Dữ liệu có lỗi
-- ========================================

-- Lỗi 1: TenKH NULL
INSERT INTO KhachHang_A (MaKH, TenKH, Email, NgayTao, NgayCapNhat) VALUES
(N'A003', NULL, N'nguyen@gmail.com', GETDATE(), GETDATE());


-- Lỗi 3: Email NULL
INSERT INTO KhachHang_A (MaKH, TenKH, Email, NgayTao, NgayCapNhat) VALUES
(N'A005', N'Lê Thị E', NULL, GETDATE(), GETDATE());

-- Lỗi 4: TenKH rỗng
INSERT INTO KhachHang_A (MaKH, TenKH, Email, NgayTao, NgayCapNhat) VALUES
(N'A006', N'', N'lethi@gmail.com', GETDATE(), GETDATE());


-- Lỗi 5: Cả TenKH và Email đều NULL
INSERT INTO KhachHang_A (MaKH, TenKH, Email, NgayTao, NgayCapNhat) VALUES
(N'A008', NULL, NULL, GETDATE(), GETDATE());


-- ========================================
-- DANGKYTOUR_A: Dữ liệu có lỗi
-- ========================================

-- Lưu ý: Trước khi insert DangKyTour lỗi, cần có Tour và KhachHang hợp lệ
-- Thêm Tour và KH hợp lệ để test FK

INSERT INTO Tour_A (MaTour, TenTour, Gia, NgayDi, NgayTao, NgayCapNhat) VALUES
(N'TA99', N'Tour Test', N'1tr', N'2025/12/15', GETDATE(), GETDATE());

INSERT INTO KhachHang_A (MaKH, TenKH, Email, NgayTao, NgayCapNhat) VALUES
(N'A099', N'Khách Test', N'test@gmail.com', GETDATE(), GETDATE());

-- Lỗi 1: SoLuong = 0
INSERT INTO DangKyTour_A (MaDK, MaKH, MaTour, SoLuong, NgayDangKy, NgayTao, NgayCapNhat) VALUES
(N'DKA2', N'A001', N'TA01', 0, N'2025/10/25', GETDATE(), GETDATE());

-- Lỗi 2: SoLuong âm
INSERT INTO DangKyTour_A (MaDK, MaKH, MaTour, SoLuong, NgayDangKy, NgayTao, NgayCapNhat) VALUES
(N'DKA3', N'A001', N'TA01', -5, N'2025/10/25', GETDATE(), GETDATE());

-- Lỗi 3: NgayDangKy NULL
INSERT INTO DangKyTour_A (MaDK, MaKH, MaTour, SoLuong, NgayDangKy, NgayTao, NgayCapNhat) VALUES
(N'DKA4', N'A001', N'TA01', 2, NULL, GETDATE(), GETDATE());






