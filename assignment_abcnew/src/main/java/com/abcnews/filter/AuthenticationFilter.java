package com.abcnews.filter;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import com.abcnews.model.User;

public class AuthenticationFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Initialization code if needed
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        
        String requestURI = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();
        
        // Check if user is logged in
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        
        if (user == null) {
            // User not logged in, redirect to login
            httpResponse.sendRedirect(contextPath + "/login?redirect=" + requestURI);
            return;
        }
        
        // Check role-based access
        if (requestURI.startsWith(contextPath + "/admin/")) {
            if (!"ADMIN".equals(user.getRole())) {
                httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "Access denied");
                return;
            }
        } else if (requestURI.startsWith(contextPath + "/reporter/")) {
            if (!"REPORTER".equals(user.getRole()) && !"ADMIN".equals(user.getRole())) {
                httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "Access denied");
                return;
            }
        }
        
        // Continue with the request
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // Cleanup code if needed
    }
}