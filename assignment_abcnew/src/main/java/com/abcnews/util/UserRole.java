package com.abcnews.util;

public class UserRole {
    public static final String ADMIN = "ADMIN";
    public static final String REPORTER = "REPORTER";
    
    private UserRole() {
        // Utility class
    }
    
    public static boolean isValidRole(String role) {
        return ADMIN.equals(role) || REPORTER.equals(role);
    }
}