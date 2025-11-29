package model;

public class Room {
    private int id;
    private int cinemaId;
    private String roomName;
    private int totalSeats;
    private String seatLayout; // JSON or TEXT describing layout
    private String status; // 'active', 'inactive', 'maintenance'
    
    // Constructors
    public Room() {
    }
    
    public Room(int id, int cinemaId, String roomName, int totalSeats, String seatLayout, String status) {
        this.id = id;
        this.cinemaId = cinemaId;
        this.roomName = roomName;
        this.totalSeats = totalSeats;
        this.seatLayout = seatLayout;
        this.status = status;
    }
    
    // Getters & Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public int getCinemaId() {
        return cinemaId;
    }
    
    public void setCinemaId(int cinemaId) {
        this.cinemaId = cinemaId;
    }
    
    public String getRoomName() {
        return roomName;
    }
    
    public void setRoomName(String roomName) {
        this.roomName = roomName;
    }
    
    public int getTotalSeats() {
        return totalSeats;
    }
    
    public void setTotalSeats(int totalSeats) {
        this.totalSeats = totalSeats;
    }
    
    public String getSeatLayout() {
        return seatLayout;
    }
    
    public void setSeatLayout(String seatLayout) {
        this.seatLayout = seatLayout;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
}

