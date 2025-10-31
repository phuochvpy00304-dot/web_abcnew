package com.abcnews.dao;

import com.abcnews.model.News;
import com.abcnews.util.NewsStatus;
import java.sql.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object cho bảng NEWS.
 * Hỗ trợ các thao tác cho độc giả, phóng viên và admin.
 */
public class NewsDAO {

    // =====================================================
    // METHODS CHO ĐỘC GIẢ
    // =====================================================
	/** Lấy tất cả tin đã được duyệt và xuất bản */
    public List<News> getAllPublishedNews() {
        List<News> newsList = new ArrayList<>();
        String sql = """
            SELECT n.*, c.category_name, u.full_name AS author_name
            FROM news n
            JOIN categories c ON n.category_id = c.category_id
            JOIN users u ON n.author_id = u.user_id
            WHERE n.status = 'APPROVED' AND n.published = 1
            ORDER BY n.created_at DESC
        """;
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) newsList.add(mapResultSetToNews(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return newsList;
    }

    /** Lấy tin nổi bật */
    public List<News> getFeaturedNews() {
        List<News> newsList = new ArrayList<>();
        String sql = """
            SELECT n.*, c.category_name, u.full_name AS author_name
            FROM news n
            JOIN categories c ON n.category_id = c.category_id
            JOIN users u ON n.author_id = u.user_id
            WHERE n.status = 'APPROVED' AND n.published = 1 AND n.is_featured = 1
            ORDER BY n.created_at DESC
        """;
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) newsList.add(mapResultSetToNews(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return newsList;
    }

    /** Lấy tin theo chuyên mục */
    public List<News> getNewsByCategory(int categoryId) {
        List<News> list = new ArrayList<>();
        String sql = """
            SELECT n.*, c.category_name, u.full_name AS author_name
            FROM news n
            JOIN categories c ON n.category_id = c.category_id
            JOIN users u ON n.author_id = u.user_id
            WHERE n.category_id = ? AND n.status = 'APPROVED' AND n.published = 1
            ORDER BY n.created_at DESC
        """;
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, categoryId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapResultSetToNews(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    /** Tăng lượt xem */
    public boolean incrementViewCount(int newsId) {
        String sql = "UPDATE news SET view_count = view_count + 1 WHERE news_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, newsId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /** Lấy tin chi tiết */
    public News getNewsById(int newsId) {
        String sql = """
            SELECT n.*, c.category_name, u.full_name AS author_name
            FROM news n
            JOIN categories c ON n.category_id = c.category_id
            JOIN users u ON n.author_id = u.user_id
            WHERE n.news_id = ?
        """;
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, newsId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapResultSetToNews(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    /** Tìm kiếm nâng cao */
    public List<News> searchNews(String keyword) {
        List<News> list = new ArrayList<>();
        String sql = """
            SELECT n.*, c.category_name, u.full_name AS author_name
            FROM news n
            JOIN categories c ON n.category_id = c.category_id
            JOIN users u ON n.author_id = u.user_id
            WHERE n.status = 'APPROVED' AND n.published = 1
            AND (n.title LIKE ? OR n.summary LIKE ? OR n.content LIKE ?)
            ORDER BY n.created_at DESC
        """;
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String pattern = "%" + keyword + "%";
            ps.setString(1, pattern);
            ps.setString(2, pattern);
            ps.setString(3, pattern);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapResultSetToNews(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // =====================================================
    // =============== PHÓNG VIÊN (REPORTER) ===============
    // =====================================================

    public List<News> getNewsByAuthor(int authorId) {
        List<News> list = new ArrayList<>();
        String sql = """
            SELECT n.*, c.category_name, u.full_name AS author_name
            FROM news n
            JOIN categories c ON n.category_id = c.category_id
            JOIN users u ON n.author_id = u.user_id
            WHERE n.author_id = ?
            ORDER BY n.created_at DESC
        """;
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, authorId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapResultSetToNews(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean createNews(News news) {
    	 String sql = "INSERT INTO news (title, summary, content, image_url, category_id, author_id, status, created_at) "
                 + "VALUES (?, ?, ?, ?, ?, ?, ?, GETDATE())";

      try (Connection conn = DatabaseConnection.getConnection();
           PreparedStatement stmt = conn.prepareStatement(sql)) {

          stmt.setString(1, news.getTitle());
          stmt.setString(2, news.getSummary());
          stmt.setString(3, news.getContent());
          stmt.setString(4, news.getImageUrl());
          stmt.setInt(5, news.getCategoryId());
          stmt.setInt(6, news.getAuthorId());
          stmt.setString(7, news.getStatus().toString());

          return stmt.executeUpdate() > 0;
      } catch (SQLException e) {
          e.printStackTrace();
          return false;
      }
    }

    public boolean updateNews(News n) {
        String sql = "UPDATE news SET title=?, summary=?, content=?, image_url=? WHERE news_id=?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, n.getTitle());
            ps.setString(2, n.getSummary());
            ps.setString(3, n.getContent());
            ps.setString(4, n.getImageUrl());
            ps.setInt(5, n.getNewsId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean submitForApproval(int newsId) {
    	  String sql = "UPDATE news SET status = 'PENDING', submitted_at = GETDATE() WHERE news_id = ?";
    	    try (Connection conn = DatabaseConnection.getConnection();
    	         PreparedStatement stmt = conn.prepareStatement(sql)) {
    	        stmt.setInt(1, newsId);
    	        return stmt.executeUpdate() > 0;
    	    } catch (SQLException e) {
    	        e.printStackTrace();
    	        return false;
    	    }
    }

    // =====================================================
    // ================= ADMIN FUNCTIONS ===================
    // =====================================================

    /** Lấy danh sách bài chờ duyệt */
    public List<News> getPendingNews1() {
        List<News> list = new ArrayList<>();
        String sql = """
            SELECT n.*, c.category_name, u.full_name AS author_name
            FROM news n
            JOIN categories c ON n.category_id = c.category_id
            JOIN users u ON n.author_id = u.user_id
            WHERE n.status='PENDING'
            ORDER BY n.created_at DESC
        """;
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapResultSetToNews(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    /** Phê duyệt bài viết */
    public boolean approveNews11(int newsId, int adminId) {
        String sql = """
            UPDATE news
            SET status='APPROVED', approved_by=?, approved_at=GETDATE(), published=1
            WHERE news_id=? AND status='PENDING'
        """;
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, adminId);
            ps.setInt(2, newsId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /** Từ chối bài viết */
    public boolean rejectNews11(int newsId, String reason, int adminId) {
        String sql = """
            UPDATE news
            SET status='REJECTED', rejection_reason=?, approved_by=?, approved_at=GETDATE()
            WHERE news_id=? AND status='PENDING'
        """;
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, reason);
            ps.setInt(2, adminId);
            ps.setInt(3, newsId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /** Đếm số bài đăng hôm nay */
    public int getTodayNewsCount1() {
        String sql = "SELECT COUNT(*) FROM news WHERE CAST(created_at AS DATE) = CAST(GETDATE() AS DATE)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    /** Đặt / bỏ nổi bật */
    public boolean setFeatured1(int newsId, boolean featured) {
        String sql = "UPDATE news SET is_featured=?, updated_at=GETDATE() WHERE news_id=?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setBoolean(1, featured);
            ps.setInt(2, newsId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // =====================================================
    // ================= PAGINATION ========================
    // =====================================================

    public List<News> getNewsByPage(int offset, int limit) {
        List<News> list = new ArrayList<>();
        String sql = """
            SELECT n.*, c.category_name, u.full_name AS author_name
            FROM news n
            JOIN categories c ON n.category_id = c.category_id
            JOIN users u ON n.author_id = u.user_id
            WHERE n.status='APPROVED'
            ORDER BY n.created_at DESC
            OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
        """;
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, offset);
            ps.setInt(2, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapResultSetToNews(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // =====================================================
    // ================ MAPPING FUNCTION ===================
    // =====================================================

    private News mapResultSetToNews(ResultSet rs) throws SQLException {
        News n = new News();
        n.setNewsId(rs.getInt("news_id"));
        n.setTitle(rs.getString("title"));
        n.setSummary(rs.getString("summary"));
        n.setContent(rs.getString("content"));
        n.setImageUrl(rs.getString("image_url"));
        n.setCategoryId(rs.getInt("category_id"));
        n.setCategoryName(rs.getString("category_name"));
        n.setAuthorId(rs.getInt("author_id"));
        n.setAuthorName(rs.getString("author_name"));
        n.setStatus(rs.getString("status"));
        n.setFeatured(rs.getBoolean("is_featured"));
        n.setPublished(rs.getBoolean("published"));
        n.setViewCount(rs.getInt("view_count"));
        n.setCreatedAt(rs.getTimestamp("created_at"));
        n.setUpdatedAt(rs.getTimestamp("updated_at"));
        n.setPublishedAt(rs.getTimestamp("published_at"));
        n.setRejectionReason(rs.getString("rejection_reason"));
        n.setApprovedBy(rs.getInt("approved_by"));
        n.setApprovedAt(rs.getTimestamp("approved_at"));
        return n;
    }


    // =====================================================
    // ADMIN FUNCTIONS
    // =====================================================

    /**
     * ✅ Phê duyệt bài viết
     * @param newsId  ID bài viết
     * @param adminId ID quản trị viên phê duyệt
     * @return true nếu thành công
     */
    public boolean approveNews(int newsId, int adminId) {
        String sql = """
                UPDATE news
                SET status = 'APPROVED',
                    approved_by = ?,
                    approved_at = GETDATE(),
                    rejection_reason = NULL
                WHERE news_id = ? AND status IN ('PENDING', 'REJECTED', 'DRAFT')
                """;

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, adminId);
            ps.setInt(2, newsId);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * ❌ Từ chối bài viết với lý do
     * @param newsId ID bài viết
     * @param reason Lý do từ chối
     * @param adminId ID quản trị viên từ chối
     * @return true nếu thành công
     */
    public boolean rejectNews(int newsId, String reason, int adminId) {
        String sql = "UPDATE News SET status = ?, rejectionReason = ?, approvedBy = ?, approvedAt = GETDATE(), updatedAt = GETDATE() WHERE newsId = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "REJECTED");
            ps.setString(2, reason);
            ps.setInt(3, adminId);
            ps.setInt(4, newsId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * 🕓 Chuyển bài về trạng thái chờ duyệt (PENDING)
     */
    public boolean markPending(int newsId) {
        String sql = """
                UPDATE news
                SET status = 'PENDING', rejection_reason = NULL
                WHERE news_id = ? AND status IN ('DRAFT', 'REJECTED')
                """;

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, newsId);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * 🧹 Xoá bài viết (chỉ admin)
     */
    public boolean deleteNews(int newsId) {
        String sql = "DELETE FROM news WHERE news_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, newsId);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }


    // =====================================================
    // TÌM KIẾM & PHÂN TRANG
    // =====================================================

    /**
     * 🔍 Tìm kiếm bài viết (cho admin)
     * @param keyword   Từ khoá tìm theo tiêu đề / nội dung / tác giả
     * @param status    Trạng thái (có thể null)
     * @param offset    Dòng bắt đầu
     * @param limit     Số lượng dòng mỗi trang
     */
    public List<News> searchNews(String keyword, String status, int offset, int limit) {
        List<News> list = new ArrayList<>();

        StringBuilder sql = new StringBuilder("""
            SELECT n.*, c.category_name, u.full_name AS author_name
            FROM news n
            LEFT JOIN categories c ON n.category_id = c.category_id
            LEFT JOIN users u ON n.author_id = u.user_id
            WHERE 1=1
        """);

        if (keyword != null && !keyword.isEmpty()) {
            sql.append(" AND (n.title LIKE ? OR n.summary LIKE ? OR u.full_name LIKE ?)");
        }
        if (status != null && !status.isEmpty()) {
            sql.append(" AND n.status = ?");
        }
        sql.append(" ORDER BY n.created_at DESC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            int idx = 1;
            if (keyword != null && !keyword.isEmpty()) {
                String kw = "%" + keyword + "%";
                ps.setString(idx++, kw);
                ps.setString(idx++, kw);
                ps.setString(idx++, kw);
            }
            if (status != null && !status.isEmpty()) {
                ps.setString(idx++, status);
            }
            ps.setInt(idx++, offset);
            ps.setInt(idx++, limit);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToNews(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    /**
     * 🔢 Đếm tổng số bài viết phù hợp (cho phân trang)
     */
    public int countSearchResults(String keyword, String status) {
        StringBuilder sql = new StringBuilder("""
            SELECT COUNT(*) AS total
            FROM news n
            LEFT JOIN users u ON n.author_id = u.user_id
            WHERE 1=1
        """);

        if (keyword != null && !keyword.isEmpty()) {
            sql.append(" AND (n.title LIKE ? OR n.summary LIKE ? OR u.full_name LIKE ?)");
        }
        if (status != null && !status.isEmpty()) {
            sql.append(" AND n.status = ?");
        }

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            int idx = 1;
            if (keyword != null && !keyword.isEmpty()) {
                String kw = "%" + keyword + "%";
                ps.setString(idx++, kw);
                ps.setString(idx++, kw);
                ps.setString(idx++, kw);
            }
            if (status != null && !status.isEmpty()) {
                ps.setString(idx++, status);
            }

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * 🧭 Phân trang cơ bản (pageIndex bắt đầu từ 1)
     */
    public List<News> getPaginatedNews(int pageIndex, int pageSize) {
        int offset = (pageIndex - 1) * pageSize;
        List<News> list = new ArrayList<>();
        String sql = """
            SELECT n.*, c.category_name, u.full_name AS author_name
            FROM news n
            LEFT JOIN categories c ON n.category_id = c.category_id
            LEFT JOIN users u ON n.author_id = u.user_id
            ORDER BY n.created_at DESC
            OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
        """;

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, offset);
            ps.setInt(2, pageSize);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(mapResultSetToNews(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }
    /**
     * 🕒 Lấy tất cả bài viết đang chờ duyệt (PENDING)
     * @return danh sách bài viết
     */
    public List<News> getPendingNews() {
        List<News> list = new ArrayList<>();
        String sql = """
            SELECT n.*, c.category_name, u.full_name AS author_name
            FROM news n
            LEFT JOIN categories c ON n.category_id = c.category_id
            LEFT JOIN users u ON n.author_id = u.user_id
            WHERE n.status = 'PENDING'
            ORDER BY n.created_at DESC
        """;

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToNews(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }
    /**
     * 🧠 Hàm dùng chung để map ResultSet sang đối tượng News
     */
    public News getNewsById1(int id) {
        String sql = "SELECT * FROM news WHERE news_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    News n = new News();
                    n.setNewsId(rs.getInt("news_id"));
                    n.setTitle(rs.getString("title"));
                    n.setSummary(rs.getString("summary"));
                    n.setContent(rs.getString("content"));
                    n.setCategoryId(rs.getInt("category_id"));
                    n.setImageUrl(rs.getString("image_url"));
                    n.setStatus(rs.getString("status"));
                    return n;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    /**
     * Lấy danh sách tin có lượt xem nhiều nhất
     * @param limit Số lượng tin cần lấy
     * @return Danh sách tin nổi bật theo lượt xem
     */
    public List<News> getMostViewedNews(int limit) {
        List<News> newsList = new ArrayList<>();
        String sql = """
            SELECT TOP (?) n.*, c.category_name, u.full_name AS author_name
            FROM news n
            JOIN categories c ON n.category_id = c.category_id
            JOIN users u ON n.author_id = u.user_id
            WHERE n.status = 'APPROVED' AND n.published = 1
            ORDER BY n.view_count DESC, n.created_at DESC
        """;

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, limit);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                newsList.add(mapResultSetToNews(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return newsList;
    }

    /**
     * 🧠 Hàm dùng chung để map ResultSet sang đối tượng News
     */
    private News mapResultSetToNewsFull(ResultSet rs) throws SQLException {
        News news = new News();

        news.setNewsId(rs.getInt("news_id"));
        news.setTitle(rs.getString("title"));
        news.setSummary(rs.getString("summary"));
        news.setContent(rs.getString("content"));
        news.setImageUrl(rs.getString("image_url"));
        news.setCategoryId(rs.getInt("category_id"));
        news.setAuthorId(rs.getInt("author_id"));
        news.setCategoryName(rs.getString("category_name"));
        news.setAuthorName(rs.getString("author_name"));
        news.setStatus(rs.getString("status"));
        news.setFeatured(rs.getBoolean("is_featured"));
        news.setPublished(rs.getBoolean("published"));
        news.setViewCount(rs.getInt("view_count"));

        Timestamp createdTs = rs.getTimestamp("created_at");
        if (createdTs != null) news.setCreatedAt(createdTs);

        Timestamp updatedTs = rs.getTimestamp("updated_at");
        if (updatedTs != null) news.setUpdatedAt(updatedTs);

        Timestamp publishedAt = rs.getTimestamp("published_at");
        if (publishedAt != null) news.setPublishedAt(publishedAt);

        Timestamp approvedAt = rs.getTimestamp("approved_at");
        if (approvedAt != null) news.setApprovedAt(approvedAt);

        int approvedBy = rs.getInt("approved_by");
        if (!rs.wasNull()) news.setApprovedBy(approvedBy);

        news.setRejectionReason(rs.getString("rejection_reason"));
        return news;
    }
    /** 
     * Lấy tất cả bài viết (dành cho Admin)
     * Bao gồm cả DRAFT, PENDING, APPROVED, REJECTED
     */
    public List<News> getAllNews() {
        List<News> list = new ArrayList<>();
        String sql = """
            SELECT n.*, c.category_name, u.full_name AS author_name
            FROM news n
            JOIN categories c ON n.category_id = c.category_id
            JOIN users u ON n.author_id = u.user_id
            ORDER BY n.created_at DESC
        """;
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) list.add(mapResultSetToNews(rs));

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    /**
     * Lấy danh sách tin mới nhất (theo thời gian tạo)
     * @param limit Số lượng tin cần lấy
     * @return Danh sách tin mới nhất (đã duyệt & đã xuất bản)
     */
    public List<News> getLatestNews(int limit) {
        List<News> newsList = new ArrayList<>();
        String sql = """
            SELECT TOP (?) n.*, c.category_name, u.full_name AS author_name
            FROM news n
            JOIN categories c ON n.category_id = c.category_id
            JOIN users u ON n.author_id = u.user_id
            WHERE n.status = 'APPROVED' AND n.published = 1
            ORDER BY n.created_at DESC
        """;

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, limit);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                newsList.add(mapResultSetToNews(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return newsList;
    }

  
    /**
     * 📅 Lấy số lượng bài viết được tạo trong ngày hôm nay
     */
    public int getTodayNewsCount() {
        String sql = """
            SELECT COUNT(*) AS count
            FROM news
            WHERE CAST(created_at AS DATE) = CAST(GETDATE() AS DATE)
        """;

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getInt("count");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }
    /**
     * Cập nhật trạng thái "nổi bật" (featured) cho bài viết.
     *
     * @param newsId   ID của bài viết cần cập nhật
     * @param featured true nếu muốn đánh dấu nổi bật, false nếu muốn bỏ
     * @return true nếu cập nhật thành công, false nếu thất bại
     */
    public boolean setFeatured(int newsId, boolean featured) {
        String sql = "UPDATE news SET featured = ?, updated_at = GETDATE() WHERE news_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setBoolean(1, featured);
            ps.setInt(2, newsId);
            
            int rows = ps.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
 // =====================================================
 // ADMIN FUNCTIONS
 // =====================================================

 /**
  * ✅ Phê duyệt bài viết (chuyển sang trạng thái APPROVED)
  */
 public boolean approveNews1(int newsId, int adminId) {
     String sql = """
             UPDATE news
             SET status = 'APPROVED',
                 approved_by = ?,
                 approved_at = GETDATE(),
                 rejection_reason = NULL,
                 updated_at = GETDATE()
             WHERE news_id = ? AND status = 'PENDING'
             """;
     try (Connection conn = DatabaseConnection.getConnection();
          PreparedStatement ps = conn.prepareStatement(sql)) {

         ps.setInt(1, adminId);
         ps.setInt(2, newsId);

         return ps.executeUpdate() > 0;
     } catch (SQLException e) {
         e.printStackTrace();
         return false;
     }
 }

 /**
  * ❌ Từ chối bài viết (lưu lý do & người từ chối)
  */
 public boolean rejectNews1(int newsId, String reason, int adminId) {
     String sql = """
             UPDATE news
             SET status = 'REJECTED',
                 rejection_reason = ?,
                 approved_by = ?,
                 approved_at = GETDATE(),
                 updated_at = GETDATE()
             WHERE news_id = ? AND status = 'PENDING'
             """;
     try (Connection conn = DatabaseConnection.getConnection();
          PreparedStatement ps = conn.prepareStatement(sql)) {

         ps.setString(1, reason);
         ps.setInt(2, adminId);
         ps.setInt(3, newsId);

         return ps.executeUpdate() > 0;
     } catch (SQLException e) {
         e.printStackTrace();
         return false;
     }
 }

 /**
  * 📢 Đặt hoặc gỡ xuất bản bài viết (đã được duyệt)
  */
 public boolean publishNews(int newsId, boolean published) {
     String sql = """
             UPDATE news
             SET published = ?, 
                 updated_at = GETDATE()
             WHERE news_id = ? AND status = 'APPROVED'
             """;
     try (Connection conn = DatabaseConnection.getConnection();
          PreparedStatement ps = conn.prepareStatement(sql)) {

         ps.setBoolean(1, published);
         ps.setInt(2, newsId);

         return ps.executeUpdate() > 0;
     } catch (SQLException e) {
         e.printStackTrace();
         return false;
     }
 }
//=====================================================
//PUBLIC METHODS – COMMON (Reader + Reporter + Admin)
//=====================================================

/**
* Tăng lượt xem cho bài viết (khi người đọc xem chi tiết)
*/
public boolean incrementViewCount1(int newsId) {
  String sql = "UPDATE news SET view_count = view_count + 1 WHERE news_id = ?";

  try (Connection conn = DatabaseConnection.getConnection();
       PreparedStatement stmt = conn.prepareStatement(sql)) {

      stmt.setInt(1, newsId);
      return stmt.executeUpdate() > 0;

  } catch (SQLException e) {
      e.printStackTrace();
      return false;
  }
}

/**
* Lấy danh sách tin tức cùng chuyên mục (hiển thị 'tin liên quan')
*/
public List<News> getNewsByCategory1(int categoryId) {
  List<News> newsList = new ArrayList<>();
  String sql = """
          SELECT n.*, c.category_name, u.full_name AS author_name
          FROM news n
          JOIN categories c ON n.category_id = c.category_id
          JOIN users u ON n.author_id = u.user_id
          WHERE n.category_id = ? AND n.status = 'APPROVED' AND n.published = 1
          ORDER BY n.created_at DESC
          """;

  try (Connection conn = DatabaseConnection.getConnection();
       PreparedStatement stmt = conn.prepareStatement(sql)) {

      stmt.setInt(1, categoryId);
      try (ResultSet rs = stmt.executeQuery()) {
          while (rs.next()) {
              newsList.add(mapResultSetToNews(rs));
          }
      }

  } catch (SQLException e) {
      e.printStackTrace();
  }
  return newsList;
}
//Cập nhật trạng thái của bài viết (ví dụ: DRAFT → PENDING → APPROVED → REJECTED)
public boolean updateStatus(int newsId, String status) {
 String sql = "UPDATE news SET status = ?, updated_at = GETDATE() WHERE news_id = ?";
 try (Connection conn = DatabaseConnection.getConnection();
      PreparedStatement ps = conn.prepareStatement(sql)) {
     ps.setString(1, status);
     ps.setInt(2, newsId);
     return ps.executeUpdate() > 0;
 } catch (SQLException e) {
     e.printStackTrace();
     return false;
 }
}
public List<News> getApprovedNews() {
    List<News> list = new ArrayList<>();
    String sql = "SELECT news_id, title, summary, image_url, published_at, view_count "
               + "FROM news WHERE status = 'APPROVED' ORDER BY published_at DESC";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            News n = new News();
            n.setNewsId(rs.getInt("news_id"));
            n.setTitle(rs.getString("title"));
            n.setSummary(rs.getString("summary"));
            n.setImageUrl(rs.getString("image_url"));
            n.setPublishedAt(rs.getTimestamp("published_at"));
            n.setViewCount(rs.getInt("view_count"));

            Timestamp ts = rs.getTimestamp("published_at");
            if (ts != null) {
                n.setFormattedCreatedAt(new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(ts));
            }

            list.add(n);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}
//✅ Thêm hàm này nếu bạn muốn gọi getLatestNews() mà không cần tham số
public List<News> getLatestNews() {
 return getLatestNews(5); // mặc định lấy 5 tin mới nhất
}
/**
 * Lấy danh sách tin phổ biến (xếp theo lượt xem giảm dần)
 */
public List<News> getPopularNews() {
    List<News> list = new ArrayList<>();
    String sql = "SELECT * FROM news WHERE status = 'APPROVED' ORDER BY view_count DESC";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            News n = new News();
            n.setNewsId(rs.getInt("news_id"));
            n.setTitle(rs.getString("title"));
            n.setSummary(rs.getString("summary"));
            n.setImageUrl(rs.getString("image_url"));
            n.setViewCount(rs.getInt("view_count"));
            n.setPublishedAt(rs.getTimestamp("published_at"));

            // Hiển thị ngày đăng đẹp hơn
            if (rs.getTimestamp("published_at") != null) {
                n.setFormattedCreatedAt(
                    new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm")
                    .format(rs.getTimestamp("published_at"))
                );
            } else {
                n.setFormattedCreatedAt("");
            }

            list.add(n);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}

}