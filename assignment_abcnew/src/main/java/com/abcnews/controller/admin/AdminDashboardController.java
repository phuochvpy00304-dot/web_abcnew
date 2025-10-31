package com.abcnews.controller.admin;

import com.abcnews.dao.CategoryDAO;
import com.abcnews.dao.NewsDAO;
import com.abcnews.dao.SubscriberDAO;
import com.abcnews.dao.UserDAO;
import com.abcnews.model.User;
import com.abcnews.util.UserRole;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardController extends HttpServlet {
    private UserDAO userDAO;
    private NewsDAO newsDAO;
    private CategoryDAO categoryDAO;
    private SubscriberDAO subscriberDAO;
    
    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
        newsDAO = new NewsDAO();
        categoryDAO = new CategoryDAO();
        subscriberDAO = new SubscriberDAO();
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
        
        try {
            // Lấy thống kê cơ bản
            int totalUsers = getTotalUsers();
            int totalNews = getTotalNews();
            int pendingNews = getPendingNewsCount();
            int totalSubscribers = getTotalSubscribers();
            int todayNews = getTodayNewsCount();
            
            // Set attributes
            request.setAttribute("totalUsers", totalUsers);
            request.setAttribute("totalNews", totalNews);
            request.setAttribute("pendingNews", pendingNews);
            request.setAttribute("totalSubscribers", totalSubscribers);
            request.setAttribute("todayNews", todayNews);
            request.setAttribute("pageTitle", "Dashboard Admin - ABC News");
            
            // Forward to dashboard view
            request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Có lỗi xảy ra khi tải dashboard: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
        }
    }
    
    private int getTotalUsers() {
        try {
            return userDAO.getAllUsers().size();
        } catch (Exception e) {
            return 0;
        }
    }
    
    private int getTotalNews() {
        try {
            return newsDAO.getAllNews().size();
        } catch (Exception e) {
            return 0;
        }
    }
    
    private int getPendingNewsCount() {
        try {
            return newsDAO.getPendingNews().size();
        } catch (Exception e) {
            return 0;
        }
    }
    
    private int getTotalSubscribers() {
        try {
            return subscriberDAO.getTotalSubscribers();
        } catch (Exception e) {
            return 0;
        }
    }
    
    private int getTodayNewsCount() {
        try {
            return newsDAO.getTodayNewsCount();
        } catch (Exception e) {
            return 0;
        }
    }
}