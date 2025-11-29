package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Booking;

public class BookingDAO {

    public boolean createBooking(int userId, int movieId, int showtimeId, int cinemaId, 
                                int roomId, int quantity, String seats, double totalPrice, 
                                String paymentMethod) {
        String sql = "INSERT INTO bookings (user_id, movie_id, showtime_id, cinema_id, room_id, quantity, seats, total_price, payment_method, status, booking_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'Chưa thanh toán', NOW())";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setInt(1, userId);
            stmt.setInt(2, movieId);
            stmt.setInt(3, showtimeId);
            stmt.setInt(4, cinemaId);
            stmt.setInt(5, roomId);
            stmt.setInt(6, quantity);
            stmt.setString(7, seats);
            stmt.setDouble(8, totalPrice);
            stmt.setString(9, paymentMethod);
            int rowsAffected = stmt.executeUpdate();
            System.out.println("Tạo booking mới: " + rowsAffected + " hàng được chèn");
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.err.println("Lỗi khi tạo booking:");
            e.printStackTrace();
            return false;
        } catch (Exception e) {
            System.err.println("Lỗi Exception khi tạo booking:");
            e.printStackTrace();
            return false;
        }
    }
    
    public int createBookingAndGetId(int userId, int movieId, int showtimeId, int cinemaId, 
                                     int roomId, int quantity, String seats, double totalPrice, 
                                     String paymentMethod) {
        String sql = "INSERT INTO bookings (user_id, movie_id, showtime_id, cinema_id, room_id, quantity, seats, total_price, payment_method, status, booking_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'Chưa thanh toán', NOW())";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setInt(1, userId);
            stmt.setInt(2, movieId);
            stmt.setInt(3, showtimeId);
            stmt.setInt(4, cinemaId);
            stmt.setInt(5, roomId);
            stmt.setInt(6, quantity);
            stmt.setString(7, seats);
            stmt.setDouble(8, totalPrice);
            stmt.setString(9, paymentMethod);
            int rowsAffected = stmt.executeUpdate();
            
            if (rowsAffected > 0) {
                try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        int bookingId = generatedKeys.getInt(1);
                        System.out.println("Tạo booking mới với ID: " + bookingId);
                        return bookingId;
                    }
                }
            }
            return -1;
        } catch (SQLException e) {
            System.err.println("Lỗi khi tạo booking:");
            e.printStackTrace();
            return -1;
        } catch (Exception e) {
            System.err.println("Lỗi Exception khi tạo booking:");
            e.printStackTrace();
            return -1;
        }
    }
    
    public int createBookingWithStatus(int userId, int movieId, int showtimeId, int cinemaId, 
                                      int roomId, int quantity, String seats, double totalPrice, 
                                      String paymentMethod, String status) {
        String sql = "INSERT INTO bookings (user_id, movie_id, showtime_id, cinema_id, room_id, quantity, seats, total_price, payment_method, status, booking_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            System.out.println("Executing booking insert with params: userId=" + userId + 
                             ", movieId=" + movieId + ", showtimeId=" + showtimeId + 
                             ", cinemaId=" + cinemaId + ", roomId=" + roomId + 
                             ", quantity=" + quantity + ", seats=" + seats + 
                             ", totalPrice=" + totalPrice + ", paymentMethod=" + paymentMethod + 
                             ", status=" + status);
            
            stmt.setInt(1, userId);
            stmt.setInt(2, movieId);
            stmt.setInt(3, showtimeId);
            stmt.setInt(4, cinemaId);
            stmt.setInt(5, roomId);
            stmt.setInt(6, quantity);
            stmt.setString(7, seats != null ? seats : "");
            stmt.setDouble(8, totalPrice);
            stmt.setString(9, paymentMethod != null ? paymentMethod : "VNPAY");
            stmt.setString(10, status != null ? status : "Đang xử lý");
            
            int rowsAffected = stmt.executeUpdate();
            System.out.println("Rows affected: " + rowsAffected);
            
            if (rowsAffected > 0) {
                try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        int bookingId = generatedKeys.getInt(1);
                        System.out.println("Tạo booking mới với ID: " + bookingId + ", status: " + status);
                        return bookingId;
                    } else {
                        System.err.println("No generated keys returned");
                    }
                }
            } else {
                System.err.println("No rows affected by insert");
            }
            return -1;
        } catch (SQLException e) {
            System.err.println("Lỗi SQL khi tạo booking:");
            System.err.println("SQL State: " + e.getSQLState());
            System.err.println("Error Code: " + e.getErrorCode());
            System.err.println("Message: " + e.getMessage());
            
            // Check for foreign key constraint violations
            if (e.getErrorCode() == 1452 || (e.getSQLState() != null && e.getSQLState().startsWith("23"))) {
                System.err.println("Foreign key constraint violation - movie, showtime, cinema, or room ID may not exist");
                System.err.println("movieId=" + movieId + ", showtimeId=" + showtimeId + 
                                 ", cinemaId=" + cinemaId + ", roomId=" + roomId);
            }
            
            e.printStackTrace();
            return -1;
        } catch (Exception e) {
            System.err.println("Lỗi Exception khi tạo booking:");
            e.printStackTrace();
            return -1;
        }
    }

    public List<Booking> getAllBookings() {
        List<Booking> bookings = new ArrayList<>();
        
        String sqlBookings = "SELECT " +
                          "b.id, " +
                          "b.user_id, " +
                          "u.username, " +
                          "b.movie_id, " +
                          "m.title as movie_title, " +
                          "b.showtime_id, " +
                          "b.cinema_id, " +
                          "c.name as cinema_name, " +
                          "b.room_id, " +
                          "r.room_name, " +
                          "b.quantity, " +
                          "b.total_price, " +
                          "COALESCE(b.status, 'Chưa thanh toán') as status, " +
                          "COALESCE(b.seats, '') as seats, " +
                          "COALESCE(b.payment_method, '') as payment_method, " +
                          "COALESCE(b.booking_date, NOW()) as booking_date " +
                          "FROM bookings b " +
                          "JOIN users u ON b.user_id = u.id " +
                          "JOIN movies m ON b.movie_id = m.id " +
                          "LEFT JOIN cinemas c ON b.cinema_id = c.id " +
                          "LEFT JOIN rooms r ON b.room_id = r.id " +
                          "ORDER BY b.booking_date DESC";
        
        try (Connection conn = DBConnect.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sqlBookings)) {
            
            while (rs.next()) {
                Booking booking = new Booking(
                    rs.getInt("id"),
                    rs.getInt("user_id"),
                    rs.getString("username"),
                    rs.getInt("movie_id"),
                    rs.getString("movie_title"),
                    rs.getInt("showtime_id"),
                    rs.getInt("cinema_id"),
                    rs.getString("cinema_name"),
                    rs.getInt("room_id"),
                    rs.getString("room_name"),
                    rs.getInt("quantity"),
                    rs.getBigDecimal("total_price"),
                    rs.getString("status"),
                    rs.getString("seats"),
                    rs.getString("payment_method"),
                    rs.getTimestamp("booking_date")
                );
                bookings.add(booking);
            }
            System.out.println("DAO tìm thấy " + bookings.size() + " bookings từ bảng bookings");
            
        } catch (SQLException e) {
            System.err.println("Lỗi SQLException trong getAllBookings():");
            e.printStackTrace();
        } catch (Exception e) {
            System.err.println("Lỗi Exception trong getAllBookings():");
            e.printStackTrace();
        }
        
        return bookings;
    }
    
    public List<Booking> getBookingsByUserId(int userId) {
        List<Booking> bookings = new ArrayList<>();
        
        String sql = "SELECT " +
                          "b.id, " +
                          "b.user_id, " +
                          "u.username, " +
                          "b.movie_id, " +
                          "m.title as movie_title, " +
                          "b.showtime_id, " +
                          "b.cinema_id, " +
                          "c.name as cinema_name, " +
                          "b.room_id, " +
                          "r.room_name, " +
                          "b.quantity, " +
                          "b.total_price, " +
                          "COALESCE(b.status, 'Chưa thanh toán') as status, " +
                          "COALESCE(b.seats, '') as seats, " +
                          "COALESCE(b.payment_method, '') as payment_method, " +
                          "COALESCE(b.booking_date, NOW()) as booking_date " +
                          "FROM bookings b " +
                          "JOIN users u ON b.user_id = u.id " +
                          "JOIN movies m ON b.movie_id = m.id " +
                          "LEFT JOIN cinemas c ON b.cinema_id = c.id " +
                          "LEFT JOIN rooms r ON b.room_id = r.id " +
                          "WHERE b.user_id = ? " +
                          "ORDER BY b.booking_date DESC";
        
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Booking booking = new Booking(
                        rs.getInt("id"),
                        rs.getInt("user_id"),
                        rs.getString("username"),
                        rs.getInt("movie_id"),
                        rs.getString("movie_title"),
                        rs.getInt("showtime_id"),
                        rs.getInt("cinema_id"),
                        rs.getString("cinema_name"),
                        rs.getInt("room_id"),
                        rs.getString("room_name"),
                        rs.getInt("quantity"),
                        rs.getBigDecimal("total_price"),
                        rs.getString("status"),
                        rs.getString("seats"),
                        rs.getString("payment_method"),
                        rs.getTimestamp("booking_date")
                    );
                    bookings.add(booking);
                }
            }
        } catch (SQLException e) {
            System.err.println("Lỗi SQLException trong getBookingsByUserId():");
            e.printStackTrace();
        } catch (Exception e) {
            System.err.println("Lỗi Exception trong getBookingsByUserId():");
            e.printStackTrace();
        }
        
        return bookings;
    }
    
    public Booking getBookingById(int id) {
        String sql = "SELECT " +
                          "b.id, " +
                          "b.user_id, " +
                          "u.username, " +
                          "b.movie_id, " +
                          "m.title as movie_title, " +
                          "b.showtime_id, " +
                          "b.cinema_id, " +
                          "c.name as cinema_name, " +
                          "b.room_id, " +
                          "r.room_name, " +
                          "b.quantity, " +
                          "b.total_price, " +
                          "COALESCE(b.status, 'Chưa thanh toán') as status, " +
                          "COALESCE(b.seats, '') as seats, " +
                          "COALESCE(b.payment_method, '') as payment_method, " +
                          "COALESCE(b.booking_date, NOW()) as booking_date " +
                          "FROM bookings b " +
                          "JOIN users u ON b.user_id = u.id " +
                          "JOIN movies m ON b.movie_id = m.id " +
                          "LEFT JOIN cinemas c ON b.cinema_id = c.id " +
                          "LEFT JOIN rooms r ON b.room_id = r.id " +
                          "WHERE b.id = ?";
        
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new Booking(
                        rs.getInt("id"),
                        rs.getInt("user_id"),
                        rs.getString("username"),
                        rs.getInt("movie_id"),
                        rs.getString("movie_title"),
                        rs.getInt("showtime_id"),
                        rs.getInt("cinema_id"),
                        rs.getString("cinema_name"),
                        rs.getInt("room_id"),
                        rs.getString("room_name"),
                        rs.getInt("quantity"),
                        rs.getBigDecimal("total_price"),
                        rs.getString("status"),
                        rs.getString("seats"),
                        rs.getString("payment_method"),
                        rs.getTimestamp("booking_date")
                    );
                }
            }
        } catch (SQLException e) {
            System.err.println("Lỗi SQLException trong getBookingById():");
            e.printStackTrace();
        } catch (Exception e) {
            System.err.println("Lỗi Exception trong getBookingById():");
            e.printStackTrace();
        }
        
        return null;
    }

    public boolean updateBookingStatus(int bookingId, String status) {
        String sql = "UPDATE bookings SET status = ? WHERE id = ?";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, bookingId);
            int rowsAffected = stmt.executeUpdate();
            System.out.println("Cập nhật trạng thái booking ID=" + bookingId + " thành: " + status);
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.err.println("Lỗi khi cập nhật trạng thái booking:");
            e.printStackTrace();
            return false;
        } catch (Exception e) {
            System.err.println("Lỗi Exception khi cập nhật trạng thái booking:");
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteBooking(int bookingId) {
        String sql = "DELETE FROM bookings WHERE id = ?";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, bookingId);
            int rowsAffected = stmt.executeUpdate();
            System.out.println("Xóa booking ID=" + bookingId);
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.err.println("Lỗi khi xóa booking:");
            e.printStackTrace();
            return false;
        } catch (Exception e) {
            System.err.println("Lỗi Exception khi xóa booking:");
            e.printStackTrace();
            return false;
        }
    }
}

