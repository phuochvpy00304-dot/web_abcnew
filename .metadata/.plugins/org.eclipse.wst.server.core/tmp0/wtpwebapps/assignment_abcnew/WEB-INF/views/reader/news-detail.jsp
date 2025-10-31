<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

            <jsp:include page="../layout/header.jsp" />

            <div class="container mt-4">
                <div class="row">
                    <div class="col-lg-8">
                        <!-- Breadcrumb -->
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item">
                                    <a href="${pageContext.request.contextPath}/">Trang chủ</a>
                                </li>
                                <li class="breadcrumb-item">
                                    <a href="${pageContext.request.contextPath}/reader/category?id=${news.categoryId}">
                                        ${news.categoryName}
                                    </a>
                                </li>
                                <li class="breadcrumb-item active" aria-current="page">Chi tiết tin</li>
                            </ol>
                        </nav>

                        <!-- Article -->
                        <article class="mb-5">
                            <!-- Title -->
                            <h1 class="mb-3">${news.title}</h1>

                            <!-- Meta info -->
                            <div class="d-flex flex-wrap align-items-center mb-4 text-muted">
                                <span class="me-3">
                                    <i class="fas fa-user"></i> ${news.authorName}
                                </span>
                                <span class="me-3">
                                    <i class="fas fa-calendar"></i>
                                    <fmt:formatDate value="${news.createdAt}" pattern="dd/MM/yyyy HH:mm" />
                                </span>
                                <span class="me-3">
                                    <i class="fas fa-folder"></i> ${news.categoryName}
                                </span>
                                <span class="me-3">
                                    <i class="fas fa-eye"></i> ${news.viewCount} lượt xem
                                </span>
                                <c:if test="${news.featured}">
                                    <span class="badge bg-warning text-dark">
                                        <i class="fas fa-star"></i> Nổi bật
                                    </span>
                                </c:if>
                            </div>

                            <!-- Featured Image -->
                            <c:if test="${not empty news.imageUrl}">
                                <div class="text-center mb-4">
                                    <img src="${news.imageUrl}" class="img-fluid rounded shadow" alt="${news.title}"
                                        style="max-height: 400px; width: 100%; object-fit: cover;">
                                </div>
                            </c:if>

                            <!-- Summary -->
                            <div class="alert alert-info">
                                <h5><i class="fas fa-info-circle"></i> Tóm tắt</h5>
                                <p class="mb-0">${news.summary}</p>
                            </div>

                            <!-- Content -->
                            <div class="article-content">
                                ${news.content}
                            </div>

                            <!-- Social Share -->
                            <div class="mt-4 pt-4 border-top">
                                <h6>Chia sẻ bài viết:</h6>
                                <div class="d-flex gap-2">
                                    <button class="btn btn-primary btn-sm" onclick="shareOnFacebook()">
                                        <i class="fab fa-facebook-f"></i> Facebook
                                    </button>
                                    <button class="btn btn-info btn-sm" onclick="shareOnTwitter()">
                                        <i class="fab fa-twitter"></i> Twitter
                                    </button>
                                    <button class="btn btn-success btn-sm" onclick="copyLink()">
                                        <i class="fas fa-link"></i> Sao chép link
                                    </button>
                                </div>
                            </div>
                        </article>

                        <!-- Related News -->
                        <c:if test="${not empty relatedNews}">
                            <section class="mt-5">
                                <h3 class="mb-4">
                                    <i class="fas fa-newspaper"></i> Tin liên quan
                                </h3>
                                <div class="row">
                                    <c:forEach var="relatedNews" items="${relatedNews}">
                                        <div class="col-md-6 mb-3">
                                            <div class="card h-100">
                                                <div class="row g-0">
                                                    <div class="col-4">
                                                        <c:choose>
                                                            <c:when test="${not empty relatedNews.imageUrl}">
                                                                <img src="${relatedNews.imageUrl}"
                                                                    class="img-fluid rounded-start h-100"
                                                                    alt="${relatedNews.title}"
                                                                    style="object-fit: cover;">
                                                            </c:when>
                                                            <c:otherwise>
                                                                <div
                                                                    class="bg-light h-100 d-flex align-items-center justify-content-center rounded-start">
                                                                    <i class="fas fa-image text-muted"></i>
                                                                </div>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </div>
                                                    <div class="col-8">
                                                        <div class="card-body p-3">
                                                            <h6 class="card-title">
                                                                <a href="${pageContext.request.contextPath}/news-detail?id=${relatedNews.newsId}"
                                                                    class="text-decoration-none text-dark">
                                                                    ${relatedNews.title}
                                                                </a>
                                                            </h6>
                                                            <small class="text-muted">
                                                                <i class="fas fa-eye"></i> ${relatedNews.viewCount} lượt
                                                                xem
                                                            </small>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </section>
                        </c:if>
                    </div>

                    <!-- Sidebar -->
                    <div class="col-lg-4">
                        <!-- Newsletter Signup -->
                        <div class="card mb-4 bg-primary text-white">
                            <div class="card-body text-center">
                                <h5><i class="fas fa-envelope"></i> Nhận tin mới</h5>
                                <p class="small">Đăng ký để nhận những tin tức mới nhất</p>
                                <form action="${pageContext.request.contextPath}/reader/subscribe" method="post">
                                    <div class="input-group">
                                        <input type="email" name="email" class="form-control"
                                            placeholder="Email của bạn..." required>
                                        <button type="submit" class="btn btn-warning">
                                            <i class="fas fa-paper-plane"></i>
                                        </button>
                                    </div>
                                </form>
                            </div>
                        </div>

                        <!-- Popular News -->
                        <div class="card mb-4">
                            <div class="card-header bg-danger text-white">
                                <h6 class="mb-0">
                                    <i class="fas fa-fire"></i> Tin xem nhiều
                                </h6>
                            </div>
                            <div class="card-body">
                                <!-- Có thể load popular news ở đây -->
                                <div class="text-center">
                                    <a href="${pageContext.request.contextPath}/reader/popular"
                                        class="btn btn-outline-danger btn-sm">
                                        Xem tất cả tin xem nhiều
                                    </a>
                                </div>
                            </div>
                        </div>

                        <!-- Categories -->
                        <div class="card mb-4">
                            <div class="card-header bg-success text-white">
                                <h6 class="mb-0">
                                    <i class="fas fa-list"></i> Danh mục
                                </h6>
                            </div>
                            <div class="card-body">
                                <c:forEach var="category" items="${categories}">
                                    <a href="${pageContext.request.contextPath}/reader/category?id=${category.categoryId}"
                                        class="btn btn-outline-success btn-sm mb-2 me-1">
                                        ${category.categoryName}
                                    </a>
                                </c:forEach>
                            </div>
                        </div>

                        <!-- Back to top -->
                        <div class="text-center">
                            <button class="btn btn-outline-secondary" onclick="scrollToTop()">
                                <i class="fas fa-arrow-up"></i> Lên đầu trang
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <script>
                function shareOnFacebook() {
                    const url = encodeURIComponent(window.location.href);
                    const title = encodeURIComponent('${news.title}');
                    window.open(`https://www.facebook.com/sharer/sharer.php?u=${url}`, '_blank', 'width=600,height=400');
                }

                function shareOnTwitter() {
                    const url = encodeURIComponent(window.location.href);
                    const title = encodeURIComponent('${news.title}');
                    window.open(`https://twitter.com/intent/tweet?url=${url}&text=${title}`, '_blank', 'width=600,height=400');
                }

                function copyLink() {
                    navigator.clipboard.writeText(window.location.href).then(function () {
                        alert('Đã sao chép link vào clipboard!');
                    });
                }

                function scrollToTop() {
                    window.scrollTo({ top: 0, behavior: 'smooth' });
                }

                // Auto scroll to top when page loads
                window.addEventListener('load', function () {
                    // Tăng view count đã được xử lý ở server-side
                });
            </script>

            <style>
                .article-content {
                    font-size: 1.1rem;
                    line-height: 1.8;
                }

                .article-content p {
                    margin-bottom: 1.5rem;
                }

                .article-content img {
                    max-width: 100%;
                    height: auto;
                    margin: 1rem 0;
                    border-radius: 8px;
                }
            </style>

            <jsp:include page="../layout/footer.jsp" />