package com.abcnews.controller.reader;

import com.abcnews.dao.CategoryDAO;
import com.abcnews.dao.NewsDAO;
import com.abcnews.dao.SubscriberDAO;
import com.abcnews.model.News;
import com.abcnews.model.Category;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet({ "/", "/home", "/reader", "/reader/*" })
public class ReaderHomeController extends HttpServlet {
    private NewsDAO newsDAO;
    private CategoryDAO categoryDAO;
    private SubscriberDAO subscriberDAO;

    @Override
    public void init() throws ServletException {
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

        String pathInfo = request.getPathInfo();
        String servletPath = request.getServletPath();
        
        try {
            // ✅ Luôn load danh mục
            List<Category> categories = categoryDAO.getAllCategories();
            request.setAttribute("categories", categories);
            
            // ✅ Điều hướng theo đường dẫn
            if (pathInfo == null || pathInfo.equals("/") || servletPath.equals("/") || servletPath.equals("/home")) {
                showHomePage(request, response);
            } else if (servletPath.equals("/reader")) {
                if (pathInfo == null || pathInfo.equals("/")) {
                    showHomePage(request, response);
                } else if (pathInfo.equals("/latest")) {
                    showLatestNews(request, response);
                } else if (pathInfo.equals("/featured")) {
                    showFeaturedNews(request, response);
                } else if (pathInfo.equals("/popular")) {
                    showPopularNews(request, response);
                } else if (pathInfo.equals("/category")) {
                    showNewsByCategory(request, response);
                } else if (pathInfo.equals("/search")) {
                    showSearchResults(request, response);
                } else if (pathInfo.equals("/approved")) {
                    showApprovedNews(request, response); // ✅ Thêm mới
                } else if (pathInfo.equals("/subscribe")) {
                    handleSubscription(request, response);
                } else {
                    showHomePage(request, response);
                }
            } else {
                showHomePage(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Có lỗi xảy ra khi tải trang: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/reader/home.jsp").forward(request, response);
        }
    }
    
    private void showHomePage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<News> allNews = newsDAO.getLatestNews(6); // hoặc getAllNews()
            List<News> approvedNews = newsDAO.getApprovedNews();
            List<News> featuredNews = newsDAO.getFeaturedNews();
            List<News> popularNews = newsDAO.getPopularNews();
            List<Category> categories = categoryDAO.getAllCategories();

            request.setAttribute("allNews", allNews);
            request.setAttribute("approvedNews", approvedNews);
            request.setAttribute("featuredNews", featuredNews);
            request.setAttribute("popularNews", popularNews);
            request.setAttribute("categories", categories);

            request.getRequestDispatcher("/WEB-INF/views/reader/home.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }



    // ✅ Trang hiển thị toàn bộ tin đã duyệt
    private void showApprovedNews(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<News> approvedNews = newsDAO.getApprovedNews();

        request.setAttribute("newsList", approvedNews);
        request.setAttribute("pageTitle", "Tin đã duyệt - ABC News");
        request.setAttribute("currentMenu", "approved");

        request.getRequestDispatcher("/WEB-INF/views/reader/news-list.jsp").forward(request, response);
    }

    private void showLatestNews(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<News> latestNews = newsDAO.getLatestNews(20);
        
        request.setAttribute("newsList", latestNews);
        request.setAttribute("pageTitle", "Tin mới nhất - ABC News");
        request.setAttribute("currentMenu", "latest");
        
        request.getRequestDispatcher("/WEB-INF/views/reader/news-list.jsp").forward(request, response);
    }
    
    private void showFeaturedNews(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<News> featuredNews = newsDAO.getFeaturedNews();
        
        request.setAttribute("newsList", featuredNews);
        request.setAttribute("pageTitle", "Tin nổi bật - ABC News");
        request.setAttribute("currentMenu", "featured");
        
        request.getRequestDispatcher("/WEB-INF/views/reader/news-list.jsp").forward(request, response);
    }
    
    private void showPopularNews(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<News> popularNews = newsDAO.getMostViewedNews(20);
        
        request.setAttribute("newsList", popularNews);
        request.setAttribute("pageTitle", "Tin xem nhiều nhất - ABC News");
        request.setAttribute("currentMenu", "popular");
        
        request.getRequestDispatcher("/WEB-INF/views/reader/news-list.jsp").forward(request, response);
    }
    
    private void showNewsByCategory(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String categoryIdParam = request.getParameter("id");
        
        if (categoryIdParam != null && !categoryIdParam.isEmpty()) {
            int categoryId = Integer.parseInt(categoryIdParam);
            List<News> categoryNews = newsDAO.getNewsByCategory(categoryId);
            
            Category category = categoryDAO.getCategoryById(categoryId);
            String categoryName = (category != null) ? category.getCategoryName() : "Danh mục";
            
            request.setAttribute("newsList", categoryNews);
            request.setAttribute("pageTitle", categoryName + " - ABC News");
            request.setAttribute("currentMenu", "category");
            request.setAttribute("selectedCategoryId", categoryId);
            
            request.getRequestDispatcher("/WEB-INF/views/reader/news-list.jsp").forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/");
        }
    }
    
    private void showSearchResults(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String keyword = request.getParameter("q");
        
        if (keyword != null && !keyword.trim().isEmpty()) {
            List<News> searchResults = newsDAO.searchNews(keyword.trim());
            
            request.setAttribute("newsList", searchResults);
            request.setAttribute("searchKeyword", keyword);
            request.setAttribute("pageTitle", "Tìm kiếm: " + keyword + " - ABC News");
            request.setAttribute("currentMenu", "search");
            
            request.getRequestDispatcher("/WEB-INF/views/reader/search-results.jsp").forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/");
        }
    }
    
    private void handleSubscription(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String email = request.getParameter("email");
        
        if (email != null && !email.trim().isEmpty()) {
            if (subscriberDAO.isEmailSubscribed(email)) {
                request.getSession().setAttribute("error", "Email này đã đăng ký nhận tin!");
            } else {
                boolean success = subscriberDAO.addSubscriber(email);
                if (success) {
                    request.getSession().setAttribute("success", "Đăng ký nhận tin thành công!");
                } else {
                    request.getSession().setAttribute("error", "Có lỗi xảy ra khi đăng ký!");
                }
            }
        } else {
            request.getSession().setAttribute("error", "Vui lòng nhập email hợp lệ!");
        }
        
        response.sendRedirect(request.getContextPath() + "/");
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        
        String email = request.getParameter("email");
        
        if (email != null && !email.trim().isEmpty()) {
            if (subscriberDAO.isEmailSubscribed(email)) {
                request.getSession().setAttribute("error", "Email này đã đăng ký nhận tin!");
            } else {
                boolean success = subscriberDAO.addSubscriber(email);
                if (success) {
                    request.getSession().setAttribute("success", "Đăng ký nhận tin thành công!");
                } else {
                    request.getSession().setAttribute("error", "Có lỗi xảy ra khi đăng ký!");
                }
            }
        } else {
            request.getSession().setAttribute("error", "Vui lòng nhập email hợp lệ!");
        }
        
        response.sendRedirect(request.getContextPath() + "/");
    }
}
