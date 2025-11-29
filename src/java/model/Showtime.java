package model;

import java.sql.Date;
import java.sql.Time;
import java.math.BigDecimal;

public class Showtime {
    private int id;
    private int movieId;
    private int cinemaId;
    private int roomId;
    private Date showDate;
    private Time showTime;
    private BigDecimal price;
    private int availableSeats;
    private String status; // 'active', 'cancelled', 'full'
    
    // Constructors
    public Showtime() {
    }
    
    public Showtime(int id, int movieId, int cinemaId, int roomId, 
                   Date showDate, Time showTime, BigDecimal price, 
                   int availableSeats, String status) {
        this.id = id;
        this.movieId = movieId;
        this.cinemaId = cinemaId;
        this.roomId = roomId;
        this.showDate = showDate;
        this.showTime = showTime;
        this.price = price;
        this.availableSeats = availableSeats;
        this.status = status;
    }
    
    // Getters & Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public int getMovieId() {
        return movieId;
    }
    
    public void setMovieId(int movieId) {
        this.movieId = movieId;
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
    
    public Date getShowDate() {
        return showDate;
    }
    
    public void setShowDate(Date showDate) {
        this.showDate = showDate;
    }
    
    public Time getShowTime() {
        return showTime;
    }
    
    public void setShowTime(Time showTime) {
        this.showTime = showTime;
    }
    
    public BigDecimal getPrice() {
        return price;
    }
    
    public void setPrice(BigDecimal price) {
        this.price = price;
    }
    
    public int getAvailableSeats() {
        return availableSeats;
    }
    
    public void setAvailableSeats(int availableSeats) {
        this.availableSeats = availableSeats;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    // Helper method to get formatted date and time
    public String getFormattedDateTime() {
        if (showDate != null && showTime != null) {
            return showDate.toString() + " " + showTime.toString();
        }
        return "";
    }
}
