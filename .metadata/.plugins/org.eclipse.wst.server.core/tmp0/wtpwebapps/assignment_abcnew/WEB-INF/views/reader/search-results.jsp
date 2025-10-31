<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<jsp:include page="../layout/header.jsp" />

<div class="container mt-4">
    <div class="row">
        <div class="col-12">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item">
                        <a href="${pageContext.request.contextPath}/">Trang chủ</a>
                    </li>
                    <li class="breadcrumb-item active" aria-current="page">Kết quả tìm kiếm</li>
                </ol>
            </nav>
            
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>
                    <i class="fas fa-search text-primary"></i> 
                    Kết quả tìm kiếm: "${searchKeyword}"
                </h2>
                <span class="badge bg-info fs-6">
                    ${fn:length(newsList)} kết quả
                </span>
            </div>
        </div>
    </div>

    <div class="row">
        <div class="col-lg-9">
            <c:choose>
                <c:when test="${not empty newsList}">
                    <!-- Search Results -->
                    <div class="row">
                        <c:forEach var="news" items="${newsList}">
                            <div class="col-12 mb-4">
                                <div class="card">
                                    <div class="row g-0">
                                        <div class="col-md-3">
                                            <c:choose>
                                                <c:when test="${not empty news.imageUrl}">
                                                    <img src="${news.imageUrl}" 
                                                         class="img-fluid rounded-start h-100" 
                                                         alt="${news.title}"
                                                         style="object-fit: cover; min-height: 200px;">
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="bg-light h-100 d-flex align-items-center justify-content-center rounded-start" 
                                                         style="min-height: 200px;">
                                                        <i class="fas fa-image fa-3x text-muted"></i>
                                                    </div>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div class="col-md-9">
                                            <div class="card-body">
                                                <div class="d-flex justify-content-between align-items-start mb-2">
                                                    <h5 class="card-title">
                                                        <a href="${pageContext.request.contextPath}/news-detail?id=${news.newsId}" 
                                                           class="text-decoration-none text-dark">
                                                            ${news.title}
                                                        </a>
                                                    </h5>
                                                    <c:if test="${news.featured}">
                                                        <span class="badge bg-warning text-dark">
                                                            <i class="fas fa-star"></i> Nổi bật
                                                        </span>
                                                    </c:if>
                                                </div>
                                                
                                                <p class="card-text text-muted">${news.summary}</p>
                                                
                                                <div class="d-flex justify-content-between align-items-center">
                                                    <div class="text-muted small">
                                                        <i class="fas fa-user"></i> ${news.authorName} |
                                                        <i class="fas fa-folder"></i> ${news.categoryName} |
                                                        <i class="fas fa-calendar"></i> 
                                                        <fmt:formatDate value="${news.createdAt}" pattern="dd/MM/yyyy" />
                                                    </div>
                                                    <div class="text-muted small">
                                                        <i class="fas fa-eye"></i> ${news.viewCount} lượt xem
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                    
                    <!-- Pagination placeholder -->
                    <c:if test="${fn:length(newsList) >= 10}">
                        <nav aria-label="Search results pagination">
                            <ul class="pagination justify-content-center">
                                <li class="page-item disabled">
                                    <span class="page-link">Trước</span>
                                </li>
                                <li class="page-item active">
                                    <span class="page-link">1</span>
                                </li>
                                <li class="page-item">
                                    <a class="page-link" href="#">2</a>
                                </li>
                                <li class="page-item">
                                    <a class="page-link" href="#">3</a>
                                </li>
                                <li class="page-item">
                                    <a class="page-link" href="#">Sau</a>
                                </li>
                            </ul>
                        </nav>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <!-- No Results -->
                    <div class="text-center py-5">
                        <i class="fas fa-search fa-4x text-muted mb-3"></i>
                        <h4 class="text-muted">Không tìm thấy kết quả nào</h4>
                        <p class="text-muted">
                            Không có tin tức nào phù hợp với từ khóa "<strong>${searchKeyword}</strong>"
                        </p>
                        
                        <div class="mt-4">
                            <h6>Gợi ý:</h6>
                            <ul class="list-unstyled text-muted">
                                <li>• Kiểm tra lại chính tả từ khóa</li>
                                <li>• Thử sử dụng từ khóa khác</li>
                                <li>• Sử dụng từ khóa ngắn gọn hơn</li>
                                <li>• Tìm kiếm theo danh mục</li>
                            </ul>
                        </div>
                        
                        <div class="mt-4">
                            <a href="${pageContext.request.contextPath}/" class="btn btn-primary me-2">
                                <i class="fas fa-home"></i> Về trang chủ
                            </a>
                            <a href="${pageContext.request.contextPath}/reader/latest" class="btn btn-outline-primary">
                                <i class="fas fa-clock"></i> Xem tin mới nhất
                            </a>
                        </div>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Sidebar -->
        <div class="col-lg-3">
            <!-- Search Form -->
            <div class="card mb-4">
                <div class="card-header bg-primary text-white">
                    <h6 class="mb-0">
                        <i class="fas fa-search"></i> Tìm kiếm mới
                    </h6>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/reader/search" method="get">
                        <div class="mb-3">
                            <input type="text" name="q" class="form-control" 
                                   placeholder="Nhập từ khóa..." value="${searchKeyword}">
                        </div>
                        <div class="mb-3">
                            <select name="category" class="form-select">
                                <option value="">Tất cả danh mục</option>
                                <c:forEach var="category" items="${categories}">
                                    <option value="${category.categoryId}">
                                        ${category.categoryName}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-primary w-100">
                            <i class="fas fa-search"></i> Tìm kiếm
                        </button>
                    </form>
                </div>
            </div>

            <!-- Popular Searches -->
            <div class="card mb-4">
                <div class="card-header bg-warning text-dark">
                    <h6 class="mb-0">
                        <i class="fas fa-fire"></i> Từ khóa phổ biến
                    </h6>
                </div>
                <div class="card-body">
                    <div class="d-flex flex-wrap gap-2">
                        <a href="${pageContext.request.contextPath}/reader/search?q=thời sự" 
                           class="btn btn-outline-secondary btn-sm">thời sự</a>
                        <a href="${pageContext.request.contextPath}/reader/search?q=bóng đá" 
                           class="btn btn-outline-secondary btn-sm">bóng đá</a>
                        <a href="${pageContext.request.contextPath}/reader/search?q=kinh tế" 
                           class="btn btn-outline-secondary btn-sm">kinh tế</a>
                        <a href="${pageContext.request.contextPath}/reader/search?q=công nghệ" 
                           class="btn btn-outline-secondary btn-sm">công nghệ</a>
                        <a href="${pageContext.request.contextPath}/reader/search?q=sức khỏe" 
                           class="btn btn-outline-secondary btn-sm">sức khỏe</a>
                    </div>
                </div>
            </div>

            <!-- Categories -->
            <div class="card mb-4">
                <div class="card-header bg-success text-white">
                    <h6 class="mb-0">
                        <i class="fas fa-list"></i> Tìm theo danh mục
                    </h6>
                </div>
                <div class="card-body">
                    <div class="list-group list-group-flush">
                        <c:forEach var="category" items="${categories}">
                            <a href="${pageContext.request.contextPath}/reader/category?id=${category.categoryId}" 
                               class="list-group-item list-group-item-action">
                                ${category.categoryName}
                            </a>
                        </c:forEach>
                    </div>
                </div>
            </div>

            <!-- Quick Links -->
            <div class="card">
                <div class="card-header bg-info text-white">
                    <h6 class="mb-0">
                        <i class="fas fa-bolt"></i> Liên kết nhanh
                    </h6>
                </div>
                <div class="card-body">
                    <div class="d-grid gap-2">
                        <a href="${pageContext.request.contextPath}/reader/latest" 
                           class="btn btn-outline-primary btn-sm">
                            <i class="fas fa-clock"></i> Tin mới nhất
                        </a>
                        <a href="${pageContext.request.contextPath}/reader/featured" 
                           class="btn btn-outline-warning btn-sm">
                            <i class="fas fa-star"></i> Tin nổi bật
                        </a>
                        <a href="${pageContext.request.contextPath}/reader/popular" 
                           class="btn btn-outline-danger btn-sm">
                            <i class="fas fa-fire"></i> Xem nhiều nhất
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../layout/footer.jsp" />