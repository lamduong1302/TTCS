package model;
 
import java.math.BigDecimal;
import java.sql.Timestamp;

public class Order {
    private int id;
    private int userId;
    private String username;
    private int movieId;
    private String movieTitle;
    private int quantity;
    private BigDecimal totalPrice;
    private String status;
    private String seats;
    private Timestamp orderDate;

    // Empty constructor
    public Order() {
    }

    // Full constructor
    public Order(int id, int userId, String username, int movieId, String movieTitle, 
                 int quantity, BigDecimal totalPrice, String status, String seats, Timestamp orderDate) {
        this.id = id;
        this.userId = userId;
        this.username = username;
        this.movieId = movieId;
        this.movieTitle = movieTitle;
        this.quantity = quantity;
        this.totalPrice = totalPrice;
        this.status = status;
        this.seats = seats;
        this.orderDate = orderDate;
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

    public Timestamp getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Timestamp orderDate) {
        this.orderDate = orderDate;
    }
}

