<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Redirect thẳng đến trang chủ reader-home.jsp (dành cho đọc giả)
    response.sendRedirect(request.getContextPath() + "/home");
%>