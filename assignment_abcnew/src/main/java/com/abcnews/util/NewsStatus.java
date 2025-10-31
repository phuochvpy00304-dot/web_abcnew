package com.abcnews.util;

/**
 * Lớp tiện ích định nghĩa các trạng thái (status) của bản tin.
 * Dùng để đảm bảo tính nhất quán và tránh lỗi chính tả khi làm việc với News và Database.
 */
public final class NewsStatus {

    // Các trạng thái hợp lệ của bản tin
    public static final String DRAFT = "DRAFT";         // Tin nháp
    public static final String PENDING = "PENDING";     // Chờ duyệt
    public static final String APPROVED = "APPROVED";   // Đã duyệt
    public static final String REJECTED = "REJECTED";   // Bị từ chối

    // Ngăn tạo instance của utility class
    private NewsStatus() {
        throw new UnsupportedOperationException("Utility class - cannot be instantiated");
    }

    /**
     * Kiểm tra xem chuỗi trạng thái có hợp lệ không (không phân biệt hoa/thường).
     *
     * @param status trạng thái cần kiểm tra
     * @return true nếu hợp lệ, false nếu không
     */
    public static boolean isValidStatus(String status) {
        if (status == null) return false;
        return DRAFT.equalsIgnoreCase(status)
                || PENDING.equalsIgnoreCase(status)
                || APPROVED.equalsIgnoreCase(status)
                || REJECTED.equalsIgnoreCase(status);
    }

    /**
     * Chuẩn hóa trạng thái về dạng chuẩn (in hoa).
     * Nếu không hợp lệ, mặc định trả về DRAFT.
     *
     * @param status trạng thái nhập vào
     * @return trạng thái hợp lệ (DRAFT, PENDING, APPROVED, REJECTED)
     */
    public static String normalize(String status) {
        if (status == null) return DRAFT;
        if (DRAFT.equalsIgnoreCase(status)) return DRAFT;
        if (PENDING.equalsIgnoreCase(status)) return PENDING;
        if (APPROVED.equalsIgnoreCase(status)) return APPROVED;
        if (REJECTED.equalsIgnoreCase(status)) return REJECTED;
        return DRAFT;
    }

    /**
     * Lấy mô tả tiếng Việt của trạng thái (phục vụ hiển thị giao diện).
     *
     * @param status mã trạng thái
     * @return mô tả tiếng Việt tương ứng
     */
    public static String getDisplayName(String status) {
        if (status == null) return "Không xác định";
        switch (normalize(status)) {
            case DRAFT: return "Bản nháp";
            case PENDING: return "Chờ duyệt";
            case APPROVED: return "Đã duyệt";
            case REJECTED: return "Từ chối";
            default: return "Không xác định";
        }
    }
}
