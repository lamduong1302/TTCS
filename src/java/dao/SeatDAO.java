package dao;

import static dao.DBConnect.getConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Seat;

public class SeatDAO {
    
    public boolean addSeat(Seat seat) {
        String sql = "INSERT INTO seats (room_id, seat_row, seat_number, seat_type, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, seat.getRoomId());
            ps.setString(2, seat.getSeatRow());
            ps.setInt(3, seat.getSeatNumber());
            ps.setString(4, seat.getSeatType());
            ps.setString(5, seat.getStatus());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updateSeat(Seat seat) {
        String sql = "UPDATE seats SET room_id=?, seat_row=?, seat_number=?, seat_type=?, status=? WHERE id=?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, seat.getRoomId());
            ps.setString(2, seat.getSeatRow());
            ps.setInt(3, seat.getSeatNumber());
            ps.setString(4, seat.getSeatType());
            ps.setString(5, seat.getStatus());
            ps.setInt(6, seat.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteSeat(int id) {
        String sql = "DELETE FROM seats WHERE id=?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public Seat getSeatById(int id) {
        String sql = "SELECT * FROM seats WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractSeatFromResultSet(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public Seat getSeatByCode(int roomId, String seatRow, int seatNumber) {
        String sql = "SELECT * FROM seats WHERE room_id = ? AND seat_row = ? AND seat_number = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, roomId);
            ps.setString(2, seatRow);
            ps.setInt(3, seatNumber);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractSeatFromResultSet(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public List<Seat> getAllSeats() {
        List<Seat> list = new ArrayList<>();
        String sql = "SELECT * FROM seats ORDER BY room_id, seat_row, seat_number";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(extractSeatFromResultSet(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public List<Seat> getSeatsByRoomId(int roomId) {
        List<Seat> list = new ArrayList<>();
        String sql = "SELECT * FROM seats WHERE room_id = ? ORDER BY seat_row, seat_number";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, roomId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractSeatFromResultSet(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    private Seat extractSeatFromResultSet(ResultSet rs) throws SQLException {
        return new Seat(
            rs.getInt("id"),
            rs.getInt("room_id"),
            rs.getString("seat_row"),
            rs.getInt("seat_number"),
            rs.getString("seat_type"),
            rs.getString("status")
        );
    }
}

