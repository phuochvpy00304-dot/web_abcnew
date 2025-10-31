<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

            <jsp:include page="../layout/header.jsp" />

            <div class="container mt-4 chu-viet">
                <div class="row justify-content-center">
                    <div class="col-md-8">
                        <div class="card">
                            <div class="card-header bg-danger text-white">
                                <h4 class="mb-0 chu-viet">
                                    <i class="fas fa-times-circle"></i> Từ chối tin tức
                                </h4>
                            </div>
                            <div class="card-body">
                                <!-- News Preview -->
                                <div class="alert alert-light">
                                    <h5 class="tieu-de-the">${news.title}</h5>
                                    <p class="chu-mo">
                                        <i class="fas fa-user"></i> ${news.authorName} |
                                        <i class="fas fa-folder"></i> ${news.categoryName} |
                                        <i class="fas fa-calendar"></i>
                                        <fmt:formatDate value="${news.createdAt}" pattern="dd/MM/yyyy HH:mm" />
                                    </p>
                                    <p class="noi-dung-the">${news.summary}</p>
                                </div>

                                <!-- Rejection Form -->
                                <form action="${pageContext.request.contextPath}/admin/news" method="post"
                                    accept-charset="UTF-8" novalidate></form>
                                <input type="hidden" name="newsId" value="${news.newsId}">
                                <input type="hidden" name="action" value="reject">
                                <input type="hidden" name="imageUrl" value="">

                                <div class="mb-3">
                                    <label for="reason" class="form-label chu-viet">
                                        <strong>Lý do từ chối:</strong> <span class="text-danger">*</span>
                                    </label>
                                    <textarea name="rejectionReason" id="reason" class="form-control chu-viet o-nhap"
                                        rows="5" placeholder="Nhập lý do từ chối tin tức này..." required></textarea>
                                    <div class="form-text chu-viet">
                                        Vui lòng nêu rõ lý do để phóng viên có thể chỉnh sửa lại bài viết.
                                    </div>
                                </div>

                                <!-- Common Rejection Reasons -->
                                <div class="mb-3">
                                    <label class="form-label chu-viet">Lý do thường gặp:</label>
                                    <div class="d-flex flex-wrap gap-2">
                                        <button type="button" class="btn btn-outline-secondary btn-sm chu-viet"
                                            onclick="addReason('Nội dung chưa chính xác, cần kiểm tra lại thông tin.')">
                                            Thông tin chưa chính xác
                                        </button>
                                        <button type="button" class="btn btn-outline-secondary btn-sm chu-viet"
                                            onclick="addReason('Tiêu đề chưa phù hợp với nội dung bài viết.')">
                                            Tiêu đề chưa phù hợp
                                        </button>
                                        <button type="button" class="btn btn-outline-secondary btn-sm chu-viet"
                                            onclick="addReason('Bài viết cần bổ sung thêm thông tin và chi tiết.')">
                                            Thiếu thông tin
                                        </button>
                                        <button type="button" class="btn btn-outline-secondary btn-sm chu-viet"
                                            onclick="addReason('Hình ảnh không phù hợp hoặc chất lượng kém.')">
                                            Vấn đề hình ảnh
                                        </button>
                                        <button type="button" class="btn btn-outline-secondary btn-sm chu-viet"
                                            onclick="addReason('Nội dung vi phạm quy định biên tập.')">
                                            Vi phạm quy định
                                        </button>
                                    </div>
                                </div>

                                <div class="d-flex justify-content-between">
                                    <a href="${pageContext.request.contextPath}/admin/news"
                                        class="btn btn-secondary chu-viet nut-bam">
                                        <i class="fas fa-arrow-left"></i> Quay lại
                                    </a>
                                    <div>
                                        <button type="button" class="btn btn-warning me-2" onclick="debugForm()">
                                            <i class="fas fa-bug"></i> Debug
                                        </button>
                                        <button type="submit" class="btn btn-success chu-viet nut-bam">
                                            <i class="fas fa-upload"></i> Tải lên tin tức
                                        </button>
                                    </div>
                                </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <script>
                function addReason(reason) {
                    const textarea = document.getElementById('reason');
                    if (textarea.value.trim() === '') {
                        textarea.value = reason;
                    } else {
                        textarea.value += '\n\n' + reason;
                    }
                    textarea.focus();
                }

                function debugForm() {
                    const form = document.querySelector('form');
                    const reasonField = document.getElementById('reason');

                    console.log('=== FORM DEBUG ===');
                    console.log('Form action:', form.action);
                    console.log('Form method:', form.method);
                    console.log('Reason value:', reasonField.value);
                    console.log('Form valid:', form.checkValidity());

                    // Show all form data
                    const formData = new FormData(form);
                    for (let [key, value] of formData.entries()) {
                        console.log(key + ':', value);
                    }

                    alert('Check browser console for debug info');
                }

                // Handle form submission
                document.addEventListener('DOMContentLoaded', function () {
                    const form = document.querySelector('form');
                    const submitBtn = document.querySelector('button[type="submit"]');

                    if (form && submitBtn) {
                        // Debug: Add click event to button
                        submitBtn.addEventListener('click', function (e) {
                            console.log('Submit button clicked');

                            // Check if reason is filled
                            const reasonField = document.getElementById('reason');
                            if (!reasonField.value.trim()) {
                                e.preventDefault();
                                alert('Vui lòng nhập lý do từ chối!');
                                reasonField.focus();
                                return false;
                            }

                            // Clear any validation errors
                            const allInputs = form.querySelectorAll('input, textarea, select');
                            allInputs.forEach(function (input) {
                                input.setCustomValidity('');
                            });

                            // Force submit if validation passes
                            console.log('Form will be submitted');
                            setTimeout(function () {
                                form.submit();
                            }, 100);
                        });

                        // Handle form submit event
                        form.addEventListener('submit', function (e) {
                            console.log('Form submit event triggered');

                            // Manual validation since we disabled HTML5 validation
                            const reasonField = document.getElementById('reason');
                            if (!reasonField.value.trim()) {
                                e.preventDefault();
                                alert('Vui lòng nhập lý do từ chối!');
                                reasonField.focus();
                                return false;
                            }

                            console.log('Form validation passed, submitting...');
                            return true;
                        });
                    }
                });
            </script>

            <jsp:include page="../layout/footer.jsp" />