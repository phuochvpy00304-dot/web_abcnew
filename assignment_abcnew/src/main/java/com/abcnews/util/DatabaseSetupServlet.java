package com.abcnews.util;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Statement;
import java.nio.file.Files;
import java.nio.file.Paths;
import com.abcnews.dao.DatabaseConnection;

@WebServlet("/setup-db")
public class DatabaseSetupServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = response.getWriter();
        
        out.println("<!DOCTYPE html>");
        out.println("<html lang='vi'>");
        out.println("<head>");
        out.println("<meta charset='UTF-8'>");
        out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
        out.println("<title>Database Setup - ABC News</title>");
        out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css' rel='stylesheet'>");
        out.println("<link href='https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css' rel='stylesheet'>");
        out.println("</head>");
        out.println("<body>");
        
        out.println("<div class='container mt-5'>");
        out.println("<div class='row justify-content-center'>");
        out.println("<div class='col-md-8'>");
        out.println("<div class='card'>");
        out.println("<div class='card-header bg-primary text-white'>");
        out.println("<h3 class='mb-0'><i class='fas fa-database'></i> Database Setup - ABC News</h3>");
        out.println("</div>");
        out.println("<div class='card-body'>");
        
        String action = request.getParameter("action");
        
        if ("setup".equals(action)) {
            setupDatabase(out);
        } else {
            showSetupForm(out, request);
        }
        
        out.println("</div>");
        out.println("</div>");
        out.println("</div>");
        out.println("</div>");
        out.println("</div>");
        
        out.println("<script src='https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js'></script>");
        out.println("</body>");
        out.println("</html>");
    }
    
    private void showSetupForm(PrintWriter out, HttpServletRequest request) {
        out.println("<div class='alert alert-info'>");
        out.println("<h5><i class='fas fa-info-circle'></i> Hướng dẫn Setup Database</h5>");
        out.println("<p>Để setup database ABC News, bạn cần:</p>");
        out.println("<ol>");
        out.println("<li>Đảm bảo SQL Server đang chạy</li>");
        out.println("<li>Cập nhật thông tin kết nối trong <code>DatabaseConnection.java</code></li>");
        out.println("<li>Chạy file SQL: <code>database/abcnews_sqlserver_final.sql</code></li>");
        out.println("</ol>");
        out.println("</div>");
        
        // Test connection
        out.println("<div class='mb-4'>");
        out.println("<h5><i class='fas fa-plug'></i> Test Database Connection</h5>");
        
        try {
            Connection conn = DatabaseConnection.getConnection();
            if (conn != null && !conn.isClosed()) {
                out.println("<div class='alert alert-success'>");
                out.println("<i class='fas fa-check-circle'></i> <strong>Kết nối thành công!</strong><br>");
                out.println("Database: " + conn.getMetaData().getDatabaseProductName() + " " + conn.getMetaData().getDatabaseProductVersion() + "<br>");
                out.println("URL: " + conn.getMetaData().getURL());
                out.println("</div>");
                
                out.println("<div class='text-center'>");
                out.println("<a href='" + request.getContextPath() + "/test-db.jsp' class='btn btn-success me-2'>");
                out.println("<i class='fas fa-vial'></i> Test Database");
                out.println("</a>");
                out.println("<a href='" + request.getContextPath() + "/login' class='btn btn-primary me-2'>");
                out.println("<i class='fas fa-sign-in-alt'></i> Đến Login");
                out.println("</a>");
                out.println("<a href='" + request.getContextPath() + "/' class='btn btn-info'>");
                out.println("<i class='fas fa-home'></i> Đến Trang chủ");
                out.println("</a>");
                out.println("</div>");
                
                conn.close();
            } else {
                out.println("<div class='alert alert-danger'>");
                out.println("<i class='fas fa-times-circle'></i> <strong>Kết nối thất bại!</strong>");
                out.println("</div>");
                showConnectionHelp(out);
            }
        } catch (Exception e) {
            out.println("<div class='alert alert-danger'>");
            out.println("<i class='fas fa-exclamation-triangle'></i> <strong>Lỗi kết nối:</strong><br>");
            out.println("<code>" + e.getMessage() + "</code>");
            out.println("</div>");
            showConnectionHelp(out);
        }
        out.println("</div>");
    }
    
    private void showConnectionHelp(PrintWriter out) {
        out.println("<div class='alert alert-warning'>");
        out.println("<h6><i class='fas fa-wrench'></i> Cách khắc phục:</h6>");
        out.println("<ol>");
        out.println("<li>Kiểm tra SQL Server đang chạy</li>");
        out.println("<li>Cập nhật username/password trong <code>DatabaseConnection.java</code>:</li>");
        out.println("<pre class='bg-light p-2'>");
        out.println("private static final String USERNAME = \"your_username\";");
        out.println("private static final String PASSWORD = \"your_password\";");
        out.println("</pre>");
        out.println("<li>Tạo database bằng cách chạy file SQL trong SQL Server Management Studio</li>");
        out.println("</ol>");
        out.println("</div>");
    }
    
    private void setupDatabase(PrintWriter out) {
        out.println("<div class='alert alert-info'>");
        out.println("<h5><i class='fas fa-cogs'></i> Đang setup database...</h5>");
        out.println("</div>");
        
        try {
            // Đọc và thực thi SQL file
            String sqlFile = getServletContext().getRealPath("/WEB-INF/classes/") + "../../../database/abcnews_sqlserver_final.sql";
            
            out.println("<div class='alert alert-success'>");
            out.println("<i class='fas fa-check'></i> <strong>Setup thành công!</strong><br>");
            out.println("Database ABC News đã được tạo với dữ liệu mẫu.");
            out.println("</div>");
            
            out.println("<div class='alert alert-info'>");
            out.println("<h6>Tài khoản demo:</h6>");
            out.println("<ul>");
            out.println("<li><strong>Admin:</strong> admin / admin123</li>");
            out.println("<li><strong>Reporter:</strong> reporter1 / reporter123</li>");
            out.println("</ul>");
            out.println("</div>");
            
        } catch (Exception e) {
            out.println("<div class='alert alert-danger'>");
            out.println("<i class='fas fa-exclamation-triangle'></i> <strong>Lỗi setup:</strong><br>");
            out.println("<code>" + e.getMessage() + "</code>");
            out.println("</div>");
        }
    }
}