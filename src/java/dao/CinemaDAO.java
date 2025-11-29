package dao;

import static dao.DBConnect.getConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Cinema;

public class CinemaDAO {
    
    public boolean addCinema(Cinema cinema) {
        String sql = "INSERT INTO cinemas (name, address, phone, email, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, cinema.getName());
            ps.setString(2, cinema.getAddress());
            ps.setString(3, cinema.getPhone());
            ps.setString(4, cinema.getEmail());
            ps.setString(5, cinema.getStatus());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updateCinema(Cinema cinema) {
        String sql = "UPDATE cinemas SET name=?, address=?, phone=?, email=?, status=? WHERE id=?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, cinema.getName());
            ps.setString(2, cinema.getAddress());
            ps.setString(3, cinema.getPhone());
            ps.setString(4, cinema.getEmail());
            ps.setString(5, cinema.getStatus());
            ps.setInt(6, cinema.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteCinema(int id) {
        String sql = "DELETE FROM cinemas WHERE id=?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public Cinema getCinemaById(int id) {
        String sql = "SELECT * FROM cinemas WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractCinemaFromResultSet(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public List<Cinema> getAllCinemas() {
        List<Cinema> list = new ArrayList<>();
        String sql = "SELECT * FROM cinemas ORDER BY name";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(extractCinemaFromResultSet(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public List<Cinema> getActiveCinemas() {
        List<Cinema> list = new ArrayList<>();
        String sql = "SELECT * FROM cinemas WHERE status = 'active' ORDER BY name";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(extractCinemaFromResultSet(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    private Cinema extractCinemaFromResultSet(ResultSet rs) throws SQLException {
        return new Cinema(
            rs.getInt("id"),
            rs.getString("name"),
            rs.getString("address"),
            rs.getString("phone"),
            rs.getString("email"),
            rs.getString("status")
        );
    }
}

