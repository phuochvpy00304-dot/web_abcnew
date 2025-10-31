<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!-- Footer -->
<footer class="footer mt-5">
    <div class="container">
        <div class="row">
            <div class="col-lg-4 mb-4">
                <h5><i class="fas fa-newspaper"></i> ABC News</h5>
                <p class="text-light">
                    Trang tin tức hàng đầu Việt Nam, cập nhật thông tin nhanh chóng, 
                    chính xác và đáng tin cậy 24/7.
                </p>
                <div class="social-links">
                    <a href="#" class="text-light me-3"><i class="fab fa-facebook-f fa-lg"></i></a>
                    <a href="#" class="text-light me-3"><i class="fab fa-twitter fa-lg"></i></a>
                    <a href="#" class="text-light me-3"><i class="fab fa-youtube fa-lg"></i></a>
                    <a href="#" class="text-light me-3"><i class="fab fa-instagram fa-lg"></i></a>
                </div>
            </div>
            
            <div class="col-lg-2 col-md-6 mb-4">
                <h6>Danh mục</h6>
                <ul class="list-unstyled">
                    <c:forEach var="category" items="${categories}" varStatus="status">
                        <c:if test="${status.index < 5}">
                            <li class="mb-2">
                                <a href="${pageContext.request.contextPath}/reader/category?id=${category.categoryId}" 
                                   class="text-light text-decoration-none">
                                    ${category.categoryName}
                                </a>
                            </li>
                        </c:if>
                    </c:forEach>
                </ul>
            </div>
            
            <div class="col-lg-2 col-md-6 mb-4">
                <h6>Liên kết nhanh</h6>
                <ul class="list-unstyled">
                    <li class="mb-2">
                        <a href="${pageContext.request.contextPath}/" class="text-light text-decoration-none">
                            Trang chủ
                        </a>
                    </li>
                    <li class="mb-2">
                        <a href="${pageContext.request.contextPath}/reader/latest" class="text-light text-decoration-none">
                            Tin mới nhất
                        </a>
                    </li>
                    <li class="mb-2">
                        <a href="${pageContext.request.contextPath}/reader/featured" class="text-light text-decoration-none">
                            Tin nổi bật
                        </a>
                    </li>
                    <li class="mb-2">
                        <a href="${pageContext.request.contextPath}/reader/popular" class="text-light text-decoration-none">
                            Xem nhiều nhất
                        </a>
                    </li>
                </ul>
            </div>
            
            <div class="col-lg-4 mb-4">
                <h6>Liên hệ</h6>
                <ul class="list-unstyled">
                    <li class="mb-2">
                        <i class="fas fa-map-marker-alt me-2"></i>
                        123 Đường ABC, Quận 1, TP.HCM
                    </li>
                    <li class="mb-2">
                        <i class="fas fa-phone me-2"></i>
                        (028) 1234 5678
                    </li>
                    <li class="mb-2">
                        <i class="fas fa-envelope me-2"></i>
                        contact@abcnews.com
                    </li>
                </ul>
                
                <!-- Newsletter Signup -->
                <div class="mt-3">
                    <h6>Nhận tin mới</h6>
                    <form action="${pageContext.request.contextPath}/" method="post" class="d-flex">
                        <input type="email" name="email" class="form-control me-2" 
                               placeholder="Email của bạn..." required>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-paper-plane"></i>
                        </button>
                    </form>
                </div>
            </div>
        </div>
        
        <hr class="my-4">
        
        <div class="row align-items-center">
            <div class="col-md-6">
                <p class="mb-0">
                    &copy; 2024 ABC News. Tất cả quyền được bảo lưu.
                </p>
            </div>
            <div class="col-md-6 text-md-end">
                <small class="text-muted">
                    <c:if test="${sessionScope.user != null}">
                        Chào mừng, ${sessionScope.user.fullName}! |
                    </c:if>
                    <a href="${pageContext.request.contextPath}/login" class="text-light text-decoration-none">
                        <c:choose>
                            <c:when test="${sessionScope.user != null}">
                                Dashboard
                            </c:when>
                            <c:otherwise>
                                Đăng nhập
                            </c:otherwise>
                        </c:choose>
                    </a>
                </small>
            </div>
        </div>
    </div>
</footer>

<!-- Back to top button -->
<button id="backToTop" class="btn btn-primary position-fixed" 
        style="bottom: 20px; right: 20px; display: none; z-index: 1000;">
    <i class="fas fa-arrow-up"></i>
</button>

<script>
// Back to top functionality
window.addEventListener('scroll', function() {
    const backToTopButton = document.getElementById('backToTop');
    if (window.pageYOffset > 300) {
        backToTopButton.style.display = 'block';
    } else {
        backToTopButton.style.display = 'none';
    }
});

document.getElementById('backToTop').addEventListener('click', function() {
    window.scrollTo({
        top: 0,
        behavior: 'smooth'
    });
});

// Auto-hide alerts after 5 seconds
document.addEventListener('DOMContentLoaded', function() {
    const alerts = document.querySelectorAll('.alert');
    alerts.forEach(function(alert) {
        setTimeout(function() {
            const bsAlert = new bootstrap.Alert(alert);
            bsAlert.close();
        }, 5000);
    });
});
</script>

</body>
</html>