<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="../layout/header.jsp" />

<div class="container mt-4 chu-viet">
    <div class="row">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2><i class="fas fa-clipboard-check"></i> Duyệt tin tức</h2>
                <div class="btn-group">
                    <a href="${pageContext.request.contextPath}/admin/news" 
                       class="btn btn-primary ${viewType == 'pending' ? 'active' : ''}">
                        <i class="fas fa-clock"></i> Chờ duyệt
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/news/all" 
                       class="btn btn-outline-primary ${viewType == 'all' ? 'active' : ''}">
                        <i class="fas fa-list"></i> Tất cả tin
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/dashboard" 
                       class="btn btn-outline-secondary">
                        <i class="fas fa-tachometer-alt"></i> Dashboard
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Statistics -->
    <div class="row mb-4">
        <div class="col-md-3">
            <div class="card bg-warning text-white">
                <div class="card-body">
                    <div class="d-flex justify-content-between">
                        <div>
                            <h4>${newsList.size()}</h4>
                            <p class="mb-0">Tin chờ duyệt</p>
                        </div>
                        <div class="align-self-center">
                            <i class="fas fa-clock fa-2x"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- News List -->
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h5 class="tieu-de-the mb-0">Danh sách tin chờ duyệt</h5>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${not empty newsList}">
                            <div class="table-responsive">
                                <table class="table table-striped">
                                    <thead>
                                        <tr>
                                            <th>Tiêu đề</th>
                                            <th>Tác giả</th>
                                            <th>Danh mục</th>
                                            <th>Ngày tạo</th>
                                            <th>Trạng thái</th>
                                            <th>Thao tác</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="news" items="${newsList}">
                                            <tr>
                                                <td>
                                                    <strong class="chu-viet">${news.title}</strong>
                                                    <br>
                                                    <small class="chu-mo">${news.summary}</small>
                                                </td>
                                                <td class="chu-viet">${news.authorName}</td>
                                                <td>
                                                    <span class="badge bg-secondary chu-viet">${news.categoryName}</span>
                                                </td>
                                                <td class="chu-viet">
                                                 <fmt:formatDate value="${news.createdAt}" pattern="dd/MM/yyyy HH:mm" />
                                                </td>
                                                <td>
                                                    <span class="badge bg-warning chu-viet">Chờ duyệt</span>
                                                </td>
                                                <td>
                                                    <div class="btn-group btn-group-sm">
                                                        <!-- Xem trước -->
                                                        <button type="button" class="btn btn-info nut-bam" 
                                                                data-bs-toggle="modal" 
                                                                data-bs-target="#previewModal${news.newsId}">
                                                            <i class="fas fa-eye"></i>
                                                        </button>
                                                        
                                                        <!-- Duyệt -->
                                                        <a href="${pageContext.request.contextPath}/admin/news/approve?id=${news.newsId}" 
                                                           class="btn btn-success nut-bam"
                                                           onclick="return confirm('Bạn có chắc muốn duyệt tin này?')">
                                                            <i class="fas fa-check"></i>
                                                        </a>
                                                        
                                                        <!-- Từ chối -->
                                                        <a href="${pageContext.request.contextPath}/admin/news/reject?id=${news.newsId}" 
                                                           class="btn btn-danger nut-bam">
                                                            <i class="fas fa-times"></i>
                                                        </a>
                                                    </div>
                                                </td>
                                            </tr>
                                            
                                            <!-- Preview Modal -->
                                            <div class="modal fade" id="previewModal${news.newsId}" tabindex="-1">
                                                <div class="modal-dialog modal-lg">
                                                    <div class="modal-content">
                                                        <div class="modal-header">
                                                            <h5 class="modal-title chu-viet">Xem trước tin tức</h5>
                                                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                                        </div>
                                                        <div class="modal-body chu-viet">
                                                            <h4 class="tieu-de-the">${news.title}</h4>
                                                            <p class="chu-mo">
                                                                <i class="fas fa-user"></i> ${news.authorName} |
                                                                <i class="fas fa-folder"></i> ${news.categoryName} |
                                                                <i class="fas fa-calendar"></i> 
<fmt:formatDate value="${news.createdAt}" pattern="dd/MM/yyyy HH:mm" />                                                            </p>
                                                            
                                                            <c:if test="${not empty news.imageUrl}">
                                                                <img src="${news.imageUrl}" class="img-fluid mb-3" alt="${news.title}">
                                                            </c:if>
                                                            
                                                            <div class="alert alert-info">
                                                                <strong>Tóm tắt:</strong> ${news.summary}
                                                            </div>
                                                            
                                                            <div class="noi-dung-the">
                                                                ${news.content}
                                                            </div>
                                                        </div>
                                                        <div class="modal-footer">
                                                            <button type="button" class="btn btn-secondary chu-viet" data-bs-dismiss="modal">Đóng</button>
                                                            <a href="${pageContext.request.contextPath}/admin/news/approve?id=${news.newsId}" 
                                                               class="btn btn-success chu-viet nut-bam">
                                                                <i class="fas fa-check"></i> Duyệt tin
                                                            </a>
                                                            <a href="${pageContext.request.contextPath}/admin/news/reject?id=${news.newsId}" 
                                                               class="btn btn-danger chu-viet nut-bam">
                                                                <i class="fas fa-times"></i> Từ chối
                                                            </a>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-5">
                                <i class="fas fa-clipboard-check fa-3x chu-mo mb-3"></i>
                                <h5 class="chu-viet">Không có tin nào chờ duyệt</h5>
                                <p class="chu-mo">Tất cả tin tức đã được xử lý.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../layout/footer.jsp" />