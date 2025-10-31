<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="../layout/header.jsp" />

<div class="container mt-4">
    <!-- Debug Info (xóa sau khi test xong) -->
    <div class="alert alert-info">
        <strong>Debug:</strong> 
        User: ${sessionScope.user.fullName} | 
        Total News: ${totalNews} | 
        Published: ${publishedNews} | 
        News List Size: ${newsList.size()}
    </div>
    
    <div class="row">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2><i class="fas fa-tachometer-alt"></i> Dashboard Phóng viên</h2>
                <div class="btn-group">
                    <a href="${pageContext.request.contextPath}/reporter/news/create"
                        class="btn btn-success">
                        <i class="fas fa-plus"></i> Tạo tin mới
                    </a>
                    <a href="${pageContext.request.contextPath}/simple-news-list"
                        class="btn btn-outline-primary">
                        <i class="fas fa-list"></i> Quản lý tin (Tạm thời)
                    </a>
                    <a href="${pageContext.request.contextPath}/debug-all.jsp"
                        class="btn btn-outline-info">
                        <i class="fas fa-bug"></i> Debug
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Thống kê -->
    <div class="row mb-4">
        <div class="col-md-3">
            <div class="card bg-primary text-white">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h4>${totalNews}</h4>
                        <p class="mb-0">Tổng tin đã viết</p>
                    </div>
                    <i class="fas fa-newspaper fa-2x"></i>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card bg-success text-white">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h4>${publishedNews}</h4>
                        <p class="mb-0">Tin đã đăng</p>
                    </div>
                    <i class="fas fa-check-circle fa-2x"></i>
                </div>
            </div>
        </div>
    </div>

    <!-- Danh sách tin -->
    <div class="row">
        <div class="col-12">
            <div class="card shadow-sm">
                <div class="card-header">
                    <h5><i class="fas fa-list"></i> Quản lý tin của tôi</h5>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-striped align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th>ID</th>
                                    <th>Tiêu đề</th>
                                    <th>Danh mục</th>
                                    <th>Trạng thái</th>
                                    <th>Ngày tạo</th>
                                    <th>Lượt xem</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty newsList}">
                                        <c:forEach var="news" items="${newsList}">
                                            <tr>
                                                <td>${news.newsId}</td>
                                                <td>
                                                    <a href="${pageContext.request.contextPath}/news-detail?id=${news.newsId}"
                                                        target="_blank" class="text-decoration-none">
                                                        ${news.title}
                                                    </a>
                                                </td>
                                                <td>
                                                    <span class="badge bg-info">${news.categoryName}</span>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${news.status == 'APPROVED'}">
                                                            <span class="badge bg-success">Đã duyệt</span>
                                                        </c:when>
                                                        <c:when test="${news.status == 'PENDING'}">
                                                            <span class="badge bg-warning text-dark">Chờ duyệt</span>
                                                        </c:when>
                                                        <c:when test="${news.status == 'REJECTED'}">
                                                            <span class="badge bg-danger">Bị từ chối</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-secondary">Nháp</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <fmt:formatDate value="${news.createdAt}" pattern="dd/MM/yyyy" />
                                                </td>
                                                <td>${news.viewCount}</td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${news.status != 'APPROVED'}">
                                                            <!-- Cho phép sửa/xóa nếu chưa duyệt -->
                                                            <a href="${pageContext.request.contextPath}/reporter/news/edit?id=${news.newsId}" 
                                                               class="btn btn-sm btn-primary me-2">
                                                                <i class="fas fa-edit"></i> Sửa
                                                            </a>
                                                            <a href="${pageContext.request.contextPath}/reporter/news/delete?id=${news.newsId}" 
                                                               class="btn btn-sm btn-danger"
                                                               onclick="return confirm('Bạn có chắc muốn xóa bài viết này không?');">
                                                                <i class="fas fa-trash"></i> Xóa
                                                            </a>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <!-- Nếu đã duyệt thì khóa thao tác -->
                                                            <button class="btn btn-sm btn-secondary" disabled title="Không thể chỉnh sửa bài đã duyệt">
                                                                <i class="fas fa-lock"></i> Đã duyệt
                                                            </button>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="7" class="text-center py-4">
                                                <i class="fas fa-newspaper fa-3x text-muted mb-3"></i>
                                                <h5 class="text-muted">Chưa có tin tức nào</h5>
                                                <p class="text-muted">Bạn chưa tạo tin tức nào. Hãy tạo tin tức đầu tiên!</p>
                                                <a href="${pageContext.request.contextPath}/reporter/news/create"
                                                   class="btn btn-success">
                                                    <i class="fas fa-plus"></i> Tạo tin mới
                                                </a>
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../layout/footer.jsp" />
