-- =====================================================
-- ABC NEWS DATABASE - SQL SERVER (FINAL VERSION)
-- Phiên bản cuối cùng, an toàn, có thể chạy nhiều lần
-- =====================================================

-- Sử dụng database master để thực hiện các thao tác database-level
USE master;
GO

-- Xóa database nếu đã tồn tại (an toàn)
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'abcnews_db')
BEGIN
    -- Đóng tất cả kết nối đến database
    ALTER DATABASE abcnews_db SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    -- Xóa database
    DROP DATABASE abcnews_db;
    PRINT 'Database cũ đã được xóa.';
END
GO

-- Tạo database mới
CREATE DATABASE abcnews_db;
PRINT 'Database mới đã được tạo.';
GO

-- Chuyển sang database mới
USE abcnews_db;
GO

-- =====================================================
-- TẠO CÁC BẢNG
-- =====================================================

PRINT 'Đang tạo các bảng...';

-- Bảng users (người dùng: admin và phóng viên)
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

PRINT 'Bảng users đã được tạo.';
GO

-- Bảng categories (danh mục tin)
CREATE TABLE categories (
    category_id INT IDENTITY(1,1) PRIMARY KEY,
    category_name NVARCHAR(100) NOT NULL,
    description NVARCHAR(MAX),
    created_at DATETIME2 DEFAULT GETDATE(),
    active BIT DEFAULT 1
);

PRINT 'Bảng categories đã được tạo.';
GO

-- Bảng news (tin tức)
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

PRINT 'Bảng news đã được tạo.';
GO

-- Bảng subscribers (người đăng ký nhận tin)
CREATE TABLE subscribers (
    subscriber_id INT IDENTITY(1,1) PRIMARY KEY,
    email NVARCHAR(100) UNIQUE NOT NULL,
    subscribed_at DATETIME2 DEFAULT GETDATE(),
    active BIT DEFAULT 1
);

PRINT 'Bảng subscribers đã được tạo.';
GO

-- =====================================================
-- TẠO INDEXES
-- =====================================================

PRINT 'Đang tạo indexes...';

-- Indexes cho bảng users
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_active ON users(active);

-- Indexes cho bảng categories
CREATE INDEX idx_categories_name ON categories(category_name);
CREATE INDEX idx_categories_active ON categories(active);

-- Indexes cho bảng news
CREATE INDEX idx_news_category ON news(category_id);
CREATE INDEX idx_news_author ON news(author_id);
CREATE INDEX idx_news_published ON news(published);
CREATE INDEX idx_news_created_at ON news(created_at);
CREATE INDEX idx_news_view_count ON news(view_count);

-- Indexes cho bảng subscribers
CREATE INDEX idx_subscribers_email ON subscribers(email);
CREATE INDEX idx_subscribers_active ON subscribers(active);
CREATE INDEX idx_subscribers_subscribed_at ON subscribers(subscribed_at);

PRINT 'Indexes đã được tạo.';
GO

-- =====================================================
-- THÊM DỮ LIỆU MẪU
-- =====================================================

PRINT 'Đang thêm dữ liệu mẫu...';

-- Thêm users (người dùng)
INSERT INTO users (username, password, email, full_name, role, active) VALUES
(N'admin', N'admin123', N'admin@abcnews.com', N'Quản trị viên ABC News', N'ADMIN', 1),
(N'reporter1', N'reporter123', N'reporter1@abcnews.com', N'Nguyễn Văn Minh', N'REPORTER', 1),
(N'reporter2', N'reporter123', N'reporter2@abcnews.com', N'Trần Thị Hương', N'REPORTER', 1),
(N'reporter3', N'reporter123', N'reporter3@abcnews.com', N'Lê Hoàng Nam', N'REPORTER', 1),
(N'reporter4', N'reporter123', N'reporter4@abcnews.com', N'Phạm Thị Lan', N'REPORTER', 1);

PRINT 'Đã thêm ' + CAST(@@ROWCOUNT AS NVARCHAR(10)) + ' users.';
GO

-- Thêm categories (danh mục tin)
INSERT INTO categories (category_name, description, active) VALUES
(N'Thời sự', N'Tin tức thời sự trong nước và quốc tế, chính trị, xã hội', 1),
(N'Kinh tế', N'Tin tức về kinh tế, tài chính, thương mại, đầu tư', 1),
(N'Xã hội', N'Tin tức xã hội, đời sống, giáo dục, y tế', 1),
(N'Thể thao', N'Tin tức thể thao trong nước và quốc tế, bóng đá, Olympic', 1),
(N'Công nghệ', N'Tin tức về công nghệ thông tin, khoa học, đổi mới sáng tạo', 1),
(N'Giải trí', N'Tin tức giải trí, văn hóa, nghệ thuật, điện ảnh', 1),
(N'Du lịch', N'Tin tức du lịch, khám phá, ẩm thực', 1),
(N'Sức khỏe', N'Tin tức về sức khỏe, y học, dinh dưỡng', 1);

PRINT 'Đã thêm ' + CAST(@@ROWCOUNT AS NVARCHAR(10)) + ' categories.';
GO

-- Thêm news mẫu (tin tức) - Đầy đủ cho tất cả danh mục
INSERT INTO news (title, content, summary, image_url, category_id, author_id, published, view_count, is_featured, status) VALUES

-- ===== TIN THỜI SỰ (Category 1) =====
(N'Chính phủ công bố chính sách mới về phát triển kinh tế số', 
N'Chính phủ vừa ban hành Nghị quyết về phát triển kinh tế số đến năm 2030, với mục tiêu đưa Việt Nam trở thành một trong những nước dẫn đầu về chuyển đổi số trong khu vực. Theo Nghị quyết, Việt Nam sẽ tập trung đầu tư vào hạ tầng số, phát triển nguồn nhân lực công nghệ cao và xây dựng hệ sinh thái khởi nghiệp sáng tạo. Chính sách này bao gồm nhiều ưu đãi thuế cho các doanh nghiệp công nghệ, hỗ trợ đào tạo nhân lực và phát triển hạ tầng số.',
N'Chính phủ công bố chính sách phát triển kinh tế số với nhiều ưu đãi cho doanh nghiệp công nghệ', 
N'https://via.placeholder.com/400x300?text=Kinh+Te+So', 1, 2, 1, 245, 1, 'APPROVED'),

(N'Hội nghị ASEAN thảo luận về hợp tác an ninh khu vực',
N'Hội nghị Bộ trưởng Ngoại giao ASEAN lần thứ 56 đã khai mạc tại Jakarta, Indonesia với sự tham gia của các nước thành viên. Các đại biểu tập trung thảo luận về tình hình an ninh khu vực, đặc biệt là vấn đề Biển Đông và các thách thức an ninh phi truyền thống. Việt Nam đóng vai trò tích cực trong việc thúc đẩy hợp tác và duy trì hòa bình ổn định trong khu vực.',
N'ASEAN thảo luận các vấn đề an ninh khu vực tại hội nghị Bộ trưởng Ngoại giao', 
N'https://via.placeholder.com/400x300?text=ASEAN', 1, 3, 1, 189, 0, 'APPROVED'),

(N'Quốc hội thông qua luật mới về bảo vệ môi trường',
N'Quốc hội đã chính thức thông qua Luật Bảo vệ môi trường sửa đổi với nhiều quy định mới nhằm tăng cường bảo vệ môi trường và phát triển bền vững. Luật có hiệu lực từ đầu năm 2025.',
N'Quốc hội thông qua luật mới tăng cường bảo vệ môi trường', 
N'https://via.placeholder.com/400x300?text=Moi+Truong', 1, 4, 1, 156, 0, 'APPROVED'),

-- ===== TIN KINH TẾ (Category 2) =====
(N'Chỉ số VN-Index vượt mốc 1.200 điểm sau chuỗi tăng mạnh',
N'Thị trường chứng khoán Việt Nam ghi nhận phiên tăng điểm thứ 5 liên tiếp khi VN-Index vượt mốc 1.200 điểm. Các cổ phiếu ngân hàng và bất động sản dẫn dắt thị trường với mức tăng ấn tượng. Khối lượng giao dịch đạt mức cao kỷ lục, cho thấy sự quan tâm mạnh mẽ của nhà đầu tư.',
N'VN-Index vượt 1.200 điểm nhờ sự dẫn dắt của nhóm cổ phiếu ngân hàng và bất động sản', 
N'https://via.placeholder.com/400x300?text=Chung+Khoan', 2, 2, 1, 312, 1, 'APPROVED'),

(N'Xuất khẩu nông sản Việt Nam tăng trưởng 15% trong quý I',
N'Tổng kim ngạch xuất khẩu nông sản của Việt Nam trong quý I đạt 12.5 tỷ USD, tăng 15% so với cùng kỳ năm trước. Gạo, cà phê và hạt điều là những mặt hàng xuất khẩu chủ lực. Thị trường xuất khẩu chính vẫn là Trung Quốc, EU và Mỹ.',
N'Xuất khẩu nông sản quý I tăng 15%, gạo và cà phê dẫn đầu', 
N'https://via.placeholder.com/400x300?text=Nong+San', 2, 4, 1, 156, 0, 'APPROVED'),

(N'FDI vào Việt Nam đạt kỷ lục trong 9 tháng đầu năm',
N'Thu hút đầu tư nước ngoài (FDI) vào Việt Nam trong 9 tháng đầu năm đạt 20.3 tỷ USD, tăng 8.5% so với cùng kỳ năm trước. Các dự án công nghệ cao và năng lượng tái tạo được ưu tiên.',
N'FDI vào Việt Nam đạt kỷ lục 20.3 tỷ USD trong 9 tháng', 
N'https://via.placeholder.com/400x300?text=FDI', 2, 5, 1, 198, 0, 'APPROVED'),

-- ===== TIN XÃ HỘI (Category 3) =====
(N'Khai giảng năm học mới với nhiều đổi mới trong chương trình giáo dục',
N'Năm học 2024-2025 chính thức khai giảng trên toàn quốc với nhiều đổi mới quan trọng trong chương trình giáo dục. Chương trình giáo dục phổ thông mới được triển khai toàn diện, tập trung phát triển năng lực và phẩm chất học sinh. Các trường học cũng tăng cường ứng dụng công nghệ thông tin trong giảng dạy.',
N'Năm học mới khai giảng với chương trình giáo dục đổi mới và ứng dụng công nghệ', 
N'https://via.placeholder.com/400x300?text=Giao+Duc', 3, 3, 1, 278, 0, 'APPROVED'),

(N'Chương trình y tế cơ sở được mở rộng ra toàn quốc',
N'Bộ Y tế công bố mở rộng chương trình y tế cơ sở ra toàn quốc, nhằm nâng cao chất lượng khám chữa bệnh tại tuyến xã, phường. Chương trình bao gồm đào tạo nhân lực y tế và trang bị thiết bị y tế hiện đại.',
N'Chương trình y tế cơ sở mở rộng toàn quốc, nâng cao chất lượng khám chữa bệnh', 
N'https://via.placeholder.com/400x300?text=Y+Te', 3, 2, 1, 167, 0, 'APPROVED'),

-- ===== TIN THỂ THAO (Category 4) =====
(N'Đội tuyển bóng đá Việt Nam chuẩn bị cho vòng loại World Cup',
N'Đội tuyển bóng đá quốc gia Việt Nam đang tích cực chuẩn bị cho vòng loại World Cup 2026 khu vực châu Á. HLV trưởng đã triệu tập 28 cầu thủ xuất sắc nhất từ các câu lạc bộ trong nước và nước ngoài. Đội tuyển sẽ có 2 trận giao hữu quan trọng trước khi bước vào vòng loại chính thức.',
N'Đội tuyển Việt Nam tập trung chuẩn bị cho vòng loại World Cup 2026', 
N'https://via.placeholder.com/400x300?text=Bong+Da', 4, 5, 1, 445, 1, 'APPROVED'),

(N'SEA Games 33 sẽ diễn ra tại Thái Lan vào năm 2025',
N'Liên đoàn Thể thao Đông Nam Á (SEAGF) chính thức công bố SEA Games 33 sẽ được tổ chức tại Thái Lan từ ngày 9-20/12/2025. Việt Nam đặt mục tiêu giành vị trí thứ 2 toàn đoàn.',
N'SEA Games 33 tại Thái Lan, Việt Nam đặt mục tiêu top 2', 
N'https://via.placeholder.com/400x300?text=SEA+Games', 4, 3, 1, 234, 0, 'APPROVED'),

-- ===== TIN CÔNG NGHỆ (Category 5) =====
(N'Việt Nam ra mắt nền tảng AI đầu tiên do người Việt phát triển',
N'Công ty công nghệ Việt Nam vừa ra mắt nền tảng trí tuệ nhân tạo đầu tiên được phát triển hoàn toàn bởi đội ngũ kỹ sư Việt Nam. Nền tảng này có khả năng xử lý ngôn ngữ tự nhiên tiếng Việt với độ chính xác cao, hỗ trợ các ứng dụng chatbot, dịch thuật và phân tích văn bản.',
N'Nền tảng AI Made in Vietnam đầu tiên ra mắt với khả năng xử lý tiếng Việt', 
N'https://via.placeholder.com/400x300?text=AI+Vietnam', 5, 2, 1, 367, 1, 'APPROVED'),

(N'5G chính thức được triển khai thương mại tại Việt Nam',
N'Các nhà mạng lớn tại Việt Nam đã chính thức triển khai dịch vụ 5G thương mại tại các thành phố lớn. Công nghệ 5G hứa hẹn mang lại tốc độ internet nhanh gấp 10 lần so với 4G.',
N'5G chính thức triển khai thương mại, tốc độ nhanh gấp 10 lần 4G', 
N'https://via.placeholder.com/400x300?text=5G', 5, 4, 1, 289, 0, 'APPROVED'),

-- ===== TIN GIẢI TRÍ (Category 6) =====
(N'Liên hoan phim Việt Nam lần thứ 23 sẽ diễn ra tại Hà Nội',
N'Liên hoan phim Việt Nam lần thứ 23 sẽ được tổ chức tại Hà Nội từ ngày 15-20/11 tới. Sự kiện quy tụ hơn 200 tác phẩm điện ảnh trong và ngoài nước, với sự tham gia của nhiều nghệ sĩ nổi tiếng. Đây là cơ hội để điện ảnh Việt Nam giao lưu và học hỏi kinh nghiệm quốc tế.',
N'Liên hoan phim Việt Nam lần thứ 23 quy tụ 200 tác phẩm điện ảnh', 
N'https://via.placeholder.com/400x300?text=Lien+Hoan+Phim', 6, 4, 1, 234, 0, 'APPROVED'),

(N'Ca sĩ Việt Nam giành giải thưởng âm nhạc quốc tế',
N'Ca sĩ Việt Nam vừa giành giải "Nghệ sĩ châu Á xuất sắc nhất" tại lễ trao giải âm nhạc quốc tế MAMA 2024. Đây là lần đầu tiên một nghệ sĩ Việt Nam đạt được thành tích này.',
N'Ca sĩ Việt Nam giành giải "Nghệ sĩ châu Á xuất sắc" tại MAMA 2024', 
N'https://via.placeholder.com/400x300?text=Am+Nhac', 6, 5, 1, 456, 0, 'APPROVED'),

-- ===== TIN DU LỊCH (Category 7) =====
(N'Việt Nam đón 12 triệu lượt khách quốc tế trong năm 2024',
N'Tổng cục Du lịch công bố Việt Nam đã đón 12 triệu lượt khách quốc tế trong năm 2024, vượt 20% so với kế hoạch đề ra. Các điểm đến như Hạ Long, Hội An, Phú Quốc tiếp tục là những điểm đến hấp dẫn nhất.',
N'Việt Nam đón 12 triệu khách quốc tế, vượt 20% kế hoạch năm 2024', 
N'https://via.placeholder.com/400x300?text=Du+Lich', 7, 3, 1, 345, 0, 'APPROVED'),

(N'Phú Quốc được vinh danh "Đảo đẹp nhất châu Á" năm 2024',
N'Tạp chí du lịch uy tín Travel + Leisure vừa vinh danh Phú Quốc là "Đảo đẹp nhất châu Á" năm 2024. Phú Quốc được đánh giá cao về cảnh quan thiên nhiên, dịch vụ du lịch và ẩm thực.',
N'Phú Quốc vinh danh "Đảo đẹp nhất châu Á" bởi Travel + Leisure', 
N'https://via.placeholder.com/400x300?text=Phu+Quoc', 7, 2, 1, 567, 1, 'APPROVED'),

-- ===== TIN SỨC KHỎE (Category 8) =====
(N'Việt Nam thành công trong việc sản xuất vaccine COVID-19 thế hệ mới',
N'Viện Vắc xin và Sinh phẩm y tế Việt Nam đã thành công trong việc nghiên cứu và sản xuất vaccine COVID-19 thế hệ mới, có hiệu quả cao với các biến thể mới của virus. Vaccine dự kiến được phê duyệt lưu hành vào đầu năm 2025.',
N'Việt Nam thành công sản xuất vaccine COVID-19 thế hệ mới hiệu quả cao', 
N'https://via.placeholder.com/400x300?text=Vaccine', 8, 2, 1, 423, 0, 'APPROVED'),

(N'Chương trình khám sức khỏe miễn phí cho trẻ em vùng cao',
N'Bộ Y tế phối hợp với các tổ chức từ thiện triển khai chương trình khám sức khỏe miễn phí cho trẻ em tại các vùng cao, vùng sâu, vùng xa. Chương trình dự kiến khám cho 50.000 trẻ em trong năm 2024.',
N'Khám sức khỏe miễn phí cho 50.000 trẻ em vùng cao năm 2024', 
N'https://via.placeholder.com/400x300?text=Suc+Khoe', 8, 4, 1, 178, 0, 'APPROVED'),

-- ===== TIN NHÁP (DRAFT) =====
(N'Nghiên cứu mới về biến đổi khí hậu tại Việt Nam', 
N'Viện Khoa học Khí tượng Thủy văn và Biến đổi khí hậu vừa công bố nghiên cứu mới về tác động của biến đổi khí hậu đến Việt Nam. Nghiên cứu chỉ ra rằng mực nước biển dâng và nhiệt độ tăng sẽ ảnh hưởng nghiêm trọng đến đồng bằng sông Cửu Long.', 
N'Nghiên cứu mới về tác động nghiêm trọng của biến đổi khí hậu đến Việt Nam', 
N'https://via.placeholder.com/400x300?text=Khi+Hau', 3, 2, 0, 0, 0, 'DRAFT'),

(N'Phát triển du lịch sinh thái tại các vườn quốc gia',
N'Tổng cục Lâm nghiệp đang xây dựng kế hoạch phát triển du lịch sinh thái bền vững tại 30 vườn quốc gia trên toàn quốc. Mục tiêu là tạo ra nguồn thu nhập cho cộng đồng địa phương đồng thời bảo vệ môi trường.', 
N'Kế hoạch phát triển du lịch sinh thái bền vững tại 30 vườn quốc gia', 
N'https://via.placeholder.com/400x300?text=Sinh+Thai', 7, 3, 0, 0, 0, 'DRAFT');

PRINT 'Đã thêm ' + CAST(@@ROWCOUNT AS NVARCHAR(10)) + ' tin tức.';
GO

-- Thêm subscribers mẫu
INSERT INTO subscribers (email, active) VALUES
(N'nguyen.van.a@gmail.com', 1),
(N'tran.thi.b@yahoo.com', 1),
(N'le.hoang.c@hotmail.com', 1),
(N'pham.thi.d@outlook.com', 1),
(N'hoang.van.e@gmail.com', 1),
(N'vo.thi.f@yahoo.com', 1),
(N'dang.van.g@gmail.com', 1),
(N'bui.thi.h@hotmail.com', 1),
(N'do.van.i@outlook.com', 1),
(N'ngo.thi.j@gmail.com', 1);

PRINT 'Đã thêm ' + CAST(@@ROWCOUNT AS NVARCHAR(10)) + ' subscribers.';
GO

-- =====================================================
-- THỐNG KÊ DỮ LIỆU
-- =====================================================

PRINT '';
PRINT '=====================================================';
PRINT 'ABC NEWS DATABASE - THỐNG KÊ HOÀN THÀNH';
PRINT '=====================================================';

DECLARE @totalUsers INT, @totalCategories INT, @totalNews INT, @publishedNews INT, @draftNews INT, @totalSubscribers INT;

SELECT @totalUsers = COUNT(*) FROM users WHERE active = 1;
SELECT @totalCategories = COUNT(*) FROM categories WHERE active = 1;
SELECT @totalNews = COUNT(*) FROM news;
SELECT @publishedNews = COUNT(*) FROM news WHERE published = 1;
SELECT @draftNews = COUNT(*) FROM news WHERE published = 0;
SELECT @totalSubscribers = COUNT(*) FROM subscribers WHERE active = 1;

PRINT 'Tổng số người dùng: ' + CAST(@totalUsers AS NVARCHAR(10));
PRINT 'Tổng số danh mục: ' + CAST(@totalCategories AS NVARCHAR(10));
PRINT 'Tổng số tin tức: ' + CAST(@totalNews AS NVARCHAR(10));
PRINT 'Tin đã đăng: ' + CAST(@publishedNews AS NVARCHAR(10));
PRINT 'Tin nháp: ' + CAST(@draftNews AS NVARCHAR(10));
PRINT 'Người đăng ký: ' + CAST(@totalSubscribers AS NVARCHAR(10));

PRINT '';
PRINT '📋 TÀI KHOẢN DEMO:';
PRINT 'Admin: admin/admin123';
PRINT 'Reporter: reporter1/reporter123, reporter2/reporter123, ...';

PRINT '';
PRINT '✅ CÀI ĐẶT HOÀN TẤT! Database ABC News đã sẵn sàng sử dụng.';
PRINT '🚀 Bạn có thể bắt đầu chạy ứng dụng Java ngay bây giờ!';

-- Hiển thị danh sách tin tức đã đăng
SELECT 
    n.title as 'Tiêu đề',
    c.category_name as 'Danh mục',
    u.full_name as 'Tác giả',
    n.view_count as 'Lượt xem',
    FORMAT(n.created_at, 'dd/MM/yyyy HH:mm') as 'Ngày tạo'
FROM news n
INNER JOIN categories c ON n.category_id = c.category_id
INNER JOIN users u ON n.author_id = u.user_id
WHERE n.published = 1
ORDER BY n.created_at DESC;

GO