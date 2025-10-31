package com.abcnews.dao;

import com.abcnews.model.Subscriber;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SubscriberDAO {
    
    /**
     * Thêm subscriber mới
     */
    public boolean addSubscriber(String email) {
        String sql = "INSERT INTO subscribers (email, subscribed_at, active) VALUES (?, GETDATE(), 1)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, email);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            // Email đã tồn tại hoặc lỗi khác
            return false;
        }
    }
    
    /**
     * Kiểm tra email đã đăng ký chưa
     */
    public boolean isEmailSubscribed(String email) {
        String sql = "SELECT COUNT(*) FROM subscribers WHERE email = ? AND active = 1";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * Hủy đăng ký
     */
    public boolean unsubscribe(String email) {
        String sql = "UPDATE subscribers SET active = 0 WHERE email = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, email);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Lấy tất cả subscriber đang hoạt động
     */
    public List<Subscriber> getAllActiveSubscribers() {
        List<Subscriber> subscribers = new ArrayList<>();
        String sql = "SELECT * FROM subscribers WHERE active = 1 ORDER BY subscribed_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Subscriber subscriber = new Subscriber();
                subscriber.setSubscriberId(rs.getInt("subscriber_id"));
                subscriber.setEmail(rs.getString("email"));
                subscriber.setSubscribedAt(rs.getTimestamp("subscribed_at").toLocalDateTime());
                subscriber.setActive(rs.getBoolean("active"));
                subscribers.add(subscriber);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return subscribers;
    }
    
    /**
     * Đếm số lượng subscriber
     */
    public int countActiveSubscribers() {
        String sql = "SELECT COUNT(*) FROM subscribers WHERE active = 1";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    /**
     * Đếm tổng số subscribers
     */
    public int getTotalSubscribers() {
        String sql = "SELECT COUNT(*) FROM subscribers WHERE active = 1";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    /**
     * Đếm số subscribers đăng ký trong tuần
     */
    public int getWeeklySubscribersCount() {
        String sql = "SELECT COUNT(*) FROM subscribers " +
                    "WHERE active = 1 AND subscribed_at >= DATEADD(week, -1, GETDATE())";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}