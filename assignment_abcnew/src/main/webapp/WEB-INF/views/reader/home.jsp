<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="../layout/header.jsp" />

<div class="container mt-4">
    <!-- Hero Section - Tin nổi bật -->
    <c:if test="${not empty featuredNews}">
        <div class="row mb-5">
            <div class="col-12">
                <h2 class="mb-4">
                    <i class="fas fa-star text-warning"></i> Tin nổi bật
                </h2>
                <div class="row">
                    <c:forEach var="news" items="${featuredNews}" varStatus="status">
                        <c:if test="${status.index < 3}">
                            <div class="col-md-4 mb-4">
                                <div class="card news-card h-100 shadow-sm">
                                    <div class="position-relative">
                                        <c:choose>
                                            <c:when test="${not empty news.imageUrl}">
                                                <img src="${news.imageUrl}" class="card-img-top news-image" alt="${news.title}">
                                            </c:when>
                                            <c:otherwise>
                                                <div class="card-img-top news-image bg-light d-flex align-items-center justify-content-center">
                                                    <i class="fas fa-image fa-3x text-muted"></i>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                        <span class="featured-badge">
                                            <i class="fas fa-star"></i> Nổi bật
                                        </span>
                                    </div>
                                    <div class="card-body d-flex flex-column">
                                        <h5 class="card-title">
                                            <a href="${pageContext.request.contextPath}/news-detail?id=${news.newsId}" 
                                               class="text-decoration-none text-dark">
                                                ${news.title}
                                            </a>
                                        </h5>
                                        <p class="card-text text-muted">${news.summary}</p>
                                        <div class="mt-auto">
                                            <small class="text-muted">
                                                <i class="fas fa-user"></i> ${news.authorName} |
                                                <i class="fas fa-folder"></i> ${news.categoryName} |
                                                <i class="fas fa-eye"></i> ${news.viewCount} lượt xem
                                            </small>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                    </c:forEach>
                </div>
            </div>
        </div>
    </c:if>

    <div class="row">
        <!-- Tin mới nhất -->
    <!-- Tin mới nhất -->
<div class="col-lg-8">
    <h3 class="mb-4">
        <i class="fas fa-clock text-primary"></i> Tin mới nhất
    </h3>

    <c:choose>
        <c:when test="${not empty allNews}">
            <div class="row">
                <c:forEach var="news" items="${allNews}" varStatus="status">
                    <c:if test="${status.index < 6}">
                        <div class="col-md-6 mb-4">
                            <div class="card news-card h-100">
                                <div class="position-relative">
                                    <c:choose>
                                        <c:when test="${not empty news.imageUrl}">
                                            <img src="${news.imageUrl}" class="card-img-top news-image" alt="${news.title}">
                                        </c:when>
                                        <c:otherwise>
                                            <div class="card-img-top news-image bg-light d-flex align-items-center justify-content-center">
                                                <i class="fas fa-image fa-2x text-muted"></i>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <div class="card-body d-flex flex-column">
                                    <h6 class="card-title">
                                        <a href="${pageContext.request.contextPath}/news-detail?id=${news.newsId}" 
                                           class="text-decoration-none text-dark">${news.title}</a>
                                    </h6>
                                    <p class="card-text text-muted small">${news.summary}</p>
                                    <div class="mt-auto">
                                        <small class="text-muted">
                                            <i class="fas fa-folder"></i> ${news.categoryName} |
                                            <i class="fas fa-eye"></i> ${news.viewCount}
                                        </small>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:if>
                </c:forEach>
            </div>

            <div class="text-center mt-4">
                <a href="${pageContext.request.contextPath}/reader/latest" class="btn btn-primary">
                    <i class="fas fa-arrow-right"></i> Xem tất cả tin mới
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="alert alert-info">
                <i class="fas fa-info-circle"></i> Chưa có tin tức nào được đăng.
            </div>
        </c:otherwise>
    </c:choose>

    <!-- ✅ Tin đã duyệt -->
    <hr class="my-5">
    <h3 class="mb-4">
        <i class="fas fa-check-circle text-success"></i> Tin đã duyệt
    </h3>

    <c:choose>
        <c:when test="${not empty approvedNews}">
            <div class="row">
                <c:forEach var="n" items="${approvedNews}" varStatus="status">
                    <c:if test="${status.index < 6}">
                        <div class="col-md-6 mb-4">
                            <div class="card news-card h-100 shadow-sm">
                                <c:choose>
                                    <c:when test="${not empty n.imageUrl}">
                                        <img src="${n.imageUrl}" class="card-img-top news-image" alt="${n.title}">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="card-img-top bg-light d-flex align-items-center justify-content-center" style="height:200px;">
                                            <i class="fas fa-image fa-2x text-muted"></i>
                                        </div>
                                    </c:otherwise>
                                </c:choose>

                                <div class="card-body d-flex flex-column">
                                    <h6 class="card-title">
                                        <a href="${pageContext.request.contextPath}/reader/news?id=${n.newsId}" 
                                           class="text-decoration-none text-dark">${n.title}</a>
                                    </h6>
                                    <p class="card-text text-muted small">${n.summary}</p>
                                    <div class="mt-auto">
                                        <small class="text-muted">
                                            <i class="fas fa-calendar"></i> Ngày đăng: ${n.formattedCreatedAt}
                                        </small>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:if>
                </c:forEach>
            </div>

            <div class="text-center mt-4">
                <a href="${pageContext.request.contextPath}/reader/approved" class="btn btn-success">
                    <i class="fas fa-arrow-right"></i> Xem tất cả tin đã duyệt
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="alert alert-info">
                <i class="fas fa-info-circle"></i> Hiện chưa có tin nào được duyệt.
            </div>
        </c:otherwise>
    </c:choose>
</div>



        <!-- Sidebar -->
        <div class="col-lg-4">
            <!-- Tin xem nhiều nhất -->
            <div class="card mb-4">
                <div class="card-header bg-danger text-white">
                    <h5 class="mb-0">
                        <i class="fas fa-fire"></i> Tin xem nhiều nhất
                    </h5>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${not empty popularNews}">
                            <c:forEach var="news" items="${popularNews}" varStatus="status">
                                <div class="d-flex mb-3 ${status.last ? '' : 'border-bottom pb-3'}">
                                    <div class="flex-shrink-0 me-3">
                                        <span class="badge bg-danger rounded-pill">${status.index + 1}</span>
                                    </div>
                                    <div class="flex-grow-1">
                                        <h6 class="mb-1">
                                            <a href="${pageContext.request.contextPath}/news-detail?id=${news.newsId}" 
                                               class="text-decoration-none text-dark">
                                                ${news.title}
                                            </a>
                                        </h6>
                                        <small class="text-muted view-count">
                                            <i class="fas fa-eye"></i> ${news.viewCount} lượt xem
                                        </small>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <p class="text-muted mb-0">Chưa có dữ liệu</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- Danh mục -->
            <div class="card mb-4">
                <div class="card-header bg-success text-white">
                    <h5 class="mb-0">
                        <i class="fas fa-list"></i> Danh mục tin tức
                    </h5>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${not empty categories}">
                            <c:forEach var="category" items="${categories}">
                                <a href="${pageContext.request.contextPath}/reader/category?id=${category.categoryId}" 
                                   class="btn btn-outline-success btn-sm mb-2 me-2">
                                    ${category.categoryName}
                                </a>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <p class="text-muted mb-0">Chưa có danh mục nào</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Newsletter Section -->
<section class="newsletter-section mt-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8 text-center">
                <h3 class="mb-3">
                    <i class="fas fa-envelope"></i> Đăng ký nhận tin tức mới
                </h3>
                <p class="mb-4">Nhận những tin tức mới nhất và quan trọng nhất qua email của bạn</p>
                
                <form action="${pageContext.request.contextPath}/reader/subscribe" method="post" class="row g-3 justify-content-center">
                    <div class="col-md-6">
                        <input type="email" name="email" class="form-control form-control-lg" 
                               placeholder="Nhập email của bạn..." required>
                    </div>
                    <div class="col-md-3">
                        <button type="submit" class="btn btn-warning btn-lg w-100">
                            <i class="fas fa-paper-plane"></i> Đăng ký
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</section>

<jsp:include page="../layout/footer.jsp" />
