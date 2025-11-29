package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Map;
import java.util.HashMap;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

import model.CartItem;
import model.Movie;

public class CartDAO {

    public Map<Integer, CartItem> getCartByUserId(int userId) {
        Map<Integer, CartItem> cart = new HashMap<>();

        String sql = "SELECT c.movie_id, c.quantity, c.showtime_id, c.cinema_id, c.room_id, c.seats, " +
                     "m.title, m.genre, m.director, m.release_year, m.release_date, m.poster_url, " +
                     "m.description, m.views, m.trailer_url, m.main_actors, " +
                     "COALESCE(st.price, 0) as showtime_price " +
                     "FROM cart c " +
                     "JOIN movies m ON c.movie_id = m.id " +
                     "LEFT JOIN showtimes st ON c.showtime_id = st.id " +
                     "WHERE c.user_id = ?";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    int movieId = rs.getInt("movie_id");
                    int quantity = rs.getInt("quantity");

                    Movie movie = new Movie();
                    movie.setId(movieId);
                    movie.setTitle(rs.getString("title"));
                    movie.setGenre(rs.getString("genre"));
                    movie.setDirector(rs.getString("director"));
                    movie.setReleaseYear(rs.getInt("release_year"));
                    movie.setReleaseDate(rs.getString("release_date"));
                    movie.setPosterUrl(rs.getString("poster_url"));
                    movie.setDescription(rs.getString("description"));
                    movie.setViews(rs.getInt("views"));
                    movie.setTrailerUrl(rs.getString("trailer_url"));
                    movie.setMainActors(rs.getString("main_actors"));

                    CartItem item = new CartItem(movie, quantity);
                    
                    // Lấy thông tin showtime, cinema, room, seats
                    int showtimeId = rs.getInt("showtime_id");
                    if (!rs.wasNull()) {
                        item.setShowtimeId(showtimeId);
                        // Set showtime price for total calculation
                        java.math.BigDecimal showtimePrice = rs.getBigDecimal("showtime_price");
                        if (showtimePrice != null) {
                            item.setShowtimePrice(showtimePrice);
                        }
                    }
                    
                    int cinemaId = rs.getInt("cinema_id");
                    if (!rs.wasNull()) item.setCinemaId(cinemaId);
                    
                    int roomId = rs.getInt("room_id");
                    if (!rs.wasNull()) item.setRoomId(roomId);
                    
                    String seatsStr = rs.getString("seats");
                    if (seatsStr != null && !seatsStr.isEmpty()) {
                        List<String> seats = Arrays.stream(seatsStr.split(","))
                                .map(String::trim)
                                .filter(seat -> !seat.isEmpty())
                                .collect(Collectors.toList());
                        if (!seats.isEmpty()) {
                            item.setSeats(seats);
                        }
                    }
                    
                    cart.put(movieId, item);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return cart;
    }

    public void addOrUpdateCartItem(int userId, int movieId, int quantity) {
        String sqlCheck = "SELECT COUNT(*) FROM cart WHERE user_id = ? AND movie_id = ?";
        String sqlUpdate = "UPDATE cart SET quantity = quantity + ? WHERE user_id = ? AND movie_id = ?";
        String sqlInsert = "INSERT INTO cart(user_id, movie_id, quantity) VALUES (?, ?, ?)";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement psCheck = conn.prepareStatement(sqlCheck)) {

            psCheck.setInt(1, userId);
            psCheck.setInt(2, movieId);

            try (ResultSet rs = psCheck.executeQuery()) {
                if (rs.next() && rs.getInt(1) > 0) {
                    try (PreparedStatement psUpdate = conn.prepareStatement(sqlUpdate)) {
                        psUpdate.setInt(1, quantity);
                        psUpdate.setInt(2, userId);
                        psUpdate.setInt(3, movieId);
                        psUpdate.executeUpdate();
                    }
                } else {
                    try (PreparedStatement psInsert = conn.prepareStatement(sqlInsert)) {
                        psInsert.setInt(1, userId);
                        psInsert.setInt(2, movieId);
                        psInsert.setInt(3, quantity);
                        psInsert.executeUpdate();
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    public void addOrUpdateCartItemFull(int userId, int movieId, int quantity, int showtimeId, 
                                        int cinemaId, int roomId, String seats) {
        String sqlCheck = "SELECT COUNT(*) FROM cart WHERE user_id = ? AND movie_id = ?";
        String sqlUpdate = "UPDATE cart SET quantity = ?, showtime_id = ?, cinema_id = ?, room_id = ?, seats = ? WHERE user_id = ? AND movie_id = ?";
        String sqlInsert = "INSERT INTO cart(user_id, movie_id, quantity, showtime_id, cinema_id, room_id, seats) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement psCheck = conn.prepareStatement(sqlCheck)) {

            psCheck.setInt(1, userId);
            psCheck.setInt(2, movieId);

            try (ResultSet rs = psCheck.executeQuery()) {
                if (rs.next() && rs.getInt(1) > 0) {
                    try (PreparedStatement psUpdate = conn.prepareStatement(sqlUpdate)) {
                        psUpdate.setInt(1, quantity);
                        psUpdate.setInt(2, showtimeId);
                        psUpdate.setInt(3, cinemaId);
                        psUpdate.setInt(4, roomId);
                        psUpdate.setString(5, seats);
                        psUpdate.setInt(6, userId);
                        psUpdate.setInt(7, movieId);
                        psUpdate.executeUpdate();
                    }
                } else {
                    try (PreparedStatement psInsert = conn.prepareStatement(sqlInsert)) {
                        psInsert.setInt(1, userId);
                        psInsert.setInt(2, movieId);
                        psInsert.setInt(3, quantity);
                        psInsert.setInt(4, showtimeId);
                        psInsert.setInt(5, cinemaId);
                        psInsert.setInt(6, roomId);
                        psInsert.setString(7, seats);
                        psInsert.executeUpdate();
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void removeCartItem(int userId, int movieId) {
        String sql = "DELETE FROM cart WHERE user_id = ? AND movie_id = ?";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, movieId);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void clearCart(int userId) {
        String sql = "DELETE FROM cart WHERE user_id = ?";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
