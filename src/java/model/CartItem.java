package model;

import java.util.List;
import java.util.stream.Collectors;

public class CartItem {

    private Movie movie;
    private int quantity;
    private String paymentStatus = "Chưa thanh toán"; 
    private List<String> seats;

    private String ticketCode;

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
        return movie.getPrice() * quantity;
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
}
