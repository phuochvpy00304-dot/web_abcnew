package com.abcnews.model;

import java.time.LocalDateTime;

public class Subscriber {
    private int subscriberId;
    private String email;
    private boolean active;
    private LocalDateTime subscribedAt;
    private LocalDateTime unsubscribedAt;
    
    // Constructors
    public Subscriber() {}
    
    public Subscriber(String email) {
        this.email = email;
        this.active = true;
        this.subscribedAt = LocalDateTime.now();
    }
    
    // Getters and Setters
    public int getSubscriberId() {
        return subscriberId;
    }
    
    public void setSubscriberId(int subscriberId) {
        this.subscriberId = subscriberId;
    }
    
    public String getEmail() {
        return email;
    }
    
    public void setEmail(String email) {
        this.email = email;
    }
    
    public boolean isActive() {
        return active;
    }
    
    public void setActive(boolean active) {
        this.active = active;
    }
    
    public LocalDateTime getSubscribedAt() {
        return subscribedAt;
    }
    
    public void setSubscribedAt(LocalDateTime subscribedAt) {
        this.subscribedAt = subscribedAt;
    }
    
    public LocalDateTime getUnsubscribedAt() {
        return unsubscribedAt;
    }
    
    public void setUnsubscribedAt(LocalDateTime unsubscribedAt) {
        this.unsubscribedAt = unsubscribedAt;
    }
    
    @Override
    public String toString() {
        return "Subscriber{" +
                "subscriberId=" + subscriberId +
                ", email='" + email + '\'' +
                ", active=" + active +
                ", subscribedAt=" + subscribedAt +
                '}';
    }
}