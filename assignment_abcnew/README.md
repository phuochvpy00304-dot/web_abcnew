# ABC News - Hệ thống báo tin tức hoàn chỉnh

## 🌟 Tính năng chính

### 👥 Độc giả (Reader)
- **5 Menu chính**: Trang chủ, Tin mới, Tin nổi bật, Thể loại, Xem nhiều nhất
- **Tìm kiếm**: Tìm kiếm tin tức theo từ khóa và danh mục
- **Xem tin tức**: Danh sách và chi tiết tin tức
- **Tăng lượt xem**: Tự động tăng khi load lại bài
- **Đăng ký newsletter**: Nhận tin tức mới qua email

### ✍️ Phóng viên (Reporter)
- **Quản lý bài viết**: Thêm, sửa, xóa bài viết
- **Upload ảnh**: Thêm ảnh minh họa cho bài viết
- **Gửi duyệt**: Gửi bài chờ admin duyệt
- **Trạng thái bài**: Theo dõi trạng thái (Nháp, Chờ duyệt, Đã duyệt, Bị từ chối)

### 👨‍💼 Admin
- **Duyệt bài**: Duyệt hoặc từ chối bài viết
- **Quản lý tin**: Xem tất cả tin tức trong hệ thống
- **Thống kê**: Theo dõi số lượng tin và lượt xem
- **Quản lý danh mục**: Quản lý các danh mục tin tức

## 🚀 Công nghệ sử dụng

- **Backend**: Java Servlet, JSP, JSTL
- **Frontend**: Bootstrap 5, Font Awesome, JavaScript
- **Database**: SQL Server với UTF-8 support
- **Server**: Apache Tomcat 11
- **Encoding**: UTF-8 đầy đủ cho tiếng Việt

## 📋 Yêu cầu hệ thống

- Java 17+
- Apache Tomcat 11
- SQL Server 2019+
- Maven 3.6+

## 🛠️ Cài đặt và chạy

### 1. Chuẩn bị Database
```sql
-- Chạy file SQL để tạo database và dữ liệu mẫu
sqlcmd -S localhost -i database/abcnews_complete.sql
```

### 2. Cấu hình Database Connection
Cập nhật thông tin kết nối trong `DatabaseConnection.java`:
```java
private static final String URL = "jdbc:sqlserver://localhost:1433;databaseName=abcnews_db;encrypt=false";
private static final String USERNAME = "your_username";
private static final String PASSWORD = "your_password";
```

### 3. Build và Deploy
```bash
# Build project
mvn clean compile

# Deploy to Tomcat
# Copy thư mục assignment_abcnew vào webapps của Tomcat
```

### 4. Truy cập ứng dụng
- **Trang chủ**: http://localhost:8080/assignment_abcnew/
- **Đăng nhập**: http://localhost:8080/assignment_abcnew/login

## 👤 Tài khoản mặc định

### Admin
- **Username**: admin
- **Password**: admin123

### Phóng viên
- **Username**: reporter1
- **Password**: reporter123

## 🗺️ Cấu trúc URL

### Độc giả
- `/` - Trang chủ
- `/reader/latest` - Tin mới nhất
- `/reader/featured` - Tin nổi bật  
- `/reader/popular` - Tin xem nhiều nhất
- `/reader/category?id=X` - Tin theo danh mục
- `/reader/search?q=keyword` - Tìm kiếm
- `/news-detail?id=X` - Chi tiết tin tức

### Phóng viên
- `/reporter/dashboard` - Dashboard phóng viên
- `/reporter/news` - Quản lý tin tức
- `/reporter/news/create` - Tạo tin mới
- `/reporter/news/edit?id=X` - Sửa tin
- `/reporter/news/submit?id=X` - Gửi tin để duyệt

### Admin
- `/admin/dashboard` - Dashboard admin
- `/admin/news` - Tin chờ duyệt
- `/admin/news/all` - Tất cả tin tức
- `/admin/news/approve?id=X` - Duyệt tin
- `/admin/news/reject?id=X` - Từ chối tin

## 🔄 Quy trình làm việc

### Phóng viên
1. Đăng nhập với tài khoản phóng viên
2. Tạo bài viết mới (trạng thái: DRAFT)
3. Gửi bài để admin duyệt (trạng thái: PENDING)
4. Nếu bị từ chối, xem lý do và sửa lại
5. Nếu được duyệt, bài sẽ hiển thị cho độc giả

### Admin
1. Đăng nhập với tài khoản admin
2. Xem danh sách tin chờ duyệt
3. Duyệt (APPROVED) hoặc từ chối (REJECTED) với lý do
4. Tin được duyệt sẽ hiển thị cho độc giả

### Độc giả
1. Truy cập trang chủ
2. Duyệt tin theo 5 menu chính
3. Tìm kiếm tin tức
4. Đọc chi tiết tin (tự động tăng lượt xem)
5. Đăng ký nhận tin qua email

## 🎨 Tính năng đặc biệt

### UTF-8 Support
- Hỗ trợ đầy đủ tiếng Việt
- Character encoding filter
- Database collation Vietnamese_CI_AS

### Responsive Design
- Giao diện responsive với Bootstrap 5
- Tương thích mobile và desktop
- Dark mode support (có thể mở rộng)

### SEO Friendly
- URL thân thiện
- Meta tags động
- Structured data ready

## 🔧 Tùy chỉnh

### Thêm danh mục mới
```sql
INSERT INTO categories (category_name, description) 
VALUES (N'Tên danh mục', N'Mô tả danh mục');
```

### Thêm tài khoản mới
```sql
INSERT INTO users (username, password, email, full_name, role) 
VALUES ('username', 'password', 'email@example.com', N'Họ tên', 'REPORTER');
```

## 🐛 Troubleshooting

### Lỗi encoding
- Kiểm tra database collation: Vietnamese_CI_AS
- Đảm bảo CharacterEncodingFilter hoạt động
- Kiểm tra JSP pageEncoding="UTF-8"

### Lỗi kết nối database
- Kiểm tra SQL Server đang chạy
- Kiểm tra connection string
- Kiểm tra username/password

### Lỗi 404
- Kiểm tra URL mapping trong @WebServlet
- Kiểm tra file JSP tồn tại
- Kiểm tra web.xml configuration

## 📞 Hỗ trợ

Nếu gặp vấn đề, vui lòng kiểm tra:
1. Log của Tomcat
2. Database connection
3. File cấu hình
4. Quyền truy cập file

## 📄 License

Dự án này được phát triển cho mục đích học tập và nghiên cứu.

---

**ABC News System v1.0** - Hệ thống báo tin tức hoàn chỉnh với Java Servlet & JSP