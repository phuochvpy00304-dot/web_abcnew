package com.abcnews.controller.admin;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.abcnews.dao.NewsDAO;
import com.abcnews.dao.CategoryDAO;
import com.abcnews.model.User;
import com.abcnews.model.News;
import com.abcnews.util.UserRole;

@WebServlet("/admin/news/*")
public class AdminNewsController extends HttpServlet {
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
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !UserRole.ADMIN.equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String pathInfo = request.getPathInfo();
        
        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                showPendingNews(request, response);
            } else if (pathInfo.equals("/all")) {
                showAllNews(request, response);
            } else if (pathInfo.equals("/approve")) {
                approveNews(request, response);
            } else if (pathInfo.equals("/reject")) {
                rejectNews(request, response);
            } else if (pathInfo.equals("/feature")) {
                toggleFeature(request, response);
            } else {
                showPendingNews(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Có lỗi xảy ra: " + e.getMessage());
            showPendingNews(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !UserRole.ADMIN.equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            if ("approve".equals(action)) {
                handleApproveNews(request, response);
            } else if ("reject".equals(action)) {
                handleRejectNews(request, response);
            } else if ("feature".equals(action)) {
                handleToggleFeature(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Có lỗi xảy ra: " + e.getMessage());
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/news");
    }
    
    private void showPendingNews(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<News> pendingNews = newsDAO.getPendingNews();
        request.setAttribute("newsList", pendingNews);
        request.setAttribute("pageTitle", "Duyệt tin tức - Admin");
        request.setAttribute("currentPage", "pending");
        request.getRequestDispatcher("/WEB-INF/views/admin/news-approval.jsp").forward(request, response);
    }
    
    private void showAllNews(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<News> allNews = newsDAO.getAllNews();
        request.setAttribute("newsList", allNews);
        request.setAttribute("pageTitle", "Quản lý tin tức - Admin");
        request.setAttribute("currentPage", "all");
        request.getRequestDispatcher("/WEB-INF/views/admin/news-management.jsp").forward(request, response);
    }
    
    private void approveNews(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int newsId = Integer.parseInt(request.getParameter("id"));
        News news = newsDAO.getNewsById(newsId);
        
        if (news != null && news.canApprove()) {
            User admin = (User) request.getSession().getAttribute("user");
            boolean success = newsDAO.approveNews(newsId, admin.getUserId());
            
            if (success) {
                request.getSession().setAttribute("success", "Đã duyệt tin tức thành công!");
            } else {
                request.getSession().setAttribute("error", "Có lỗi khi duyệt tin tức!");
            }
        } else {
            request.getSession().setAttribute("error", "Không thể duyệt tin tức này!");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/news");
    }
    
    private void rejectNews(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            request.getSession().setAttribute("error", "Không tìm thấy tin tức!");
            response.sendRedirect(request.getContextPath() + "/admin/news");
            return;
        }
        
        int newsId = Integer.parseInt(idParam);
        News news = newsDAO.getNewsById(newsId);
        
        if (news == null) {
            request.getSession().setAttribute("error", "Không tìm thấy tin tức!");
            response.sendRedirect(request.getContextPath() + "/admin/news");
            return;
        }
        
        if (!news.canReject()) {
            request.getSession().setAttribute("error", "Không thể từ chối tin tức này!");
            response.sendRedirect(request.getContextPath() + "/admin/news");
            return;
        }
        
        // Hiển thị form từ chối
        request.setAttribute("news", news);
        request.setAttribute("pageTitle", "Từ chối tin tức - Admin");
        request.getRequestDispatcher("/WEB-INF/views/admin/reject-news.jsp").forward(request, response);
    }
    
    private void toggleFeature(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int newsId = Integer.parseInt(request.getParameter("id"));
        boolean featured = Boolean.parseBoolean(request.getParameter("featured"));
        
        boolean success = newsDAO.setFeatured(newsId, featured);
        
        if (success) {
            String message = featured ? "Đã đặt tin nổi bật!" : "Đã bỏ tin nổi bật!";
            request.getSession().setAttribute("success", message);
        } else {
            request.getSession().setAttribute("error", "Có lỗi khi cập nhật!");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/news/all");
    }
    
    private void handleApproveNews(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int newsId = Integer.parseInt(request.getParameter("newsId"));
        User admin = (User) request.getSession().getAttribute("user");
        
        boolean success = newsDAO.approveNews(newsId, admin.getUserId());
        
        if (success) {
            request.getSession().setAttribute("success", "Đã duyệt tin tức thành công!");
        } else {
            request.getSession().setAttribute("error", "Có lỗi khi duyệt tin tức!");
        }
    }
    
    private void handleRejectNews(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int newsId = Integer.parseInt(request.getParameter("newsId"));
        String reason = request.getParameter("rejectionReason");

        // 🧑‍💼 Lấy ID của admin đang đăng nhập
        User admin = (User) request.getSession().getAttribute("loggedInUser");
        int adminId = (admin != null) ? admin.getUserId() : 0;

        boolean success = newsDAO.rejectNews(newsId, reason, adminId);

        if (success) {
            request.getSession().setAttribute("success", "✅ Đã từ chối tin tức!");
        } else {
            request.getSession().setAttribute("error", "❌ Có lỗi khi từ chối tin tức!");
        }

        // Quay lại trang danh sách tin chờ duyệt
        response.sendRedirect("admin/news-pending.jsp");
    }

    private void handleToggleFeature(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int newsId = Integer.parseInt(request.getParameter("newsId"));
        boolean featured = Boolean.parseBoolean(request.getParameter("featured"));
        
        boolean success = newsDAO.setFeatured(newsId, featured);
        
        if (success) {
            String message = featured ? "Đã đặt tin nổi bật!" : "Đã bỏ tin nổi bật!";
            request.getSession().setAttribute("success", message);
        } else {
            request.getSession().setAttribute("error", "Có lỗi khi cập nhật!");
        }
    }
}