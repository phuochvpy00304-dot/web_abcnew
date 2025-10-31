-- Script tạo users test cho ABC News
-- Chạy script này nếu không đăng nhập được

USE abcnews_db;
GO

-- Xóa users cũ nếu có
DELETE FROM users WHERE username IN ('admin', 'reporter1', 'reporter2');
GO

-- Thêm users test
INSERT INTO users (username, password, email, full_name, role, created_at, active) VALUES
(N'admin', N'admin123', N'admin@abcnews.com', N'Quản trị viên ABC News', N'ADMIN', GETDATE(), 1),
(N'reporter1', N'reporter123', N'reporter1@abcnews.com', N'Nguyễn Văn Minh', N'REPORTER', GETDATE(), 1),
(N'reporter2', N'reporter123', N'reporter2@abcnews.com', N'Trần Thị Hương', N'REPORTER', GETDATE(), 1);

-- Kiểm tra kết quả
SELECT username, full_name, role, active FROM users WHERE username IN ('admin', 'reporter1', 'reporter2');

PRINT 'Đã tạo test users thành công!';
GO