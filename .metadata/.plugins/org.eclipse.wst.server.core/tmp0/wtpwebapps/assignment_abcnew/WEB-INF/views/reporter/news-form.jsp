<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="../layout/header.jsp" />

<div class="container mt-4">
    <div class="row">
        <div class="col-md-10 mx-auto">
            <div class="card">
                <div class="card-header">
                    <h4>
                        <i class="fas fa-edit"></i> 
                        ${news != null ? 'Chỉnh sửa tin tức' : 'Tạo tin tức mới'}
                    </h4>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/reporter/news" 
                          method="post" enctype="multipart/form-data" novalidate>
                        
                        <input type="hidden" name="action" value="${news != null ? 'update' : 'create'}">
                        <c:if test="${news != null}">
                            <input type="hidden" name="newsId" value="${news.newsId}">
                        </c:if>
                        
                        <!-- Tiêu đề -->
                        <div class="mb-3">
                            <label for="title" class="form-label">
                                <i class="fas fa-heading"></i> Tiêu đề <span class="text-danger">*</span>
                            </label>
                            <input type="text" class="form-control" id="title" name="title" 
                                   value="${news.title}" required maxlength="500"
                                   placeholder="Nhập tiêu đề tin tức">
                        </div>
                        
                        <!-- Danh mục -->
                        <div class="mb-3">
                            <label for="categoryId" class="form-label">
                                <i class="fas fa-folder"></i> Danh mục <span class="text-danger">*</span>
                            </label>
                            <select class="form-select" id="categoryId" name="categoryId" required>
                                <option value="">-- Chọn danh mục --</option>
                                <c:forEach var="category" items="${categories}">
                                    <option value="${category.categoryId}" 
                                            ${news.categoryId == category.categoryId ? 'selected' : ''}>
                                        ${category.categoryName}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        
                        <!-- Tóm tắt -->
                        <div class="mb-3">
                            <label for="summary" class="form-label">
                                <i class="fas fa-align-left"></i> Tóm tắt
                            </label>
                            <textarea class="form-control" id="summary" name="summary" rows="3" 
                                      maxlength="500" placeholder="Nhập tóm tắt tin tức">${news.summary}</textarea>
                            <div class="form-text">Tối đa 500 ký tự</div>
                        </div>
                        
                        <!-- Hình ảnh -->
                        <div class="mb-3">
                            <label class="form-label">
                                <i class="fas fa-image"></i> Hình ảnh minh họa
                            </label>
                            
                            <!-- Tab navigation -->
                            <ul class="nav nav-tabs" id="imageTab" role="tablist">
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link active" id="upload-tab" data-bs-toggle="tab" 
                                            data-bs-target="#upload-pane" type="button" role="tab">
                                        <i class="fas fa-upload"></i> Upload File
                                    </button>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link" id="url-tab" data-bs-toggle="tab" 
                                            data-bs-target="#url-pane" type="button" role="tab">
                                        <i class="fas fa-link"></i> URL
                                    </button>
                                </li>
                            </ul>
                            
                            <!-- Tab content -->
                            <div class="tab-content border border-top-0 p-3" id="imageTabContent">
                                <!-- Upload tab -->
                                <div class="tab-pane fade show active" id="upload-pane" role="tabpanel">
                                    <div class="mb-3">
                                        <input type="file" class="form-control" id="imageFile" name="imageFile" 
                                               accept="image/*" onchange="previewImage(this)">
                                        <div class="form-text">Chọn file ảnh từ máy tính (JPG, PNG, GIF - tối đa 5MB)</div>
                                    </div>
                                    <div id="imagePreview" class="mt-2" style="display: none;">
                                        <img id="previewImg" src="" alt="Preview" class="img-thumbnail" style="max-width: 300px; max-height: 200px;">
                                        <button type="button" class="btn btn-sm btn-outline-danger ms-2" onclick="clearImagePreview()">
                                            <i class="fas fa-times"></i> Xóa
                                        </button>
                                    </div>
                                </div>
                                
                                <!-- URL tab -->
                                <div class="tab-pane fade" id="url-pane" role="tabpanel">
                                    <input type="url" class="form-control" id="imageUrl" name="imageUrl" 
                                           value="${news.imageUrl}" placeholder="https://example.com/image.jpg"
                                           onchange="previewImageUrl(this.value)">
                                    <div class="form-text">Nhập URL hình ảnh từ internet</div>
                                    <div id="urlImagePreview" class="mt-2" style="display: none;">
                                        <img id="urlPreviewImg" src="" alt="URL Preview" class="img-thumbnail" style="max-width: 300px; max-height: 200px;">
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Current image (for edit mode) -->
                            <c:if test="${news != null && not empty news.imageUrl}">
                                <div class="mt-2">
                                    <label class="form-label">Hình ảnh hiện tại:</label>
                                    <div>
                                        <img src="${news.imageUrl}" alt="Current image" class="img-thumbnail" 
                                             style="max-width: 300px; max-height: 200px;">
                                    </div>
                                </div>
                            </c:if>
                        </div>
                        
                        <!-- Nội dung -->
                        <div class="mb-3">
                            <label for="content" class="form-label">
                                <i class="fas fa-file-alt"></i> Nội dung <span class="text-danger">*</span>
                            </label>
                            <textarea class="form-control" id="content" name="content" rows="15" 
                                      required placeholder="Nhập nội dung chi tiết tin tức">${news.content}</textarea>
                        </div>
                        
                        <!-- Trạng thái đăng -->
                        <div class="mb-3">
                            <div class="form-check">
                                <input class="form-check-input" type="checkbox" id="published" name="published" 
                                       ${news.published ? 'checked' : ''}>
                                <label class="form-check-label" for="published">
                                    <i class="fas fa-eye"></i> Đăng công khai
                                </label>
                                <div class="form-text">Bỏ chọn để lưu dưới dạng nháp</div>
                            </div>
                        </div>
                        
                        <!-- Buttons -->
                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/reporter/dashboard" 
                               class="btn btn-secondary">
                                <i class="fas fa-arrow-left"></i> Quay lại
                            </a>
                            <div>
                                <button type="submit" class="btn btn-success">
                                    <i class="fas fa-save"></i> 
                                    ${news != null ? 'Cập nhật' : 'Tạo tin'}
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
// Auto-resize textarea
document.getElementById('content').addEventListener('input', function() {
    this.style.height = 'auto';
    this.style.height = this.scrollHeight + 'px';
});

// Character counter for summary
document.getElementById('summary').addEventListener('input', function() {
    const maxLength = 500;
    const currentLength = this.value.length;
    const remaining = maxLength - currentLength;
    
    let counterElement = document.getElementById('summary-counter');
    if (!counterElement) {
        counterElement = document.createElement('div');
        counterElement.id = 'summary-counter';
        counterElement.className = 'form-text';
        this.parentNode.appendChild(counterElement);
    }
    
    counterElement.textContent = `Còn lại: ${remaining} ký tự`;
    counterElement.className = remaining < 50 ? 'form-text text-warning' : 'form-text';
});

// Image preview functions
function previewImage(input) {
    const file = input.files[0];
    const preview = document.getElementById('imagePreview');
    const previewImg = document.getElementById('previewImg');
    
    if (file) {
        // Check file size (5MB limit)
        if (file.size > 5 * 1024 * 1024) {
            alert('File quá lớn! Vui lòng chọn file nhỏ hơn 5MB.');
            input.value = '';
            preview.style.display = 'none';
            return;
        }
        
        // Check file type
        if (!file.type.startsWith('image/')) {
            alert('Vui lòng chọn file hình ảnh!');
            input.value = '';
            preview.style.display = 'none';
            return;
        }
        
        // Show preview immediately
        const reader = new FileReader();
        reader.onload = function(e) {
            previewImg.src = e.target.result;
            preview.style.display = 'block';
        };
        reader.readAsDataURL(file);
        
        // Upload file to server
        uploadImageFile(file);
        
        // Clear URL input when file is selected
        document.getElementById('imageUrl').value = '';
        document.getElementById('urlImagePreview').style.display = 'none';
    } else {
        preview.style.display = 'none';
    }
}

// Upload image file to server
function uploadImageFile(file) {
    const formData = new FormData();
    formData.append('file', file);
    
    // Show loading indicator
    const preview = document.getElementById('imagePreview');
    const loadingDiv = document.createElement('div');
    loadingDiv.id = 'uploadLoading';
    loadingDiv.className = 'text-center mt-2';
    loadingDiv.innerHTML = '<div class="spinner-border spinner-border-sm" role="status"></div> Đang upload...';
    preview.appendChild(loadingDiv);
    
    fetch('<%= request.getContextPath() %>/upload', {
        method: 'POST',
        body: formData
    })
    .then(response => response.json())
    .then(data => {
        // Remove loading indicator
        const loading = document.getElementById('uploadLoading');
        if (loading) loading.remove();
        
        if (data.success) {
            // Set the uploaded file URL to imageUrl field
            document.getElementById('imageUrl').value = data.fileUrl;
            console.log('Upload successful:', data.fileUrl);
        } else {
            alert('Lỗi upload: ' + data.message);
            clearImagePreview();
        }
    })
    .catch(error => {
        // Remove loading indicator
        const loading = document.getElementById('uploadLoading');
        if (loading) loading.remove();
        
        console.error('Upload error:', error);
        alert('Có lỗi xảy ra khi upload file!');
        clearImagePreview();
    });
}

function clearImagePreview() {
    document.getElementById('imageFile').value = '';
    document.getElementById('imagePreview').style.display = 'none';
}

function previewImageUrl(url) {
    const preview = document.getElementById('urlImagePreview');
    const previewImg = document.getElementById('urlPreviewImg');
    
    if (url && url.trim() !== '') {
        previewImg.src = url;
        previewImg.onload = function() {
            preview.style.display = 'block';
        };
        previewImg.onerror = function() {
            preview.style.display = 'none';
            alert('Không thể tải hình ảnh từ URL này!');
        };
        
        // Clear file input when URL is entered
        document.getElementById('imageFile').value = '';
        document.getElementById('imagePreview').style.display = 'none';
    } else {
        preview.style.display = 'none';
    }
}

// Tab switching logic
document.addEventListener('DOMContentLoaded', function() {
    const uploadTab = document.getElementById('upload-tab');
    const urlTab = document.getElementById('url-tab');
    
    uploadTab.addEventListener('click', function() {
        // Clear URL when switching to upload
        document.getElementById('imageUrl').value = '';
        document.getElementById('urlImagePreview').style.display = 'none';
    });
    
    urlTab.addEventListener('click', function() {
        // Clear file when switching to URL
        document.getElementById('imageFile').value = '';
        document.getElementById('imagePreview').style.display = 'none';
    });
});

// Form validation and submission
document.addEventListener('DOMContentLoaded', function() {
    const form = document.querySelector('form');
    const submitBtn = document.querySelector('button[type="submit"]');
    
    if (form && submitBtn) {
        form.addEventListener('submit', function(e) {
            console.log('Form submit triggered');
            
            // Manual validation
            const title = document.getElementById('title').value.trim();
            const categoryId = document.getElementById('categoryId').value;
            const content = document.getElementById('content').value.trim();
            
            if (!title) {
                e.preventDefault();
                alert('Vui lòng nhập tiêu đề!');
                document.getElementById('title').focus();
                return false;
            }
            
            if (!categoryId) {
                e.preventDefault();
                alert('Vui lòng chọn danh mục!');
                document.getElementById('categoryId').focus();
                return false;
            }
            
            if (!content) {
                e.preventDefault();
                alert('Vui lòng nhập nội dung!');
                document.getElementById('content').focus();
                return false;
            }
            
            // Clear any validation errors
            const allInputs = form.querySelectorAll('input, textarea, select');
            allInputs.forEach(function(input) {
                input.setCustomValidity('');
            });
            
            console.log('Form validation passed');
            return true;
        });
        
        // Button click handler
        submitBtn.addEventListener('click', function(e) {
            console.log('Submit button clicked');
        });
    }
});
</script>

<jsp:include page="../layout/footer.jsp" />