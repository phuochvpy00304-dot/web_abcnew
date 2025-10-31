z<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%><%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="../layout/header.jsp" />

<div class="container mt-4">
    <div class="row">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2><i class="fas fa-newspaper"></i> Quản lý tin tức</h2>
                <div class="btn-group">
                    <a href="${pageContext.request.contextPath}/admin/news" 
                       class="btn ${statusFilter == null ? 'btn-primary' : 'btn-outline-primary'}">
                        Tất cả
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/news?status=published" 
                       class="btn ${statusFilter == 'published' ? 'btn-success' : 'btn-outline-success'}">
                        Đã đăng
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/news?status=draft" 
                       class="btn ${statusFilter == 'draft' ? 'btn-warning' : 'btn-outline-warning'}">
                        Nháp
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Statistics Cards -->
    <div class="row mb-4">
        <div class="col-md-4">
            <div class="card bg-primary text-white">
                <div class="card-body">
                    <div class="d-flex justify-content-between">
                        <div>
                            <h4>${newsList.size()}</h4>
                            <p class="mb-0">
                                <c:choose>
                                    <c:when test="${statusFilter == 'published'}">Tin đã đăng</c:when>
                                    <c:when test="${statusFilter == 'draft'}">Tin nháp</c:when>
                                    <c:otherwise>Tổng tin tức</c:otherwise>
                                </c:choose>
                            </p>
                        </div>
                        <div class="align-self-center">
                            <i class="fas fa-newspaper fa-2x"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- News Table -->
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-striped table-hover">
                            <thead class="table-dark">
                                <tr>
                                    <th>ID</th>
                                    <th>Tiêu đề</th>
                                    <th>Danh mục</th>
                                    <th>Tác giả</th>
                                    <th>Trạng thái</th>
                                    <th>Ngày tạo</th>
                                    <th>Lượt xem</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="news" items="${newsList}">
                                    <tr>
                                        <td>${news.newsId}</td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/news-detail?id=${news.newsId}" 
                                               target="_blank" class="text-decoration-none" title="Xem tin">
                                                ${news.title}
                                            </a>
                                        </td>
                                        <td>
                                            <span class="badge bg-info">${news.categoryName}</span>
                                        </td>
                                        <td>${news.authorName}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${news.published}">
                                                    <span class="badge bg-success">
                                                        <i class="fas fa-eye"></i> Đã đăng
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-warning">
                                                        <i class="fas fa-eye-slash"></i> Nháp
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <fmt:formatDate value="${news.createdAt}" pattern="dd/MM/yyyy"/>
                                        </td>
                                        <td>
                                            <span class="badge bg-secondary">${news.viewCount}</span>
                                        </td>
                                        <td>
                                            <div class="btn-group btn-group-sm">
                                                <c:choose>
                                                    <c:when test="${news.published}">
                                                        <a href="${pageContext.request.contextPath}/admin/news/reject?id=${news.newsId}" 
                                                           class="btn btn-outline-warning" title="Gỡ xuống"
                                                           onclick="return confirm('Bạn có chắc muốn gỡ tin này xuống?')">
                                                            <i class="fas fa-eye-slash"></i>
                                                        </a>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <a href="${pageContext.request.contextPath}/admin/news/approve?id=${news.newsId}" 
                                                           class="btn btn-outline-success" title="Duyệt đăng"
                                                           onclick="return confirm('Bạn có chắc muốn duyệt tin này?')">
                                                            <i class="fas fa-check"></i>
                                                        </a>
                                                    </c:otherwise>
                                                </c:choose>
                                                
                                                <a href="${pageContext.request.contextPath}/admin/news/delete?id=${news.newsId}" 
                                                   class="btn btn-outline-danger" title="Xóa"
                                                   onclick="return confirm('Bạn có chắc muốn xóa tin này? Hành động này không thể hoàn tác!')">
                                                    <i class="fas fa-trash"></i>
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                        
                        <c:if test="${empty newsList}">
                            <div class="text-center py-4">
                                <i class="fas fa-newspaper fa-3x text-muted mb-3"></i>
                                <p class="text-muted">Không có tin tức nào</p>
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../layout/footer.jsp" />