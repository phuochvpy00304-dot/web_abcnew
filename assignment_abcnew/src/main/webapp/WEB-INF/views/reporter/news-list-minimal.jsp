<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>News List - Minimal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        <h2>News List - Minimal Version</h2>
        
        <div class="alert alert-info">
            <strong>Debug Info:</strong><br>
            News List Size: <c:out value="${newsList.size()}" default="0"/><br>
            Page Title: <c:out value="${pageTitle}" default="No title"/><br>
            Categories Size: <c:out value="${categories.size()}" default="0"/>
        </div>
        
        <div class="mb-3">
            <a href="${pageContext.request.contextPath}/reporter/news/create" class="btn btn-success">
                Tạo tin mới
            </a>
            <a href="${pageContext.request.contextPath}/reporter/dashboard" class="btn btn-secondary">
                Quay lại Dashboard
            </a>
        </div>
        
        <c:choose>
            <c:when test="${not empty newsList}">
                <div class="table-responsive">
                    <table class="table table-striped">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Tiêu đề</th>
                                <th>Trạng thái</th>
                                <th>Ngày tạo</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="news" items="${newsList}">
                                <tr>
                                    <td><c:out value="${news.newsId}"/></td>
                                    <td><c:out value="${news.title}"/></td>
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
                                    <td><c:out value="${news.createdAt}"/></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:when>
            <c:otherwise>
                <div class="alert alert-warning">
                    <h5>Chưa có tin tức nào</h5>
                    <p>Bạn chưa tạo tin tức nào. Hãy tạo tin tức đầu tiên!</p>
                    <a href="${pageContext.request.contextPath}/reporter/news/create" class="btn btn-success">
                        Tạo tin mới
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>