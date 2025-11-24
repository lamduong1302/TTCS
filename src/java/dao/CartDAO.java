package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Map;
import java.util.HashMap;

import model.CartItem;
import model.Movie;

public class CartDAO {

    public Map<Integer, CartItem> getCartByUserId(int userId) {
        Map<Integer, CartItem> cart = new HashMap<>();

        String sql = "SELECT c.movieId, c.quantity, m.title, m.genre, m.director, m.releaseYear, m.releaseDate, m.posterUrl, m.description, m.views, m.trailerUrl, m.mainActors, m.priceStandard " +
                     "FROM Cart c JOIN Movie m ON c.movieId = m.id WHERE c.userId = ?";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    int movieId = rs.getInt("movieId");
                    int quantity = rs.getInt("quantity");

                    Movie movie = new Movie();
                    movie.setId(movieId);
                    movie.setTitle(rs.getString("title"));
                    movie.setGenre(rs.getString("genre"));
                    movie.setDirector(rs.getString("director"));
                    movie.setReleaseYear(rs.getInt("releaseYear"));
                    movie.setReleaseDate(rs.getString("releaseDate"));
                    movie.setPosterUrl(rs.getString("posterUrl"));
                    movie.setDescription(rs.getString("description"));
                    movie.setViews(rs.getInt("views"));
                    movie.setTrailerUrl(rs.getString("trailerUrl"));
                    movie.setMainActors(rs.getString("mainActors"));
                    movie.setPriceStandard(rs.getBigDecimal("priceStandard"));

                    CartItem item = new CartItem(movie, quantity);
                    cart.put(movieId, item);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return cart;
    }

    public void addOrUpdateCartItem(int userId, int movieId, int quantity) {
        String sqlCheck = "SELECT COUNT(*) FROM Cart WHERE userId = ? AND movieId = ?";
        String sqlUpdate = "UPDATE Cart SET quantity = quantity + ? WHERE userId = ? AND movieId = ?";
        String sqlInsert = "INSERT INTO Cart(userId, movieId, quantity) VALUES (?, ?, ?)";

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

    public void removeCartItem(int userId, int movieId) {
        String sql = "DELETE FROM Cart WHERE userId = ? AND movieId = ?";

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
        String sql = "DELETE FROM Cart WHERE userId = ?";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
