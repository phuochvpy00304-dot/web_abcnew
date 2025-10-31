-- =====================================================
-- ABC NEWS - CREATE TABLES ONLY
-- =====================================================

USE abcnews_db;
GO

-- Bảng users (người dùng: admin và phóng viên)
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='users' AND xtype='U')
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

-- Bảng categories (danh mục tin)
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='categories' AND xtype='U')
CREATE TABLE categories (
    category_id INT IDENTITY(1,1) PRIMARY KEY,
    category_name NVARCHAR(100) NOT NULL,
    description NVARCHAR(MAX),
    created_at DATETIME2 DEFAULT GETDATE(),
    active BIT DEFAULT 1
);

-- Bảng news (tin tức)
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='news' AND xtype='U')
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
    is_featured BIT DEFAULT 0,
    status NVARCHAR(20) DEFAULT 'DRAFT',
    approved_by INT NULL,
    approved_at DATETIME2 NULL,
    rejection_reason NVARCHAR(MAX) NULL,
    
    CONSTRAINT FK_news_category FOREIGN KEY (category_id) REFERENCES categories(category_id),
    CONSTRAINT FK_news_author FOREIGN KEY (author_id) REFERENCES users(user_id),
    CONSTRAINT FK_news_approver FOREIGN KEY (approved_by) REFERENCES users(user_id)
);

-- Bảng subscribers (người đăng ký nhận tin)
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='subscribers' AND xtype='U')
CREATE TABLE subscribers (
    subscriber_id INT IDENTITY(1,1) PRIMARY KEY,
    email NVARCHAR(100) UNIQUE NOT NULL,
    subscribed_at DATETIME2 DEFAULT GETDATE(),
    active BIT DEFAULT 1
);

PRINT 'Tất cả bảng đã được tạo thành công!';