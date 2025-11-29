package model;

public class Seat {
    private int id;
    private int roomId;
    private String seatRow; // 'A', 'B', 'C', etc.
    private int seatNumber; // 1, 2, 3, etc.
    private String seatType; // 'standard', 'vip', 'couple'
    private String status; // 'available', 'reserved', 'maintenance'
    
    // Constructors
    public Seat() {
    }
    
    public Seat(int id, int roomId, String seatRow, int seatNumber, String seatType, String status) {
        this.id = id;
        this.roomId = roomId;
        this.seatRow = seatRow;
        this.seatNumber = seatNumber;
        this.seatType = seatType;
        this.status = status;
    }
    
    // Getters & Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public int getRoomId() {
        return roomId;
    }
    
    public void setRoomId(int roomId) {
        this.roomId = roomId;
    }
    
    public String getSeatRow() {
        return seatRow;
    }
    
    public void setSeatRow(String seatRow) {
        this.seatRow = seatRow;
    }
    
    public int getSeatNumber() {
        return seatNumber;
    }
    
    public void setSeatNumber(int seatNumber) {
        this.seatNumber = seatNumber;
    }
    
    public String getSeatType() {
        return seatType;
    }
    
    public void setSeatType(String seatType) {
        this.seatType = seatType;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    // Helper method to get seat code (e.g., "A1", "B5")
    public String getSeatCode() {
        return seatRow + seatNumber;
    }
}

