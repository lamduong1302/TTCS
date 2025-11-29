package model;

import java.util.List;
import java.util.stream.Collectors;

public class CartItem {

    private Movie movie;
    private int quantity;
    private String paymentStatus = "Chưa thanh toán"; 
    private List<String> seats;
    private int showtimeId;
    private int cinemaId;
    private int roomId;
    private String ticketCode;
    private java.math.BigDecimal showtimePrice; // Price from showtime, not movie

    public CartItem(Movie movie, int quantity) {
        this.movie = movie;
        this.quantity = quantity;
    }

    public Movie getMovie() {
        return movie;
    }

    public void setMovie(Movie movie) {
        this.movie = movie;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getTotalPrice() {
        if (showtimePrice != null) {
            return showtimePrice.doubleValue() * quantity;
        }
        return 0.0;
    }

    public String getPaymentStatus() {
        return paymentStatus;
    }

    public void setPaymentStatus(String paymentStatus) {
        this.paymentStatus = paymentStatus;
    }

    public List<String> getSeats() {
        return seats;
    }

    public void setSeats(List<String> seats) {
        this.seats = seats;
    }

    public String getSeatsAsString() {
        if (seats == null || seats.isEmpty()) {
            return "Chưa chọn ghế";
        }
        return seats.stream().collect(Collectors.joining(", "));
    }

    // Getter & Setter cho ticketCode
    public String getTicketCode() {
        return ticketCode;
    }

    public void setTicketCode(String ticketCode) {
        this.ticketCode = ticketCode;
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
    
    public int getRoomId() {
        return roomId;
    }
    
    public void setRoomId(int roomId) {
        this.roomId = roomId;
    }
    
    public java.math.BigDecimal getShowtimePrice() {
        return showtimePrice;
    }
    
    public void setShowtimePrice(java.math.BigDecimal showtimePrice) {
        this.showtimePrice = showtimePrice;
    }
}
