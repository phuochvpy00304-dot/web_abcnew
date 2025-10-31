package com.abcnews.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.abcnews.dao.CategoryDAO;
import com.abcnews.dao.NewsDAO;
import com.abcnews.dao.UserDAO;
import com.abcnews.model.User;
import com.abcnews.model.News;
import com.abcnews.model.Category;

@WebServlet("/test-news")
public class TestNewsController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        // Setup test user if not exists
        if (user == null) {
            try {
                UserDAO userDAO = new UserDAO();
                user = userDAO.authenticate("reporter1", "reporter123");
                if (user != null) {
                    session.setAttribute("user", user);
                    System.out.println("DEBUG: Test user set: " + user.getFullName());
                }
            } catch (Exception e) {
                System.out.println("DEBUG: Error setting up test user: " + e.getMessage());
                e.printStackTrace();
            }
        }
        
        if (user == null || !"REPORTER".equals(user.getRole())) {
            response.getWriter().write("<h1>Error: No reporter user found</h1>");
            return;
        }
        
        try {
            System.out.println("DEBUG: Loading news for user: " + user.getFullName());
            
            NewsDAO newsDAO = new NewsDAO();
            CategoryDAO categoryDAO = new CategoryDAO();
            
            List<News> myNews = newsDAO.getNewsByAuthor(user.getUserId());
            List<Category> categories = categoryDAO.getAllCategories();
            
            System.out.println("DEBUG: Found " + myNews.size() + " news articles");
            System.out.println("DEBUG: Found " + categories.size() + " categories");
            
            request.setAttribute("newsList", myNews);
            request.setAttribute("categories", categories);
            request.setAttribute("pageTitle", "Test News List");
            
            request.getRequestDispatcher("/WEB-INF/views/reporter/news-list-simple.jsp").forward(request, response);
            
        } catch (Exception e) {
            System.out.println("DEBUG: Error in test controller: " + e.getMessage());
            e.printStackTrace();
            
            response.getWriter().write("<h1>Error: " + e.getMessage() + "</h1>");
            response.getWriter().write("<pre>");
            e.printStackTrace(response.getWriter());
            response.getWriter().write("</pre>");
        }
    }
}