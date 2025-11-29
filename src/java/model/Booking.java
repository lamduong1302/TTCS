package model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Booking {
    private int id;
    private int userId;
    private String username;
    private int movieId;
    private String movieTitle;
    private int showtimeId;
    private int cinemaId;
    private String cinemaName;
    private int roomId;
    private String roomName;
    private int quantity;
    private BigDecimal totalPrice;
    private String status; // 'Chưa thanh toán', 'Đã thanh toán', 'Đã hủy'
    private String seats; // Comma-separated seat codes
    private String paymentMethod; // 'cash', 'vnpay', 'momo', etc.
    private Timestamp bookingDate;
    
    // Empty constructor
    public Booking() {
    }
    
    // Full constructor
    public Booking(int id, int userId, String username, int movieId, String movieTitle,
                   int showtimeId, int cinemaId, String cinemaName, int roomId, String roomName,
                   int quantity, BigDecimal totalPrice, String status, String seats, 
                   String paymentMethod, Timestamp bookingDate) {
        this.id = id;
        this.userId = userId;
        this.username = username;
        this.movieId = movieId;
        this.movieTitle = movieTitle;
        this.showtimeId = showtimeId;
        this.cinemaId = cinemaId;
        this.cinemaName = cinemaName;
        this.roomId = roomId;
        this.roomName = roomName;
        this.quantity = quantity;
        this.totalPrice = totalPrice;
        this.status = status;
        this.seats = seats;
        this.paymentMethod = paymentMethod;
        this.bookingDate = bookingDate;
    }
    
    // Getters and Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public int getUserId() {
        return userId;
    }
    
    public void setUserId(int userId) {
        this.userId = userId;
    }
    
    public String getUsername() {
        return username;
    }
    
    public void setUsername(String username) {
        this.username = username;
    }
    
    public int getMovieId() {
        return movieId;
    }
    
    public void setMovieId(int movieId) {
        this.movieId = movieId;
    }
    
    public String getMovieTitle() {
        return movieTitle;
    }
    
    public void setMovieTitle(String movieTitle) {
        this.movieTitle = movieTitle;
    }
    
    public int getShowtimeId() {
        return showtimeId;
    }
    
    public void setShowtimeId(int showtimeId) {
        this.showtimeId = showtimeId;
    }
    
    public int getCinemaId() {
        return cinemaId;
    }
    
    public void setCinemaId(int cinemaId) {
        this.cinemaId = cinemaId;
    }
    
    public String getCinemaName() {
        return cinemaName;
    }
    
    public void setCinemaName(String cinemaName) {
        this.cinemaName = cinemaName;
    }
    
    public int getRoomId() {
        return roomId;
    }
    
    public void setRoomId(int roomId) {
        this.roomId = roomId;
    }
    
    public String getRoomName() {
        return roomName;
    }
    
    public void setRoomName(String roomName) {
        this.roomName = roomName;
    }
    
    public int getQuantity() {
        return quantity;
    }
    
    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
    
    public BigDecimal getTotalPrice() {
        return totalPrice;
    }
    
    public void setTotalPrice(BigDecimal totalPrice) {
        this.totalPrice = totalPrice;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public String getSeats() {
        return seats;
    }
    
    public void setSeats(String seats) {
        this.seats = seats;
    }
    
    public String getPaymentMethod() {
        return paymentMethod;
    }
    
    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }
    
    public Timestamp getBookingDate() {
        return bookingDate;
    }
    
    public void setBookingDate(Timestamp bookingDate) {
        this.bookingDate = bookingDate;
    }
}

