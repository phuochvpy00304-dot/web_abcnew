# URL Mapping - ABC News System

## 📋 Tóm tắt URL và Controller

### 🏠 Trang chủ và Độc giả
| URL | Controller | View | Mô tả |
|-----|------------|------|-------|
| `/` | ReaderHomeController | home.jsp | Trang chủ |
| `/home` | ReaderHomeController | home.jsp | Trang chủ (alias) |
| `/reader/latest` | ReaderController | news-list.jsp | Tin mới nhất |
| `/reader/featured` | ReaderController | news-list.jsp | Tin nổi bật |
| `/reader/popular` | ReaderController | news-list.jsp | Tin xem nhiều |
| `/reader/category?id=X` | ReaderController | news-list.jsp | Tin theo danh mục |
| `/reader/search?q=keyword` | ReaderController | search-results.jsp | Tìm kiếm |
| `/reader/subscribe` | ReaderController | - | Đăng ký newsletter |

### 📰 Chi tiết tin tức
| URL | Controller | View | Mô tả |
|-----|------------|------|-------|
| `/news-detail?id=X` | NewsDetailController | news-detail.jsp | Chi tiết tin tức |

### 🔐 Xác thực
| URL | Controller | View | Mô tả |
|-----|------------|------|-------|
| `/login` | LoginController | login.jsp | Đăng nhập |
| `/logout` | LogoutController | - | Đăng xuất |

### ✍️ Phóng viên
| URL | Controller | View | Mô tả |
|-----|------------|------|-------|
| `/reporter/dashboard` | ReporterDashboardController | dashboard.jsp | Dashboard phóng viên |
| `/reporter/news` | ReporterNewsController | news-list.jsp | Danh sách tin của PV |
| `/reporter/news/create` | ReporterNewsController | news-form.jsp | Tạo tin mới |
| `/reporter/news/edit?id=X` | ReporterNewsController | news-form.jsp | Sửa tin |
| `/reporter/news/delete?id=X` | ReporterNewsController | - | Xóa tin |
| `/reporter/news/submit?id=X` | ReporterNewsController | - | Gửi tin để duyệt |

### 👨‍💼 Admin
| URL | Controller | View | Mô tả |
|-----|------------|------|-------|
| `/admin/dashboard` | AdminDashboardController | dashboard.jsp | Dashboard admin |
| `/admin/news` | AdminNewsController | news-approval.jsp | Tin chờ duyệt |
| `/admin/news/all` | AdminNewsController | news-management.jsp | Tất cả tin |
| `/admin/news/approve?id=X` | AdminNewsController | - | Duyệt tin |
| `/admin/news/reject?id=X` | AdminNewsController | reject-news.jsp | Form từ chối |
| `/admin/news/process-reject` | AdminNewsController | - | Xử lý từ chối |
| `/admin/news/delete?id=X` | AdminNewsController | - | Xóa tin |

## 🔄 Quy trình Navigation

### Độc giả (Reader)
```
Trang chủ (/) 
├── Tin mới (/reader/latest)
├── Tin nổi bật (/reader/featured)  
├── Xem nhiều (/reader/popular)
├── Thể loại (/reader/category?id=X)
├── Tìm kiếm (/reader/search?q=keyword)
├── Chi tiết tin (/news-detail?id=X)
└── Đăng ký newsletter (/reader/subscribe)
```

### Phóng viên (Reporter)
```
Đăng nhập (/login)
└── Dashboard (/reporter/dashboard)
    └── Quản lý tin (/reporter/news)
        ├── Tạo tin (/reporter/news/create)
        ├── Sửa tin (/reporter/news/edit?id=X)
        ├── Xóa tin (/reporter/news/delete?id=X)
        └── Gửi duyệt (/reporter/news/submit?id=X)
```

### Admin
```
Đăng nhập (/login)
└── Dashboard (/admin/dashboard)
    ├── Tin chờ duyệt (/admin/news)
    │   ├── Duyệt (/admin/news/approve?id=X)
    │   └── Từ chối (/admin/news/reject?id=X)
    └── Tất cả tin (/admin/news/all)
        └── Xóa tin (/admin/news/delete?id=X)
```

## ⚠️ Lưu ý quan trọng

### URL Conflicts đã được giải quyết:
- ✅ Xóa ReaderController trùng lặp
- ✅ ReaderHomeController xử lý tất cả URL /reader/*
- ✅ Không có xung đột URL mapping

### Security:
- ✅ Tất cả URL admin/* yêu cầu role ADMIN
- ✅ Tất cả URL reporter/* yêu cầu role REPORTER  
- ✅ URL độc giả không yêu cầu đăng nhập

### UTF-8 Support:
- ✅ CharacterEncodingFilter áp dụng cho tất cả URL (/*) 
- ✅ Tất cả controller set UTF-8 encoding
- ✅ Tất cả JSP có pageEncoding="UTF-8"

## 🧪 Test URLs

### Test cơ bản:
```
http://localhost:8080/assignment_abcnew/
http://localhost:8080/assignment_abcnew/login
http://localhost:8080/assignment_abcnew/reader/latest
http://localhost:8080/assignment_abcnew/reader/featured
http://localhost:8080/assignment_abcnew/reader/popular
```

### Test với tham số:
```
http://localhost:8080/assignment_abcnew/reader/category?id=1
http://localhost:8080/assignment_abcnew/reader/search?q=thời+sự
http://localhost:8080/assignment_abcnew/news-detail?id=1
```

### Test admin/reporter (cần đăng nhập):
```
http://localhost:8080/assignment_abcnew/admin/dashboard
http://localhost:8080/assignment_abcnew/reporter/dashboard
```