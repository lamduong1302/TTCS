package model;

import java.sql.Timestamp;

public class ShowtimeSeat {
    private int id;
    private int showtimeId;
    private int seatId;
    private Integer bookingId; // nullable
    private String status; // 'available', 'reserved', 'booked', 'locked'
    private Timestamp reservedUntil; // nullable - thời gian giữ ghế
    private Timestamp createdAt;
    
    // Constructors
    public ShowtimeSeat() {
    }
    
    public ShowtimeSeat(int id, int showtimeId, int seatId, Integer bookingId, 
                       String status, Timestamp reservedUntil, Timestamp createdAt) {
        this.id = id;
        this.showtimeId = showtimeId;
        this.seatId = seatId;
        this.bookingId = bookingId;
        this.status = status;
        this.reservedUntil = reservedUntil;
        this.createdAt = createdAt;
    }
    
    // Getters & Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public int getShowtimeId() {
        return showtimeId;
    }
    
    public void setShowtimeId(int showtimeId) {
        this.showtimeId = showtimeId;
    }
    
    public int getSeatId() {
        return seatId;
    }
    
    public void setSeatId(int seatId) {
        this.seatId = seatId;
    }
    
    public Integer getBookingId() {
        return bookingId;
    }
    
    public void setBookingId(Integer bookingId) {
        this.bookingId = bookingId;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public Timestamp getReservedUntil() {
        return reservedUntil;
    }
    
    public void setReservedUntil(Timestamp reservedUntil) {
        this.reservedUntil = reservedUntil;
    }
    
    public Timestamp getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
    
    // Helper method to check if seat is available
    public boolean isAvailable() {
        return "available".equals(status);
    }
    
    // Helper method to check if reservation is expired
    public boolean isReservationExpired() {
        if (reservedUntil == null) {
            return false;
        }
        return new Timestamp(System.currentTimeMillis()).after(reservedUntil);
    }
}

