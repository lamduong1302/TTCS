package dao;

import static dao.DBConnect.getConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Room;

public class RoomDAO {
    
    public boolean addRoom(Room room) {
        String sql = "INSERT INTO rooms (cinema_id, room_name, total_seats, seat_layout, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, room.getCinemaId());
            ps.setString(2, room.getRoomName());
            ps.setInt(3, room.getTotalSeats());
            ps.setString(4, room.getSeatLayout());
            ps.setString(5, room.getStatus());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updateRoom(Room room) {
        String sql = "UPDATE rooms SET cinema_id=?, room_name=?, total_seats=?, seat_layout=?, status=? WHERE id=?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, room.getCinemaId());
            ps.setString(2, room.getRoomName());
            ps.setInt(3, room.getTotalSeats());
            ps.setString(4, room.getSeatLayout());
            ps.setString(5, room.getStatus());
            ps.setInt(6, room.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteRoom(int id) {
        String sql = "DELETE FROM rooms WHERE id=?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public Room getRoomById(int id) {
        String sql = "SELECT * FROM rooms WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractRoomFromResultSet(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public List<Room> getAllRooms() {
        List<Room> list = new ArrayList<>();
        String sql = "SELECT * FROM rooms ORDER BY cinema_id, room_name";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(extractRoomFromResultSet(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public List<Room> getRoomsByCinemaId(int cinemaId) {
        List<Room> list = new ArrayList<>();
        String sql = "SELECT * FROM rooms WHERE cinema_id = ? AND status = 'active' ORDER BY room_name";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, cinemaId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractRoomFromResultSet(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    private Room extractRoomFromResultSet(ResultSet rs) throws SQLException {
        return new Room(
            rs.getInt("id"),
            rs.getInt("cinema_id"),
            rs.getString("room_name"),
            rs.getInt("total_seats"),
            rs.getString("seat_layout"),
            rs.getString("status")
        );
    }
}

