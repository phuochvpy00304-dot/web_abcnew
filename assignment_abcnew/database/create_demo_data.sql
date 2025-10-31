-- =====================================================
-- ABC NEWS - INSERT DEMO DATA
-- =====================================================

USE abcnews_db;
GO

-- Xóa dữ liệu cũ (nếu có)
DELETE FROM news;
DELETE FROM subscribers;
DELETE FROM categories;
DELETE FROM users;

-- Reset identity
DBCC CHECKIDENT ('news', RESEED, 0);
DBCC CHECKIDENT ('subscribers', RESEED, 0);
DBCC CHECKIDENT ('categories', RESEED, 0);
DBCC CHECKIDENT ('users', RESEED, 0);

-- Thêm users
INSERT INTO users (username, password, email, full_name, role, active) VALUES
(N'admin', N'admin123', N'admin@abcnews.com', N'Quản trị viên ABC News', N'ADMIN', 1),
(N'reporter1', N'reporter123', N'reporter1@abcnews.com', N'Nguyễn Văn Minh', N'REPORTER', 1),
(N'reporter2', N'reporter123', N'reporter2@abcnews.com', N'Trần Thị Hương', N'REPORTER', 1),
(N'reporter3', N'reporter123', N'reporter3@abcnews.com', N'Lê Hoàng Nam', N'REPORTER', 1),
(N'reporter4', N'reporter123', N'reporter4@abcnews.com', N'Phạm Thị Lan', N'REPORTER', 1);

-- Thêm categories
INSERT INTO categories (category_name, description, active) VALUES
(N'Thời sự', N'Tin tức thời sự trong nước và quốc tế, chính trị, xã hội', 1),
(N'Kinh tế', N'Tin tức về kinh tế, tài chính, thương mại, đầu tư', 1),
(N'Xã hội', N'Tin tức xã hội, đời sống, giáo dục, y tế', 1),
(N'Thể thao', N'Tin tức thể thao trong nước và quốc tế, bóng đá, Olympic', 1),
(N'Công nghệ', N'Tin tức về công nghệ thông tin, khoa học, đổi mới sáng tạo', 1),
(N'Giải trí', N'Tin tức giải trí, văn hóa, nghệ thuật, điện ảnh', 1),
(N'Du lịch', N'Tin tức du lịch, khám phá, ẩm thực', 1),
(N'Sức khỏe', N'Tin tức về sức khỏe, y học, dinh dưỡng', 1);

-- Thêm news mẫu
INSERT INTO news (title, content, summary, category_id, author_id, published, view_count, is_featured, status) VALUES
-- Tin Thời sự
(N'Chính phủ công bố chính sách mới về phát triển kinh tế số', 
N'Chính phủ vừa ban hành Nghị quyết về phát triển kinh tế số đến năm 2030, với mục tiêu đưa Việt Nam trở thành một trong những nước dẫn đầu về chuyển đổi số trong khu vực. Theo Nghị quyết, Việt Nam sẽ tập trung đầu tư vào hạ tầng số, phát triển nguồn nhân lực công nghệ cao và xây dựng hệ sinh thái khởi nghiệp sáng tạo.',
N'Chính phủ công bố chính sách phát triển kinh tế số với nhiều ưu đãi cho doanh nghiệp công nghệ', 1, 2, 1, 245, 1, 'APPROVED'),

(N'Hội nghị ASEAN thảo luận về hợp tác an ninh khu vực',
N'Hội nghị Bộ trưởng Ngoại giao ASEAN lần thứ 56 đã khai mạc tại Jakarta, Indonesia với sự tham gia của các nước thành viên. Các đại biểu tập trung thảo luận về tình hình an ninh khu vực, đặc biệt là vấn đề Biển Đông và các thách thức an ninh phi truyền thống.',
N'ASEAN thảo luận các vấn đề an ninh khu vực tại hội nghị Bộ trưởng Ngoại giao', 1, 3, 1, 189, 0, 'APPROVED'),

-- Tin Kinh tế
(N'Chỉ số VN-Index vượt mốc 1.200 điểm sau chuỗi tăng mạnh',
N'Thị trường chứng khoán Việt Nam ghi nhận phiên tăng điểm thứ 5 liên tiếp khi VN-Index vượt mốc 1.200 điểm. Các cổ phiếu ngân hàng và bất động sản dẫn dắt thị trường với mức tăng ấn tượng.',
N'VN-Index vượt 1.200 điểm nhờ sự dẫn dắt của nhóm cổ phiếu ngân hàng và bất động sản', 2, 2, 1, 312, 1, 'APPROVED'),

(N'Xuất khẩu nông sản Việt Nam tăng trưởng 15% trong quý I',
N'Tổng kim ngạch xuất khẩu nông sản của Việt Nam trong quý I đạt 12.5 tỷ USD, tăng 15% so với cùng kỳ năm trước. Gạo, cà phê và hạt điều là những mặt hàng xuất khẩu chủ lực.',
N'Xuất khẩu nông sản quý I tăng 15%, gạo và cà phê dẫn đầu', 2, 4, 1, 156, 0, 'APPROVED'),

-- Tin Xã hội
(N'Khai giảng năm học mới với nhiều đổi mới trong chương trình giáo dục',
N'Năm học 2024-2025 chính thức khai giảng trên toàn quốc với nhiều đổi mới quan trọng trong chương trình giáo dục. Chương trình giáo dục phổ thông mới được triển khai toàn diện.',
N'Năm học mới khai giảng với chương trình giáo dục đổi mới và ứng dụng công nghệ', 3, 3, 1, 278, 1, 'APPROVED'),

-- Tin Thể thao
(N'Đội tuyển bóng đá Việt Nam chuẩn bị cho vòng loại World Cup',
N'Đội tuyển bóng đá quốc gia Việt Nam đang tích cực chuẩn bị cho vòng loại World Cup 2026 khu vực châu Á. HLV trưởng đã triệu tập 28 cầu thủ xuất sắc nhất.',
N'Đội tuyển Việt Nam tập trung chuẩn bị cho vòng loại World Cup 2026', 4, 5, 1, 445, 1, 'APPROVED'),

-- Tin Công nghệ
(N'Việt Nam ra mắt nền tảng AI đầu tiên do người Việt phát triển',
N'Công ty công nghệ Việt Nam vừa ra mắt nền tảng trí tuệ nhân tạo đầu tiên được phát triển hoàn toàn bởi đội ngũ kỹ sư Việt Nam. Nền tảng này có khả năng xử lý ngôn ngữ tự nhiên tiếng Việt.',
N'Nền tảng AI Made in Vietnam đầu tiên ra mắt với khả năng xử lý tiếng Việt', 5, 2, 1, 367, 0, 'APPROVED'),

-- Tin Giải trí
(N'Liên hoan phim Việt Nam lần thứ 23 sẽ diễn ra tại Hà Nội',
N'Liên hoan phim Việt Nam lần thứ 23 sẽ được tổ chức tại Hà Nội từ ngày 15-20/11 tới. Sự kiện quy tụ hơn 200 tác phẩm điện ảnh trong và ngoài nước.',
N'Liên hoan phim Việt Nam lần thứ 23 quy tụ 200 tác phẩm điện ảnh', 6, 4, 1, 234, 0, 'APPROVED'),

-- Thêm một số tin nháp
(N'Nghiên cứu mới về biến đổi khí hậu tại Việt Nam', 
N'Nội dung nghiên cứu chi tiết về tác động của biến đổi khí hậu...', 
N'Nghiên cứu mới về tác động biến đổi khí hậu', 3, 2, 0, 0, 0, 'DRAFT'),

(N'Phát triển du lịch bền vững tại các tỉnh miền núi',
N'Các tỉnh miền núi đang xây dựng chiến lược phát triển du lịch bền vững...', 
N'Chiến lược phát triển du lịch bền vững miền núi', 7, 3, 0, 0, 0, 'PENDING');

-- Thêm subscribers mẫu
INSERT INTO subscribers (email, active) VALUES
(N'nguyen.van.a@gmail.com', 1),
(N'tran.thi.b@yahoo.com', 1),
(N'le.hoang.c@hotmail.com', 1),
(N'pham.thi.d@outlook.com', 1),
(N'hoang.van.e@gmail.com', 1);

PRINT 'Dữ liệu demo đã được thêm thành công!';

-- Thống kê
SELECT 
    (SELECT COUNT(*) FROM users WHERE active = 1) as 'Users',
    (SELECT COUNT(*) FROM categories WHERE active = 1) as 'Categories', 
    (SELECT COUNT(*) FROM news WHERE published = 1) as 'Published News',
    (SELECT COUNT(*) FROM news WHERE published = 0) as 'Draft News',
    (SELECT COUNT(*) FROM subscribers WHERE active = 1) as 'Subscribers';