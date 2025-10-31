package com.abcnews.controller.reporter;

import com.abcnews.dao.NewsDAO;
import com.abcnews.dao.CategoryDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/reporter/dashboard")
public class ReporterDashboardController extends HttpServlet {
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
        
        HttpSession session = request.getSession();
        com.abcnews.model.User user = (com.abcnews.model.User) session.getAttribute("user");
        
        if (user == null || !"REPORTER".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        // Lấy danh sách tin của phóng viên
        List<com.abcnews.model.News> newsList = newsDAO.getNewsByAuthor(user.getUserId());
        
        // Tính toán thống kê
        int totalNews = newsList.size();
        int publishedNews = (int) newsList.stream().filter(news -> "APPROVED".equals(news.getStatus())).count();
        
        // Lấy categories cho header
        List<com.abcnews.model.Category> categories = categoryDAO.getAllCategories();
        
        request.setAttribute("newsList", newsList);
        request.setAttribute("totalNews", totalNews);
        request.setAttribute("publishedNews", publishedNews);
        request.setAttribute("categories", categories);
        request.setAttribute("pageTitle", "Dashboard Phóng viên - ABC News");
        
        request.getRequestDispatcher("/WEB-INF/views/reporter/dashboard.jsp").forward(request, response);
    }
}