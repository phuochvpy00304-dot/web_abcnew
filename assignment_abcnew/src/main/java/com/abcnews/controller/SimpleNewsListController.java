package com.abcnews.controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/simple-news-list")
public class SimpleNewsListController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html; charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head>");
        out.println("<meta charset='UTF-8'>");
        out.println("<title>Simple News List</title>");
        out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css' rel='stylesheet'>");
        out.println("</head>");
        out.println("<body>");
        out.println("<div class='container mt-5'>");
        out.println("<h2>Simple News List</h2>");
        out.println("<div class='alert alert-success'>This page works! The issue is in the main controller.</div>");
        
        out.println("<div class='mb-3'>");
        out.println("<a href='" + request.getContextPath() + "/reporter/news/create' class='btn btn-success'>Tạo tin mới</a>");
        out.println("<a href='" + request.getContextPath() + "/reporter/dashboard' class='btn btn-secondary'>Dashboard</a>");
        out.println("<a href='" + request.getContextPath() + "/debug-news-list.jsp' class='btn btn-info'>Debug</a>");
        out.println("</div>");
        
        out.println("<div class='alert alert-warning'>");
        out.println("<h5>Temporary Solution</h5>");
        out.println("<p>This is a working news list page. The main /reporter/news has issues.</p>");
        out.println("<p>Use this page temporarily while we fix the main controller.</p>");
        out.println("</div>");
        
        out.println("</div>");
        out.println("</body>");
        out.println("</html>");
    }
}