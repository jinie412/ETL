USE DL_Source_CRM;
GO

-- ========================================
-- TOUR_B: Dữ liệu có lỗi
-- ========================================

-- Lỗi 1: Name NULL
INSERT INTO Tour_B (TourCode, Name, Price, StartDate, NgayTao, NgayCapNhat) VALUES
(N'TB03', NULL, 5000000, '2025-11-20 10:00:00', GETDATE(), GETDATE());

-- Lỗi 2: Price NULL
INSERT INTO Tour_B (TourCode, Name, Price, StartDate, NgayTao, NgayCapNhat) VALUES
(N'TB04', N'Tour Quy Nhơn', NULL, '2025-11-22 09:00:00', GETDATE(), GETDATE());

-- Lỗi 3: Price âm
INSERT INTO Tour_B (TourCode, Name, Price, StartDate, NgayTao, NgayCapNhat) VALUES
(N'TB05', N'Tour Huế', -1000000, '2025-11-25 08:00:00', GETDATE(), GETDATE());

-- Lỗi 4: Price = 0
INSERT INTO Tour_B (TourCode, Name, Price, StartDate, NgayTao, NgayCapNhat) VALUES
(N'TB06', N'Tour Đà Lạt', 0, '2025-11-28 07:00:00', GETDATE(), GETDATE());

-- Lỗi 5: StartDate NULL
INSERT INTO Tour_B (TourCode, Name, Price, StartDate, NgayTao, NgayCapNhat) VALUES
(N'TB07', N'Tour Phú Quốc', 6000000, NULL, GETDATE(), GETDATE());




-- ========================================
-- KHACHHANG_B: Dữ liệu có lỗi
-- ========================================

-- Lỗi 1: FullName NULL
INSERT INTO KhachHang_B (CustomerID, FullName, Email, Birthday, NgayTao, NgayCapNhat) VALUES
(N'B003', NULL, N'user@gmail.com', '1992-05-10', GETDATE(), GETDATE());

-- Lỗi 3: Email NULL
INSERT INTO KhachHang_B (CustomerID, FullName, Email, Birthday, NgayTao, NgayCapNhat) VALUES
(N'B005', N'Trần Thị E', NULL, '1995-07-20', GETDATE(), GETDATE());

-- Lỗi 4: FullName rỗng
INSERT INTO KhachHang_B (CustomerID, FullName, Email, Birthday, NgayTao, NgayCapNhat) VALUES
(N'B006', N'', N'tran@gmail.com', '1990-11-11', GETDATE(), GETDATE());

-- Lỗi 8: Cả FullName và Email đều NULL
INSERT INTO KhachHang_B (CustomerID, FullName, Email, Birthday, NgayTao, NgayCapNhat) VALUES
(N'B010', NULL, NULL, '1980-01-01', GETDATE(), GETDATE());



-- ========================================
-- BOOKING_B: Dữ liệu có lỗi
-- ========================================

-- Thêm dữ liệu hợp lệ để test FK
INSERT INTO Tour_B (TourCode, Name, Price, StartDate, NgayTao, NgayCapNhat) VALUES
(N'TB99', N'Tour Test', 2000000, '2025-12-10 10:00:00', GETDATE(), GETDATE());

INSERT INTO KhachHang_B (CustomerID, FullName, Email, Birthday, NgayTao, NgayCapNhat) VALUES
(N'B099', N'Khách Test', N'testcrm@gmail.com', '1985-01-01', GETDATE(), GETDATE());

-- Lỗi 1: Quantity = 0
INSERT INTO Booking_B (BookingID, CustomerID, TourCode, Quantity, BookedAt, NgayTao, NgayCapNhat) VALUES
(N'BK02', N'B001', N'TB01', 0, '2025-10-26T10:00:00Z', GETDATE(), GETDATE());

-- Lỗi 2: Quantity âm
INSERT INTO Booking_B (BookingID, CustomerID, TourCode, Quantity, BookedAt, NgayTao, NgayCapNhat) VALUES
(N'BK03', N'B001', N'TB01', -3, '2025-10-26T11:00:00Z', GETDATE(), GETDATE());

-- Lỗi 3: BookedAt NULL
INSERT INTO Booking_B (BookingID, CustomerID, TourCode, Quantity, BookedAt, NgayTao, NgayCapNhat) VALUES
(N'BK04', N'B001', N'TB01', 2, NULL, GETDATE(), GETDATE());