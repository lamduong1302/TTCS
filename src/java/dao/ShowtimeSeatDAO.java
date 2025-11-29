package dao;

import static dao.DBConnect.getConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.ShowtimeSeat;

public class ShowtimeSeatDAO {
    
    public boolean addShowtimeSeat(ShowtimeSeat showtimeSeat) {
        String sql = "INSERT INTO showtime_seats (showtime_id, seat_id, booking_id, status, reserved_until) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeSeat.getShowtimeId());
            ps.setInt(2, showtimeSeat.getSeatId());
            if (showtimeSeat.getBookingId() != null) {
                ps.setInt(3, showtimeSeat.getBookingId());
            } else {
                ps.setNull(3, Types.INTEGER);
            }
            ps.setString(4, showtimeSeat.getStatus());
            if (showtimeSeat.getReservedUntil() != null) {
                ps.setTimestamp(5, showtimeSeat.getReservedUntil());
            } else {
                ps.setNull(5, Types.TIMESTAMP);
            }
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updateShowtimeSeat(ShowtimeSeat showtimeSeat) {
        String sql = "UPDATE showtime_seats SET booking_id=?, status=?, reserved_until=? WHERE id=?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            if (showtimeSeat.getBookingId() != null) {
                ps.setInt(1, showtimeSeat.getBookingId());
            } else {
                ps.setNull(1, Types.INTEGER);
            }
            ps.setString(2, showtimeSeat.getStatus());
            if (showtimeSeat.getReservedUntil() != null) {
                ps.setTimestamp(3, showtimeSeat.getReservedUntil());
            } else {
                ps.setNull(3, Types.TIMESTAMP);
            }
            ps.setInt(4, showtimeSeat.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteShowtimeSeat(int id) {
        String sql = "DELETE FROM showtime_seats WHERE id=?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public ShowtimeSeat getShowtimeSeatById(int id) {
        String sql = "SELECT * FROM showtime_seats WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractShowtimeSeatFromResultSet(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public ShowtimeSeat getShowtimeSeatByShowtimeAndSeat(int showtimeId, int seatId) {
        String sql = "SELECT * FROM showtime_seats WHERE showtime_id = ? AND seat_id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            ps.setInt(2, seatId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractShowtimeSeatFromResultSet(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public List<ShowtimeSeat> getShowtimeSeatsByShowtimeId(int showtimeId) {
        List<ShowtimeSeat> list = new ArrayList<>();
        String sql = "SELECT * FROM showtime_seats WHERE showtime_id = ? ORDER BY seat_id";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractShowtimeSeatFromResultSet(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public List<ShowtimeSeat> getAvailableSeatsByShowtimeId(int showtimeId) {
        List<ShowtimeSeat> list = new ArrayList<>();
        String sql = "SELECT * FROM showtime_seats WHERE showtime_id = ? AND status = 'available' ORDER BY seat_id";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractShowtimeSeatFromResultSet(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public List<ShowtimeSeat> getBookedSeatsByShowtimeId(int showtimeId) {
        List<ShowtimeSeat> list = new ArrayList<>();
        String sql = "SELECT * FROM showtime_seats WHERE showtime_id = ? AND status = 'booked' ORDER BY seat_id";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractShowtimeSeatFromResultSet(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public boolean reserveSeat(int showtimeId, int seatId, int minutesToReserve) {
        String sql = "UPDATE showtime_seats SET status='reserved', reserved_until=DATE_ADD(NOW(), INTERVAL ? MINUTE) WHERE showtime_id=? AND seat_id=? AND status='available'";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, minutesToReserve);
            ps.setInt(2, showtimeId);
            ps.setInt(3, seatId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean reserveSeatForBooking(int showtimeId, int seatId, int bookingId) {
        // Reserve seat với bookingId và thời gian 10 phút
        String sql = "INSERT INTO showtime_seats (showtime_id, seat_id, booking_id, status, reserved_until) " +
                     "VALUES (?, ?, ?, 'reserved', DATE_ADD(NOW(), INTERVAL 10 MINUTE)) " +
                     "ON DUPLICATE KEY UPDATE status='reserved', booking_id=?, reserved_until=DATE_ADD(NOW(), INTERVAL 10 MINUTE)";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            ps.setInt(2, seatId);
            ps.setInt(3, bookingId);
            ps.setInt(4, bookingId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean bookSeat(int showtimeId, int seatId, int bookingId) {
        String sql = "UPDATE showtime_seats SET status='booked', booking_id=?, reserved_until=NULL WHERE showtime_id=? AND seat_id=?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            ps.setInt(2, showtimeId);
            ps.setInt(3, seatId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean releaseExpiredReservations() {
        String sql = "UPDATE showtime_seats SET status='available', reserved_until=NULL WHERE status='reserved' AND reserved_until < NOW()";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    private ShowtimeSeat extractShowtimeSeatFromResultSet(ResultSet rs) throws SQLException {
        Integer bookingId = rs.getObject("booking_id") != null ? rs.getInt("booking_id") : null;
        Timestamp reservedUntil = rs.getTimestamp("reserved_until");
        return new ShowtimeSeat(
            rs.getInt("id"),
            rs.getInt("showtime_id"),
            rs.getInt("seat_id"),
            bookingId,
            rs.getString("status"),
            reservedUntil,
            rs.getTimestamp("created_at")
        );
    }
}

