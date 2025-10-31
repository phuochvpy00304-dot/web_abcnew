package com.abcnews.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Logger;
import java.util.logging.Level;

/**
 * Quản lý kết nối cơ sở dữ liệu SQL Server cho ứng dụng ABC News.
 * Tương thích Java 21 và SQL Server JDBC 12+.
 */
public class DatabaseConnection {
    private static final Logger LOGGER = Logger.getLogger(DatabaseConnection.class.getName());

    // ==========================
    //  CẤU HÌNH KẾT NỐI
    // ==========================

    private static final String URL = """
            jdbc:sqlserver://localhost:1433;
            databaseName=abcnews_db;
            encrypt=false;
            trustServerCertificate=true;
            sendStringParametersAsUnicode=true;
            loginTimeout=30;
            """;

    private static final String USERNAME = "vanphuoc406";  // Thay bằng username SQL Server của bạn
    private static final String PASSWORD = "310105";       // Thay bằng password của bạn

    // (Tuỳ chọn) Giới hạn kết nối
    private static final int MAX_CONNECTIONS = 20;
    private static final int CONNECTION_TIMEOUT = 30000; // 30 giây

    static {
        try {
            // Nạp driver JDBC SQL Server
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            LOGGER.info("✅ SQL Server JDBC Driver loaded successfully.");
        } catch (ClassNotFoundException e) {
            LOGGER.log(Level.SEVERE, "❌ SQL Server JDBC Driver not found!", e);
            throw new RuntimeException("JDBC Driver not found", e);
        }
    }

    // ==========================
    //  PHƯƠNG THỨC CHÍNH
    // ==========================

    /**
     * Lấy một kết nối đến cơ sở dữ liệu SQL Server.
     */
    public static Connection getConnection() throws SQLException {
        try {
            Connection conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);
            if (conn != null && !conn.isClosed()) {
                LOGGER.fine("Database connection established successfully.");
            }
            return conn;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "❌ Failed to create database connection.", e);
            throw e;
        }
    }

    /**
     * Đóng kết nối an toàn.
     */
    public static void closeConnection(Connection connection) {
        if (connection != null) {
            try {
                if (!connection.isClosed()) {
                    connection.close();
                    LOGGER.fine("Database connection closed successfully.");
                }
            } catch (SQLException e) {
                LOGGER.log(Level.WARNING, "⚠ Error closing database connection.", e);
            }
        }
    }

    /**
     * Kiểm tra kết nối thử (dùng cho debug hoặc cấu hình).
     */
    public static boolean testConnection() {
        try (Connection conn = getConnection()) {
            if (conn != null && !conn.isClosed()) {
                LOGGER.info("✅ Database connection test successful!");
                return true;
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "❌ Database connection test failed!", e);
        }
        return false;
    }

    /**
     * Lấy thông tin metadata của cơ sở dữ liệu.
     */
    public static String getDatabaseInfo() {
        try (Connection conn = getConnection()) {
            if (conn != null) {
                var meta = conn.getMetaData();
                return String.format("""
                        Database: %s %s
                        Driver: %s %s
                        URL: %s
                        """,
                        meta.getDatabaseProductName(),
                        meta.getDatabaseProductVersion(),
                        meta.getDriverName(),
                        meta.getDriverVersion(),
                        meta.getURL());
            }
        } catch (SQLException e) {
            LOGGER.log(Level.WARNING, "⚠ Could not get database info.", e);
        }
        return "Database info not available.";
    }
}
