package com.abcnews.controller.reporter;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.abcnews.dao.CategoryDAO;
import com.abcnews.dao.NewsDAO;
import com.abcnews.model.User;
import com.abcnews.util.NewsStatus;
import com.abcnews.model.News;
import com.abcnews.model.Category;


@WebServlet("/reporter/news/*")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,  // 1 MB
    maxFileSize = 1024 * 1024 * 5,        // 5 MB
    maxRequestSize = 1024 * 1024 * 10     // 10 MB
)
public class ReporterNewsController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private NewsDAO newsDAO;
    private CategoryDAO categoryDAO;
    
    @Override
    public void init() throws ServletException {
        newsDAO = new NewsDAO();
        categoryDAO = new CategoryDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // --- Thiết lập encoding ---
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // --- Kiểm tra đăng nhập & quyền ---
        if (user == null || !"REPORTER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // --- Xác định hành động người dùng ---
        String pathInfo = request.getPathInfo(); // ví dụ: /edit, /delete
        String action = request.getParameter("action"); // ví dụ: ?action=delete

        if (action == null) action = "";
        if (pathInfo == null) pathInfo = "";

        try {
            // Ưu tiên xử lý theo pathInfo
            switch (pathInfo) {

                // 🟢 Hiển thị danh sách tin tức của phóng viên
                case "":
                case "/":
                    if ("edit".equals(action)) {
                        showEditForm(request, response);
                    } else if ("delete".equals(action)) {
                        deleteNews(request, response);
                    } else {
                        showMyNews(request, response); // Trang dashboard
                    }
                    break;

                // 🟢 Tạo tin mới
                case "/new":
                case "/create":
                    showNewsForm(request, response);
                    break;

                // 🟡 Chỉnh sửa bài viết
                case "/edit":
                    showEditForm(request, response);
                    break;

                // 🔴 Xóa bài viết
                case "/delete":
                    deleteNews(request, response);
                    break;

                // 📨 Gửi tin chờ duyệt
                case "/submit":
                    submitNews(request, response);
                    break;

                // ❓Nếu không khớp route nào
                default:
                    showMyNews(request, response);
                    break;
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Có lỗi xảy ra: " + e.getMessage());
            showMyNews(request, response);
        }
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"REPORTER".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String action = request.getParameter("action");
        if (action.endsWith("/update")) {
            updateNews(request, response);
        }
        System.out.println("DEBUG: Received action = " + action);
        
        try {
            if ("create".equals(action)) {
                System.out.println("DEBUG: Handling create news");
                handleCreateNews(request, response, user);
            } else if ("update".equals(action)) {
                System.out.println("DEBUG: Handling update news");
                handleUpdateNews(request, response, user);
            } else if ("submit".equals(action)) {
                System.out.println("DEBUG: Handling submit news");
                handleSubmitNews(request, response, user);
            } else {
                System.out.println("DEBUG: Unknown action: " + action);
                session.setAttribute("error", "Hành động không hợp lệ: " + action);
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Có lỗi xảy ra: " + e.getMessage());
        }
        
        response.sendRedirect(request.getContextPath() + "/reporter/news");
    }
    
    private void showMyNews(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user == null) {
            System.out.println("DEBUG: No user in session, redirecting to login");
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        System.out.println("DEBUG: showMyNews called for user: " + user.getFullName());
        
        try {
            List<News> myNews = newsDAO.getNewsByAuthor(user.getUserId());
            List<Category> categories = categoryDAO.getAllCategories();
            
            System.out.println("DEBUG: Found " + myNews.size() + " news articles");
            System.out.println("DEBUG: Found " + categories.size() + " categories");
            
            request.setAttribute("newsList", myNews);
            request.setAttribute("categories", categories);
            request.setAttribute("pageTitle", "Bài viết của tôi - Phóng viên");
            
            request.getRequestDispatcher("/WEB-INF/views/reporter/news-list-minimal.jsp").forward(request, response);
        } catch (Exception e) {
            System.out.println("DEBUG: Error in showMyNews: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Có lỗi khi tải danh sách tin tức: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/error/500.jsp").forward(request, response);
        }
    }
    
    private void showNewsForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Category> categories = categoryDAO.getAllCategories();
        
        request.setAttribute("categories", categories);
        request.setAttribute("pageTitle", "Tạo bài viết mới - Phóng viên");
        request.setAttribute("action", "create");
        request.getRequestDispatcher("/WEB-INF/views/reporter/news-form.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int newsId = Integer.parseInt(request.getParameter("id"));
        User user = (User) request.getSession().getAttribute("user");
        
        News news = newsDAO.getNewsById(newsId);
        
        if (news == null || news.getAuthorId() != user.getUserId()) {
            request.getSession().setAttribute("error", "Không tìm thấy bài viết hoặc bạn không có quyền chỉnh sửa!");
            response.sendRedirect(request.getContextPath() + "/reporter/news");
            return;
        }
        
        if (!news.canEdit()) {
            request.getSession().setAttribute("error", "Bài viết này không thể chỉnh sửa!");
            response.sendRedirect(request.getContextPath() + "/reporter/news");
            return;
        }
        
        List<Category> categories = categoryDAO.getAllCategories();
        
        request.setAttribute("news", news);
        request.setAttribute("categories", categories);
        request.setAttribute("pageTitle", "Chỉnh sửa bài viết - Phóng viên");
        request.setAttribute("action", "update");
        request.getRequestDispatcher("/WEB-INF/views/reporter/news-form.jsp").forward(request, response);
    }
    
    private void deleteNews(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int newsId = Integer.parseInt(request.getParameter("id"));
        User user = (User) request.getSession().getAttribute("user");

        News news = newsDAO.getNewsById(newsId);

        if (news == null || news.getAuthorId() != user.getUserId()) {
            request.getSession().setAttribute("error", "Không tìm thấy bài viết hoặc bạn không có quyền xóa!");
            response.sendRedirect(request.getContextPath() + "/reporter/news");
            return;
        }

        if (!news.canEdit()) {
            request.getSession().setAttribute("error", "Bài viết này không thể xóa!");
            response.sendRedirect(request.getContextPath() + "/reporter/news");
            return;
        }

        boolean success = newsDAO.deleteNews(newsId);

        if (success) {
            request.getSession().setAttribute("success", "Đã xóa bài viết thành công!");
        } else {
            request.getSession().setAttribute("error", "Có lỗi khi xóa bài viết!");
        }

        response.sendRedirect(request.getContextPath() + "/reporter/news");
    }

    
    private void submitNews(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int newsId = Integer.parseInt(request.getParameter("id"));
        User user = (User) request.getSession().getAttribute("user");
        
        News news = newsDAO.getNewsById(newsId);
        
        if (news == null || news.getAuthorId() != user.getUserId()) {
            request.getSession().setAttribute("error", "Không tìm thấy bài viết!");
            response.sendRedirect(request.getContextPath() + "/reporter/news");
            return;
        }
        
        if (!news.canSubmit()) {
            request.getSession().setAttribute("error", "Bài viết này không thể gửi duyệt!");
            response.sendRedirect(request.getContextPath() + "/reporter/news");
            return;
        }
        
        boolean success = newsDAO.submitForApproval(newsId);
        
        if (success) {
            request.getSession().setAttribute("success", "Đã gửi bài viết để duyệt!");
        } else {
            request.getSession().setAttribute("error", "Có lỗi khi gửi bài viết!");
        }
        
        response.sendRedirect(request.getContextPath() + "/reporter/news");
    }
    
    private void handleCreateNews(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {
        System.out.println("DEBUG: handleCreateNews called");
        
        String title = request.getParameter("title");
        String summary = request.getParameter("summary");
        String content = request.getParameter("content");
        String imageUrl = request.getParameter("imageUrl");
        String categoryIdStr = request.getParameter("categoryId");
        
        System.out.println("DEBUG: title = " + title);
        System.out.println("DEBUG: categoryId = " + categoryIdStr);
        System.out.println("DEBUG: content length = " + (content != null ? content.length() : "null"));
        
        if (title == null || title.trim().isEmpty()) {
            request.getSession().setAttribute("error", "Tiêu đề không được để trống!");
            return;
        }
        
        if (content == null || content.trim().isEmpty()) {
            request.getSession().setAttribute("error", "Nội dung không được để trống!");
            return;
        }
        
        if (categoryIdStr == null || categoryIdStr.trim().isEmpty()) {
            request.getSession().setAttribute("error", "Vui lòng chọn danh mục!");
            return;
        }
        
        int categoryId;
        try {
            categoryId = Integer.parseInt(categoryIdStr);
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("error", "Danh mục không hợp lệ!");
            return;
        }
        
        News news = new News(title, summary, content, imageUrl, categoryId, user.getUserId());

     //  khi phóng viên đăng tin, tin sẽ ở trạng thái chờ duyệt
        news.setStatus(NewsStatus.PENDING);
        System.out.println("DEBUG: Creating news with categoryId = " + categoryId);
        
        boolean success = newsDAO.createNews(news);
        System.out.println("DEBUG: Create result = " + success);
        
        if (success) {
            request.getSession().setAttribute("success", "Đã tạo bài viết thành công!");
        } else {
            request.getSession().setAttribute("error", "Có lỗi khi tạo bài viết!");
        }
    }
    
    

    private void updateNews(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setCharacterEncoding("UTF-8");
            User user = (User) request.getSession().getAttribute("user");
            int newsId = Integer.parseInt(request.getParameter("newsId"));
            String title = request.getParameter("title");
            String content = request.getParameter("content");
            int categoryId = Integer.parseInt(request.getParameter("categoryId"));
            String imageUrl = request.getParameter("imageUrl");

            News news = newsDAO.getNewsById(newsId);

            if (news == null || news.getAuthorId() != user.getUserId()) {
                request.getSession().setAttribute("error", "Không thể cập nhật bài viết này!");
                response.sendRedirect(request.getContextPath() + "/reporter/news");
                return;
            }

            // Cập nhật thông tin
            news.setTitle(title);
            news.setContent(content);
            news.setCategoryId(categoryId);
            news.setImageUrl(imageUrl);
            news.setStatus("DRAFT"); // hoặc giữ nguyên status cũ nếu bạn muốn

            boolean success = newsDAO.updateNews(news);

            if (success) {
                request.getSession().setAttribute("message", "Cập nhật bài viết thành công!");
            } else {
                request.getSession().setAttribute("error", "Cập nhật thất bại!");
            }

            response.sendRedirect(request.getContextPath() + "/reporter/news");

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("error", "Lỗi khi cập nhật: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/reporter/news");
        }
    }


    private void handleUpdateNews(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {
        int newsId = Integer.parseInt(request.getParameter("newsId"));
        String title = request.getParameter("title");
        String summary = request.getParameter("summary");
        String content = request.getParameter("content");
        String imageUrl = request.getParameter("imageUrl");
        int categoryId = Integer.parseInt(request.getParameter("categoryId"));
        
        News existingNews = newsDAO.getNewsById(newsId);
        
        if (existingNews == null || existingNews.getAuthorId() != user.getUserId()) {
            request.getSession().setAttribute("error", "Không có quyền chỉnh sửa bài viết này!");
            return;
        }
        
        if (!existingNews.canEdit()) {
            request.getSession().setAttribute("error", "Bài viết này không thể chỉnh sửa!");
            return;
        }
        
        existingNews.setTitle(title);
        existingNews.setSummary(summary);
        existingNews.setContent(content);
        existingNews.setImageUrl(imageUrl);
        existingNews.setCategoryId(categoryId);
        
        boolean success = newsDAO.updateNews(existingNews);
        
        if (success) {
            request.getSession().setAttribute("success", "Đã cập nhật bài viết thành công!");
        } else {
            request.getSession().setAttribute("error", "Có lỗi khi cập nhật bài viết!");
        }
    }
    
    private void handleSubmitNews(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {
        int newsId = Integer.parseInt(request.getParameter("newsId"));
        
        News news = newsDAO.getNewsById(newsId);
        
        if (news == null || news.getAuthorId() != user.getUserId()) {
            request.getSession().setAttribute("error", "Không có quyền gửi bài viết này!");
            return;
        }
        
        // 🔹 DEBUG: xem id bài viết được gửi duyệt
        System.out.println("DEBUG: Submit newsId = " + newsId);
        
        boolean success = newsDAO.submitForApproval(newsId);
        
        // 🔹 DEBUG: xem kết quả truy vấn update
        System.out.println("DEBUG: Submit result = " + success);
        
        if (success) {
            request.getSession().setAttribute("success", "Đã gửi bài viết để duyệt!");
        } else {
            request.getSession().setAttribute("error", "Có lỗi khi gửi bài viết!");
        }
    }

}