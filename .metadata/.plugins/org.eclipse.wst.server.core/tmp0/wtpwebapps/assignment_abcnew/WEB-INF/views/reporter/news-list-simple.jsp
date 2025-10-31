<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý tin tức - ABC News</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        <div class="row">
            <div class="col-12">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2><i class="fas fa-newspaper"></i> Quản lý tin tức</h2>
                    <a href="${pageContext.request.contextPath}/reporter/news/create" class="btn btn-success">
                        <i class="fas fa-plus"></i> Tạo tin mới
                    </a>
                </div>
            </div>
        </div>

        <!-- Debug Info -->
        <div class="alert alert-info">
            <strong>Debug:</strong> 
            News List Size: ${newsList.size()} | 
            Page Title: ${pageTitle}
        </div>

        <!-- Danh sách tin tức -->
        <div class="row">
            <div class="col-12">
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">Danh sách tin tức của bạn</h5>
                    </div>
                    <div class="card-body">
                        <c:choose>
                            <c:when test="${not empty newsList}">
                                <div class="table-responsive">
                                    <table class="table table-striped">
                                        <thead>
                                            <tr>
                                                <th>Tiêu đề</th>
                                                <th>Danh mục</th>
                                                <th>Trạng thái</th>
                                                <th>Ngày tạo</th>
                                                <th>Lượt xem</th>
                                                <th>Thao tác</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="news" items="${newsList}">
                                                <tr>
                                                    <td>
                                                        <strong>${news.title}</strong>
                                                        <br>
                                                        <small class="text-muted">${news.summary}</small>
                                                    </td>
                                                    <td>
                                                        <span class="badge bg-secondary">${news.categoryName}</span>
                                                    </td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${news.status == 'APPROVED'}">
                                                                <span class="badge bg-success">Đã duyệt</span>
                                                            </c:when>
                                                            <c:when test="${news.status == 'PENDING'}">
                                                                <span class="badge bg-warning">Chờ duyệt</span>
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
                                                        <fmt:formatDate value="${news.createdAt}" pattern="dd/MM/yyyy HH:mm" />
                                                    </td>
                                                    <td>
                                                        <i class="fas fa-eye"></i> ${news.viewCount}
                                                    </td>
                                                    <td>
                                                        <div class="btn-group btn-group-sm">
                                                            <a href="${pageContext.request.contextPath}/news-detail?id=${news.newsId}" 
                                                               class="btn btn-info" target="_blank" title="Xem tin">
                                                                <i class="fas fa-eye"></i>
                                                            </a>
                                                            <a href="${pageContext.request.contextPath}/reporter/news/edit?id=${news.newsId}" 
                                                               class="btn btn-warning" title="Chỉnh sửa">
                                                                <i class="fas fa-edit"></i>
                                                            </a>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="text-center py-5">
                                    <i class="fas fa-newspaper fa-3x text-muted mb-3"></i>
                                    <h5>Chưa có tin tức nào</h5>
                                    <p class="text-muted">Bạn chưa tạo tin tức nào. Hãy tạo tin tức đầu tiên!</p>
                                    <a href="${pageContext.request.contextPath}/reporter/news/create" class="btn btn-success">
                                        <i class="fas fa-plus"></i> Tạo tin mới
                                    </a>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="mt-3">
            <a href="${pageContext.request.contextPath}/reporter/dashboard" class="btn btn-secondary">
                <i class="fas fa-arrow-left"></i> Quay lại Dashboard
            </a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>