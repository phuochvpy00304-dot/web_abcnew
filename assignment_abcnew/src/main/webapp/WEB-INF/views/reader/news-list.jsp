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
                    <li class="breadcrumb-item active" aria-current="page">
                        <c:choose>
                            <c:when test="${currentMenu == 'latest'}">Tin mới nhất</c:when>
                            <c:when test="${currentMenu == 'featured'}">Tin nổi bật</c:when>
                            <c:when test="${currentMenu == 'popular'}">Tin xem nhiều nhất</c:when>
                            <c:when test="${currentMenu == 'category'}">Danh mục</c:when>
                            <c:otherwise>Danh sách tin tức</c:otherwise>
                        </c:choose>
                    </li>
                </ol>
            </nav>
            
            <h2 class="mb-4">
                <c:choose>
                    <c:when test="${currentMenu == 'latest'}">
                        <i class="fas fa-clock text-primary"></i> Tin mới nhất
                    </c:when>
                    <c:when test="${currentMenu == 'featured'}">
                        <i class="fas fa-star text-warning"></i> Tin nổi bật
                    </c:when>
                    <c:when test="${currentMenu == 'popular'}">
                        <i class="fas fa-fire text-danger"></i> Tin xem nhiều nhất
                    </c:when>
                    <c:when test="${currentMenu == 'category'}">
                        <i class="fas fa-list text-success"></i> ${pageTitle}
                    </c:when>
                    <c:otherwise>
                        <i class="fas fa-newspaper"></i> Danh sách tin tức
                    </c:otherwise>
                </c:choose>
            </h2>
        </div>
    </div>

    <div class="row">
        <div class="col-lg-9">
            <c:choose>
                <c:when test="${not empty newsList}">
                    <div class="row">
                        <c:forEach var="news" items="${newsList}">
                            <div class="col-md-6 col-lg-4 mb-4">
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
                                        <c:if test="${news.featured}">
                                            <span class="featured-badge">
                                                <i class="fas fa-star"></i> Nổi bật
                                            </span>
                                        </c:if>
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
                                            <div class="d-flex justify-content-between align-items-center">
                                                <small class="text-muted">
                                                    <i class="fas fa-folder"></i> ${news.categoryName}
                                                </small>
                                                <small class="text-muted view-count">
                                                    <i class="fas fa-eye"></i> ${news.viewCount}
                                                </small>
                                            </div>
                                            <small class="text-muted">
                                                <i class="fas fa-user"></i> ${news.authorName} |
                                                <i class="fas fa-calendar"></i> 
                                                <fmt:formatDate value="${news.createdAt}" pattern="dd/MM/yyyy HH:mm" />
                                            </small>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                    
                    <!-- Pagination có thể thêm sau -->
                    <c:set var="newsCount" value="${fn:length(newsList)}" />
                    <c:if test="${newsCount ge 12}">
                        <div class="text-center mt-4">
                            <button class="btn btn-outline-primary" onclick="loadMore()">
                                <i class="fas fa-plus"></i> Tải thêm tin tức
                            </button>
                        </div>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <div class="text-center py-5">
                        <i class="fas fa-newspaper fa-4x text-muted mb-3"></i>
                        <h4 class="text-muted">Không có tin tức nào</h4>
                        <p class="text-muted">
                            <c:choose>
                                <c:when test="${currentMenu == 'search'}">
                                    Không tìm thấy tin tức nào phù hợp với từ khóa "${searchKeyword}"
                                </c:when>
                                <c:otherwise>
                                    Hiện tại chưa có tin tức nào trong mục này.
                                </c:otherwise>
                            </c:choose>
                        </p>
                        <a href="${pageContext.request.contextPath}/" class="btn btn-primary">
                            <i class="fas fa-home"></i> Về trang chủ
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Sidebar -->
        <div class="col-lg-3">
            <!-- Tìm kiếm nâng cao -->
            <div class="card mb-4">
                <div class="card-header bg-primary text-white">
                    <h6 class="mb-0">
                        <i class="fas fa-search"></i> Tìm kiếm nâng cao
                    </h6>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/reader/search" method="get">
                        <div class="mb-3">
                            <input type="text" name="q" class="form-control" 
                                   placeholder="Từ khóa..." value="${searchKeyword}">
                        </div>
                        <div class="mb-3">
                            <select name="category" class="form-select">
                                <option value="">Tất cả danh mục</option>
                                <c:forEach var="category" items="${categories}">
                                    <option value="${category.categoryId}" 
                                            ${selectedCategoryId == category.categoryId ? 'selected' : ''}>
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

            <!-- Danh mục -->
            <div class="card mb-4">
                <div class="card-header bg-success text-white">
                    <h6 class="mb-0">
                        <i class="fas fa-list"></i> Danh mục
                    </h6>
                </div>
                <div class="card-body">
                    <div class="list-group list-group-flush">
                        <c:forEach var="category" items="${categories}">
                            <a href="${pageContext.request.contextPath}/reader/category?id=${category.categoryId}" 
                               class="list-group-item list-group-item-action ${selectedCategoryId == category.categoryId ? 'active' : ''}">
                                ${category.categoryName}
                            </a>
                        </c:forEach>
                    </div>
                </div>
            </div>

            <!-- Menu nhanh -->
            <div class="card">
                <div class="card-header bg-info text-white">
                    <h6 class="mb-0">
                        <i class="fas fa-bolt"></i> Menu nhanh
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

<script>
function loadMore() {
    // Implement load more functionality
    alert('Chức năng tải thêm sẽ được phát triển sau');
}
</script>

<jsp:include page="../layout/footer.jsp" />