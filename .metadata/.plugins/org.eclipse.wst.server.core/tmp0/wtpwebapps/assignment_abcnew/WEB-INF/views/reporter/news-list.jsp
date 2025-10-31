<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="../layout/header.jsp" />

<div class="container mt-4 chu-viet">
    <div class="row">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2><i class="fas fa-newspaper"></i> Quản lý tin tức</h2>
                <a href="${pageContext.request.contextPath}/reporter/news/create" class="btn btn-success nut-bam">
                    <i class="fas fa-plus"></i> Tạo tin mới
                </a>
            </div>
        </div>
    </div>

    <!-- Danh sách tin tức -->
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h5 class="tieu-de-the mb-0">Danh sách tin tức của bạn</h5>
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
                                                    <strong class="chu-viet">${news.title}</strong>
                                                    <br>
                                                    <small class="chu-mo">${news.summary}</small>
                                                </td>
                                                <td>
                                                    <span class="badge bg-secondary chu-viet">${news.categoryName}</span>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${news.status == 'APPROVED'}">
                                                            <span class="badge bg-success chu-viet">Đã duyệt</span>
                                                        </c:when>

                                                        <c:when test="${news.status == 'PENDING'}">
                                                            <span class="badge bg-warning chu-viet">Chờ duyệt</span>
                                                        </c:when>
                                                        <c:when test="${news.status == 'REJECTED'}">
                                                            <span class="badge bg-danger chu-viet">Bị từ chối</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-secondary chu-viet">Nháp</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="chu-viet">
                                                    <fmt:formatDate value="${news.createdAt}" pattern="dd/MM/yyyy HH:mm" />
                                                </td>
                                                <td class="chu-viet">
                                                    <i class="fas fa-eye"></i> ${news.viewCount}
                                                </td>
                                                <td>
                                                    <div class="btn-group btn-group-sm">
                                                        <a href="${pageContext.request.contextPath}/news-detail?id=${news.newsId}" 
                                                           class="btn btn-info nut-bam" target="_blank" title="Xem tin">
                                                            <i class="fas fa-eye"></i>
                                                        </a>
                                                        
                                                        <c:if test="${news.status == 'DRAFT' || news.status == 'REJECTED'}">
                                                            <a href="${pageContext.request.contextPath}/reporter/news/edit?id=${news.newsId}" 
                                                               class="btn btn-warning nut-bam" title="Chỉnh sửa">
                                                                <i class="fas fa-edit"></i>
                                                            </a>
                                                        </c:if>
                                                        
                                                        <c:if test="${news.status == 'DRAFT'}">
                                                            <a href="${pageContext.request.contextPath}/reporter/news/submit?id=${news.newsId}" 
                                                               class="btn btn-primary nut-bam" title="Gửi duyệt"
                                                               onclick="return confirm('Gửi tin này để admin duyệt?')">
                                                                <i class="fas fa-paper-plane"></i>
                                                            </a>
                                                        </c:if>
                                                        
                                                        <c:if test="${news.status == 'DRAFT' || news.status == 'REJECTED'}">
                                                            <a href="${pageContext.request.contextPath}/reporter/news/delete?id=${news.newsId}" 
                                                               class="btn btn-danger nut-bam" title="Xóa"
                                                               onclick="return confirm('Bạn có chắc muốn xóa tin này?')">
                                                                <i class="fas fa-trash"></i>
                                                            </a>
                                                        </c:if>
                                                        
                                                        <c:if test="${news.status == 'REJECTED'}">
                                                            <button class="btn btn-outline-danger nut-bam" title="Lý do từ chối"
                                                                    data-reason="<c:out value='${news.rejectionReason}' escapeXml='true'/>"
                                                                    onclick="showRejectionReason(this.getAttribute('data-reason'))">
                                                                <i class="fas fa-exclamation-triangle"></i>
                                                            </button>
                                                        </c:if>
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
                                <i class="fas fa-newspaper fa-3x chu-mo mb-3"></i>
                                <h5 class="chu-viet">Chưa có tin tức nào</h5>
                                <p class="chu-mo">Bạn chưa tạo tin tức nào. Hãy tạo tin tức đầu tiên!</p>
                                <a href="${pageContext.request.contextPath}/reporter/news/create" class="btn btn-success nut-bam">
                                    <i class="fas fa-plus"></i> Tạo tin mới
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
function showRejectionReason(reason) {
    if (reason && reason.trim() !== '') {
        alert('Lý do từ chối: ' + reason);
    } else {
        alert('Không có lý do từ chối cụ thể.');
    }
}
</script>

<jsp:include page="../layout/footer.jsp" />