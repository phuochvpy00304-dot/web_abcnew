package com.abcnews.controller.reader;

import com.abcnews.dao.NewsDAO;
import com.abcnews.dao.CategoryDAO;
import com.abcnews.model.News;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/news-detail")
public class NewsDetailController extends HttpServlet {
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
        
        String newsIdParam = request.getParameter("id");
        
        if (newsIdParam == null || newsIdParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/");
            return;
        }
        
        try {
            int newsId = Integer.parseInt(newsIdParam);
            News news = newsDAO.getNewsById(newsId);
            
            if (news != null && news.isApproved() && news.isPublished()) {
                // Tăng view count
                newsDAO.incrementViewCount(newsId);
                news.setViewCount(news.getViewCount() + 1);
                
                // Lấy tin liên quan (cùng danh mục)
                List<News> relatedNews = newsDAO.getNewsByCategory(news.getCategoryId());
                // Loại bỏ tin hiện tại khỏi danh sách tin liên quan
                relatedNews.removeIf(n -> n.getNewsId() == newsId);
                // Chỉ lấy 5 tin đầu tiên
                if (relatedNews.size() > 5) {
                    relatedNews = relatedNews.subList(0, 5);
                }
                
                // Lấy categories cho menu
                request.setAttribute("categories", categoryDAO.getAllCategories());
                
                request.setAttribute("news", news);
                request.setAttribute("relatedNews", relatedNews);
                request.setAttribute("pageTitle", news.getTitle() + " - ABC News");
                
                request.getRequestDispatcher("/WEB-INF/views/reader/news-detail.jsp").forward(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Tin tức không tồn tại hoặc chưa được duyệt");
            }
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID tin tức không hợp lệ");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi hệ thống");
        }
    }
}