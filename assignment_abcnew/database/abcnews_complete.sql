-- =====================================================
-- ABC NEWS DATABASE - COMPLETE SYSTEM
-- Hệ thống báo tin tức hoàn chỉnh
-- =====================================================

USE master;
GO

-- Xóa database nếu đã tồn tại
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'abcnews_db')
BEGIN
    ALTER DATABASE abcnews_db SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE abcnews_db;
    PRINT 'Database cũ đã được xóa.';
END
GO

-- Tạo database mới với collation UTF-8
CREATE DATABASE abcnews_db COLLATE Vietnamese_CI_AS;
PRINT 'Database mới đã được tạo.';
GO

USE abcnews_db;
GO

-- =====================================================
-- BẢNG USERS (Admin, Phóng viên)
-- =====================================================
CREATE TABLE users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    username NVARCHAR(50) UNIQUE NOT NULL,
    password NVARCHAR(255) NOT NULL,
    email NVARCHAR(100) UNIQUE NOT NULL,
    full_name NVARCHAR(100) NOT NULL,
    role NVARCHAR(20) CHECK (role IN ('ADMIN', 'REPORTER')) NOT NULL,
    created_at DATETIME2 DEFAULT GETDATE(),
    active BIT DEFAULT 1
);

-- =====================================================
-- BẢNG CATEGORIES (Danh mục tin)
-- =====================================================
CREATE TABLE categories (
    category_id INT IDENTITY(1,1) PRIMARY KEY,
    category_name NVARCHAR(100) NOT NULL,
    description NVARCHAR(MAX),
    created_at DATETIME2 DEFAULT GETDATE(),
    active BIT DEFAULT 1
);

-- =====================================================
-- BẢNG NEWS (Tin tức)
-- =====================================================
CREATE TABLE news (
    news_id INT IDENTITY(1,1) PRIMARY KEY,
    title NVARCHAR(500) NOT NULL,
    content NVARCHAR(MAX) NOT NULL,
    summary NVARCHAR(MAX),
    image_url NVARCHAR(1000),
    category_id INT NOT NULL,
    author_id INT NOT NULL,
    created_at DATETIME2 DEFAULT GETDATE(),
    updated_at DATETIME2 DEFAULT GETDATE(),
    published BIT DEFAULT 0,
    view_count INT DEFAULT 0,
    is_featured BIT DEFAULT 0,  -- Tin nổi bật
    status NVARCHAR(20) DEFAULT 'DRAFT',  -- DRAFT, PENDING, APPROVED, REJECTED
    approved_by INT NULL,  -- Admin duyệt
    approved_at DATETIME2 NULL,  -- Thời gian duyệt
    rejection_reason NVARCHAR(MAX) NULL,  -- Lý do từ chối
    
    CONSTRAINT FK_news_category FOREIGN KEY (category_id) REFERENCES categories(category_id),
    CONSTRAINT FK_news_author FOREIGN KEY (author_id) REFERENCES users(user_id),
    CONSTRAINT FK_news_approver FOREIGN KEY (approved_by) REFERENCES users(user_id)
);

-- =====================================================
-- BẢNG SUBSCRIBERS (Đăng ký nhận tin)
-- =====================================================
CREATE TABLE subscribers (
    subscriber_id INT IDENTITY(1,1) PRIMARY KEY,
    email NVARCHAR(100) UNIQUE NOT NULL,
    subscribed_at DATETIME2 DEFAULT GETDATE(),
    active BIT DEFAULT 1
);

-- =====================================================
-- BẢNG VIEW_LOGS (Lịch sử xem tin)
-- =====================================================
CREATE TABLE view_logs (
    log_id INT IDENTITY(1,1) PRIMARY KEY,
    news_id INT NOT NULL,
    ip_address NVARCHAR(50),
    user_agent NVARCHAR(500),
    viewed_at DATETIME2 DEFAULT GETDATE(),
    
    CONSTRAINT FK_view_logs_news FOREIGN KEY (news_id) REFERENCES news(news_id)
);

-- =====================================================
-- DỮ LIỆU MẪU
-- =====================================================

-- Tạo tài khoản admin và phóng viên
INSERT INTO users (username, password, email, full_name, role) VALUES
('admin', 'admin123', 'admin@abcnews.com', N'Quản trị viên', 'ADMIN'),
('reporter1', 'reporter123', 'reporter1@abcnews.com', N'Phóng viên Nguyễn Văn A', 'REPORTER'),
('reporter2', 'reporter123', 'reporter2@abcnews.com', N'Phóng viên Trần Thị B', 'REPORTER');

-- Tạo danh mục tin
INSERT INTO categories (category_name, description) VALUES
(N'Thời sự', N'Tin tức thời sự trong nước và quốc tế'),
(N'Thể thao', N'Tin tức thể thao, bóng đá, Olympic'),
(N'Kinh tế', N'Tin tức kinh tế, tài chính, chứng khoán'),
(N'Công nghệ', N'Tin tức công nghệ, khoa học, đổi mới'),
(N'Giải trí', N'Tin tức giải trí, showbiz, điện ảnh'),
(N'Sức khỏe', N'Tin tức sức khỏe, y tế, làm đẹp'),
(N'Du lịch', N'Tin tức du lịch, khám phá, ẩm thực');

-- Tạo tin tức mẫu
INSERT INTO news (title, content, summary, image_url, category_id, author_id, published, view_count, is_featured, status, approved_by, approved_at) VALUES
(N'Tin tức thời sự mới nhất hôm nay', 
 N'<p>Nội dung chi tiết về tin tức thời sự quan trọng nhất trong ngày hôm nay. Đây là thông tin được cập nhật liên tục từ các nguồn tin đáng tin cậy.</p><p>Các sự kiện chính bao gồm: cập nhật tình hình chính trị, kinh tế và xã hội trong nước và quốc tế.</p>', 
 N'Tóm tắt tin tức thời sự quan trọng nhất trong ngày', 
 'https://via.placeholder.com/800x400?text=Tin+Thoi+Su', 
 1, 2, 1, 150, 1, 'APPROVED', 1, GETDATE()),

(N'Bóng đá Việt Nam giành chiến thắng ấn tượng', 
 N'<p>Đội tuyển bóng đá Việt Nam đã có màn trình diễn xuất sắc trong trận đấu quan trọng tối qua.</p><p>Với tỷ số 3-1, các cầu thủ đã thể hiện tinh thần thi đấu cao và kỹ thuật điêu luyện.</p>', 
 N'Đội tuyển Việt Nam thắng 3-1 trong trận đấu quan trọng', 
 'https://via.placeholder.com/800x400?text=Bong+Da', 
 2, 2, 1, 89, 1, 'APPROVED', 1, GETDATE()),

(N'Thị trường chứng khoán tăng điểm mạnh', 
 N'<p>Thị trường chứng khoán Việt Nam đã có phiên giao dịch tích cực với nhiều mã cổ phiếu tăng giá.</p><p>VN-Index đã vượt qua mốc kháng cự quan trọng và hướng tới các mục tiêu cao hơn.</p>', 
 N'VN-Index tăng mạnh trong phiên giao dịch hôm nay', 
 'https://via.placeholder.com/800x400?text=Chung+Khoan', 
 3, 3, 1, 67, 0, 'APPROVED', 1, GETDATE()),

(N'Công nghệ AI mới được phát triển tại Việt Nam', 
 N'<p>Các nhà khoa học Việt Nam đã phát triển thành công công nghệ trí tuệ nhân tạo mới.</p><p>Công nghệ này hứa hẹn sẽ mang lại nhiều ứng dụng thiết thực trong đời sống.</p>', 
 N'Công nghệ AI mới của Việt Nam thu hút sự chú ý quốc tế', 
 'https://via.placeholder.com/800x400?text=Cong+Nghe+AI', 
 4, 2, 1, 45, 1, 'APPROVED', 1, GETDATE()),

(N'Festival âm nhạc quốc tế sắp diễn ra', 
 N'<p>Festival âm nhạc quốc tế lớn nhất năm sẽ được tổ chức tại Hà Nội vào cuối tháng này.</p><p>Sự kiện quy tụ nhiều nghệ sĩ nổi tiếng trong nước và quốc tế.</p>', 
 N'Festival âm nhạc quốc tế với sự tham gia của nhiều sao lớn', 
 'https://via.placeholder.com/800x400?text=Festival+Nhac', 
 5, 3, 1, 78, 0, 'APPROVED', 1, GETDATE());

-- Tạo một số subscriber mẫu
INSERT INTO subscribers (email) VALUES
('user1@example.com'),
('user2@example.com'),
('user3@example.com');

PRINT 'Dữ liệu mẫu đã được tạo thành công.';
GO