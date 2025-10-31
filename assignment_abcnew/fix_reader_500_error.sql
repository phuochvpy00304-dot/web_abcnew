-- Emergency fix for Reader 500 errors
-- Run this script in SQL Server Management Studio

USE abcnews_db;

-- 1. Ensure categories exist
IF NOT EXISTS (SELECT 1 FROM categories WHERE active = 1)
BEGIN
    INSERT INTO categories (category_name, description, created_at, active) VALUES 
    ('Thời sự', 'Tin tức thời sự trong nước', GETDATE(), 1),
    ('Thế giới', 'Tin tức quốc tế', GETDATE(), 1),
    ('Kinh tế', 'Tin tức kinh tế', GETDATE(), 1),
    ('Thể thao', 'Tin tức thể thao', GETDATE(), 1),
    ('Công nghệ', 'Tin tức công nghệ', GETDATE(), 1);
    PRINT 'Categories created successfully';
END
ELSE
BEGIN
    PRINT 'Categories already exist';
END

-- 2. Ensure admin user exists
IF NOT EXISTS (SELECT 1 FROM users WHERE role IN ('ADMIN', 'REPORTER'))
BEGIN
    INSERT INTO users (username, password, email, full_name, role, active, created_at) 
    VALUES ('admin', 'admin123', 'admin@abcnews.com', 'System Admin', 'ADMIN', 1, GETDATE());
    PRINT 'Admin user created successfully';
END
ELSE
BEGIN
    PRINT 'Admin user already exists';
END

-- 3. Get user and category IDs for news creation
DECLARE @userId INT, @catId INT;
SELECT TOP 1 @userId = user_id FROM users WHERE role IN ('ADMIN', 'REPORTER');
SELECT TOP 1 @catId = category_id FROM categories WHERE active = 1;

-- 4. Create emergency news if none exist
IF (SELECT COUNT(*) FROM news WHERE status = 'APPROVED' AND published = 1) < 5
BEGIN
    INSERT INTO news (title, content, summary, image_url, category_id, author_id, 
                     created_at, updated_at, published, view_count, is_featured, status) 
    VALUES 
    ('Tin tức khẩn cấp số 1', 'Nội dung tin tức khẩn cấp đầu tiên để test hệ thống. Đây là tin tức được tạo tự động để khắc phục lỗi 500 trên các trang reader.', 'Tóm tắt tin khẩn cấp 1', '/images/default.jpg', @catId, @userId, GETDATE(), GETDATE(), 1, 50, 1, 'APPROVED'),
    ('Tin nổi bật hôm nay', 'Đây là tin nổi bật được tạo tự động để test hệ thống reader. Tin này sẽ xuất hiện trong mục tin nổi bật.', 'Tóm tắt tin nổi bật', '/images/default.jpg', @catId, @userId, GETDATE(), GETDATE(), 1, 75, 1, 'APPROVED'),
    ('Cập nhật mới nhất', 'Tin tức cập nhật mới nhất trong hệ thống. Đây là nội dung demo để test chức năng hiển thị tin mới nhất.', 'Tóm tắt cập nhật', '/images/default.jpg', @catId, @userId, GETDATE(), GETDATE(), 1, 30, 0, 'APPROVED'),
    ('Tin phổ biến', 'Tin tức được xem nhiều nhất trong hệ thống. Nội dung này được tạo để test chức năng tin xem nhiều.', 'Tóm tắt tin phổ biến', '/images/default.jpg', @catId, @userId, GETDATE(), GETDATE(), 1, 100, 0, 'APPROVED'),
    ('Tin thường ngày', 'Tin tức thường ngày trong hệ thống. Đây là nội dung bình thường để làm đầy danh sách tin tức.', 'Tóm tắt tin thường', '/images/default.jpg', @catId, @userId, GETDATE(), GETDATE(), 1, 25, 0, 'APPROVED'),
    ('Tin nổi bật khác', 'Một tin nổi bật khác trong hệ thống. Tin này cũng sẽ xuất hiện trong danh sách tin nổi bật.', 'Tóm tắt nổi bật khác', '/images/default.jpg', @catId, @userId, GETDATE(), GETDATE(), 1, 60, 1, 'APPROVED'),
    ('Tin mới được đăng', 'Tin tức mới được đăng trong hệ thống. Nội dung này sẽ xuất hiện trong danh sách tin mới nhất.', 'Tóm tắt tin mới', '/images/default.jpg', @catId, @userId, GETDATE(), GETDATE(), 1, 40, 0, 'APPROVED'),
    ('Tin hot nhất', 'Tin tức hot nhất trong hệ thống. Đây là tin có lượt xem cao để test chức năng tin phổ biến.', 'Tóm tắt tin hot', '/images/default.jpg', @catId, @userId, GETDATE(), GETDATE(), 1, 80, 0, 'APPROVED');
    
    PRINT 'Emergency news articles created successfully';
END
ELSE
BEGIN
    PRINT 'Sufficient news articles already exist';
END

-- 5. Verify the fix
SELECT 
    'Categories' as TableName, 
    COUNT(*) as Count 
FROM categories WHERE active = 1
UNION ALL
SELECT 
    'Users' as TableName, 
    COUNT(*) as Count 
FROM users WHERE role IN ('ADMIN', 'REPORTER')
UNION ALL
SELECT 
    'Published News' as TableName, 
    COUNT(*) as Count 
FROM news WHERE status = 'APPROVED' AND published = 1
UNION ALL
SELECT 
    'Featured News' as TableName, 
    COUNT(*) as Count 
FROM news WHERE status = 'APPROVED' AND published = 1 AND is_featured = 1;

PRINT 'Emergency fix completed! Test the reader pages now.';