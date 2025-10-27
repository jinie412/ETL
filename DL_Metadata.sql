USE master
GO

DROP DATABASE DL_Meta
GO

CREATE DATABASE DL_Meta;

GO

USE DL_META;
GO


CREATE TABLE Data_Flow(
  TenBang NVARCHAR(50) PRIMARY KEY,        
  CET     DATETIME NOT NULL DEFAULT SYSUTCDATETIME(),   
  LSET    DATETIME NOT NULL DEFAULT '2025-01-01'       
);


INSERT INTO Data_Flow (TenBang, CET, LSET) VALUES
    ('Tour_A', SYSUTCDATETIME(), '1900-01-01'),
    ('KhachHang_A', SYSUTCDATETIME(), '1900-01-01'),
    ('DangKyTour_A', SYSUTCDATETIME(), '1900-01-01'),
    ('Tour_B', SYSUTCDATETIME(), '1900-01-01'),
    ('KhachHang_B', SYSUTCDATETIME(), '1900-01-01'),
    ('Booking_B', SYSUTCDATETIME(), '1900-01-01');


	

	--select * from Data_Flow

	update Data_Flow
	set LSET='2025-01-01'