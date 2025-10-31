package com.abcnews.model;

import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/**
 * Model đại diện cho một bản tin trong hệ thống ABC News.
 */
public class News {

    private int newsId;
    private String title;
    private String summary;
    private String content;
    private String imageUrl;
    private int categoryId;
    private String categoryName;
    private int authorId;
    private String authorName;
    private String status; // DRAFT, PENDING, APPROVED, REJECTED
    private boolean featured;        // tương ứng với is_featured trong DB
    private int viewCount;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    private Timestamp publishedAt;
    private String rejectionReason;

    // Các trường bổ sung cho luồng phê duyệt
    private int approvedBy;
    private Timestamp approvedAt;
    private boolean published;

    // ✅ Thêm trường định dạng ngày tạo
    private String formattedCreatedAt;

    // ===== Constructors =====
    public News() {
        this.status = "DRAFT";
        this.featured = false;
        this.viewCount = 0;
        Timestamp now = new Timestamp(System.currentTimeMillis());
        this.createdAt = now;
        this.updatedAt = now;
    }

    public News(String title, String summary, String content, String imageUrl,
                int categoryId, int authorId) {
        this();
        this.title = title;
        this.summary = summary;
        this.content = content;
        this.imageUrl = imageUrl;
        this.categoryId = categoryId;
        this.authorId = authorId;
    }

    public News(String title, String summary, String content, int categoryId, int authorId) {
        this(title, summary, content, null, categoryId, authorId);
    }

    // ===== Getters & Setters =====
    public int getNewsId() {
        return newsId;
    }

    public void setNewsId(int newsId) {
        this.newsId = newsId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getSummary() {
        return summary;
    }

    public void setSummary(String summary) {
        this.summary = summary;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public int getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(int categoryId) {
        this.categoryId = categoryId;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }

    public int getAuthorId() {
        return authorId;
    }

    public void setAuthorId(int authorId) {
        this.authorId = authorId;
    }

    public String getAuthorName() {
        return authorName;
    }

    public void setAuthorName(String authorName) {
        this.authorName = authorName;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status != null ? status.toUpperCase() : "DRAFT";
    }

    // === is_featured ===
    public boolean isFeatured() {
        return featured;
    }

    public void setFeatured(boolean featured) {
        this.featured = featured;
    }

    // tương thích với n.setIsFeatured()
    public void setIsFeatured(boolean featured) {
        this.featured = featured;
    }

    public int getViewCount() {
        return viewCount;
    }

    public void setViewCount(int viewCount) {
        this.viewCount = viewCount;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public Timestamp getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Timestamp updatedAt) {
        this.updatedAt = updatedAt;
    }

    public Timestamp getPublishedAt() {
        return publishedAt;
    }

    public void setPublishedAt(Timestamp publishedAt) {
        this.publishedAt = publishedAt;
    }

    public String getRejectionReason() {
        return rejectionReason;
    }

    public void setRejectionReason(String rejectionReason) {
        this.rejectionReason = rejectionReason;
    }

    public int getApprovedBy() {
        return approvedBy;
    }

    public void setApprovedBy(int approvedBy) {
        this.approvedBy = approvedBy;
    }

    public Timestamp getApprovedAt() {
        return approvedAt;
    }

    public void setApprovedAt(Timestamp approvedAt) {
        this.approvedAt = approvedAt;
    }

    public boolean isPublished() {
        // Nếu status là APPROVED thì xem như bài đã public
        return published || "APPROVED".equalsIgnoreCase(status);
    }

    public void setPublished(boolean published) {
        this.published = published;
    }

    // ===== Helper Methods =====

    public boolean isApproved() {
        return "APPROVED".equalsIgnoreCase(status);
    }

    public boolean isPending() {
        return "PENDING".equalsIgnoreCase(status);
    }

    public boolean isDraft() {
        return "DRAFT".equalsIgnoreCase(status);
    }

    public boolean isRejected() {
        return "REJECTED".equalsIgnoreCase(status);
    }

    public void incrementViewCount() {
        this.viewCount++;
    }

    public boolean canEdit() {
    	 return "DRAFT".equalsIgnoreCase(status) || "PENDING".equalsIgnoreCase(status);
    }

    public boolean canSubmit() {
        return isDraft() || isRejected();
    }

    public boolean canApprove() {
        return isPending();
    }

    public boolean canReject() {
        return isPending();
    }

    // ✅ Getter & Setter cho formattedCreatedAt
    public String getFormattedCreatedAt() {
        return formattedCreatedAt;
    }

    public void setFormattedCreatedAt(String formattedCreatedAt) {
        this.formattedCreatedAt = formattedCreatedAt;
    }

    @Override
    public String toString() {
        return "News{" +
                "newsId=" + newsId +
                ", title='" + title + '\'' +
                ", categoryName='" + categoryName + '\'' +
                ", authorName='" + authorName + '\'' +
                ", status='" + status + '\'' +
                ", featured=" + featured +
                ", viewCount=" + viewCount +
                '}';
    }
}
