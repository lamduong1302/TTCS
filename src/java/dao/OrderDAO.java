package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Order;

public class OrderDAO {

    public boolean createOrder(int userId, int movieId, int quantity, String seats, double totalPrice, String paymentMethod) {
        String sql = "INSERT INTO orders (userId, movieId, quantity, seats, totalPrice, paymentMethod, status, orderDate) VALUES (?, ?, ?, ?, ?, ?, ?, NOW())";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            stmt.setInt(2, movieId);
            stmt.setInt(3, quantity);
            stmt.setString(4, seats);
            stmt.setDouble(5, totalPrice);
            stmt.setString(6, paymentMethod);
            stmt.setString(7, "Chưa thanh toán");
            int rowsAffected = stmt.executeUpdate();
            System.out.println("Tạo order mới: " + rowsAffected + " hàng được chèn");
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.err.println("Lỗi khi tạo order:");
            e.printStackTrace();
            return false;
        } catch (Exception e) {
            System.err.println("Lỗi Exception khi tạo order:");
            e.printStackTrace();
            return false;
        }
    }

    public List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();
        
        String sqlOrders = "SELECT " +
                          "o.id, " +
                          "o.userId, " +
                          "u.username, " +
                          "o.movieId, " +
                          "m.title as movieTitle, " +
                          "o.quantity, " +
                          "o.totalPrice, " +
                          "COALESCE(o.status, 'Chưa thanh toán') as status, " +
                          "COALESCE(o.seats, '') as seats, " +
                          "COALESCE(o.orderDate, NOW()) as orderDate " +
                          "FROM orders o " +
                          "JOIN users u ON o.userId = u.id " +
                          "JOIN movies m ON o.movieId = m.id " +
                          "ORDER BY o.orderDate DESC";
        
        // Nếu không có bảng orders, query từ Cart
        String sqlCart = "SELECT " +
                        "c.id, " +
                        "c.userId, " +
                        "u.username, " +
                        "c.movieId, " +
                        "m.title as movieTitle, " +
                        "c.quantity, " +
                        "(c.quantity * m.price_standard) as totalPrice, " +
                        "'Chưa thanh toán' as status, " +
                        "'' as seats, " +
                        "NOW() as orderDate " +
                        "FROM Cart c " +
                        "JOIN users u ON c.userId = u.id " +
                        "JOIN movies m ON c.movieId = m.id " +
                        "ORDER BY c.id DESC";
        
        try (Connection conn = DBConnect.getConnection();
             Statement stmt = conn.createStatement()) {
            
            // Thử query từ bảng orders trước
            try (ResultSet rs = stmt.executeQuery(sqlOrders)) {
                while (rs.next()) {
                    Order order = new Order(
                        rs.getInt("id"),
                        rs.getInt("userId"),
                        rs.getString("username"),
                        rs.getInt("movieId"),
                        rs.getString("movieTitle"),
                        rs.getInt("quantity"),
                        rs.getBigDecimal("totalPrice"),
                        rs.getString("status"),
                        rs.getString("seats"),
                        rs.getTimestamp("orderDate")
                    );
                    orders.add(order);
                }
                if (orders.size() > 0) {
                    System.out.println("DAO tìm thấy " + orders.size() + " orders từ bảng orders");
                    return orders;
                }
            } catch (SQLException e) {
                // Bảng orders không tồn tại, sẽ query từ Cart
                System.out.println("Bảng orders không tồn tại, query từ Cart...");
            }
            
            // Query từ Cart table
            try (ResultSet rs = stmt.executeQuery(sqlCart)) {
                while (rs.next()) {
                    Order order = new Order(
                        rs.getInt("id"),
                        rs.getInt("userId"),
                        rs.getString("username"),
                        rs.getInt("movieId"),
                        rs.getString("movieTitle"),
                        rs.getInt("quantity"),
                        rs.getBigDecimal("totalPrice"),
                        rs.getString("status"),
                        rs.getString("seats"),
                        rs.getTimestamp("orderDate")
                    );
                    orders.add(order);
                }
                System.out.println("DAO tìm thấy " + orders.size() + " orders từ bảng Cart");
            }
            
        } catch (SQLException e) {
            System.err.println("Lỗi SQLException trong getAllOrders():");
            e.printStackTrace();
        } catch (Exception e) {
            System.err.println("Lỗi Exception trong getAllOrders():");
            e.printStackTrace();
        }
        
        return orders;
    }

    public boolean updateOrderStatus(int orderId, String status) {
        // Nếu có bảng orders
        String sql = "UPDATE orders SET status = ? WHERE id = ?";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, orderId);
            int rowsAffected = stmt.executeUpdate();
            System.out.println("Cập nhật trạng thái order ID=" + orderId + " thành: " + status);
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.err.println("Lỗi khi cập nhật trạng thái order:");
            e.printStackTrace();
            return false;
        } catch (Exception e) {
            System.err.println("Lỗi Exception khi cập nhật trạng thái order:");
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteOrder(int orderId) {
        // Nếu có bảng orders
        String sql = "DELETE FROM orders WHERE id = ?";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, orderId);
            int rowsAffected = stmt.executeUpdate();
            System.out.println("Xóa order ID=" + orderId);
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.err.println("Lỗi khi xóa order:");
            e.printStackTrace();
            return false;
        } catch (Exception e) {
            System.err.println("Lỗi Exception khi xóa order:");
            e.printStackTrace();
            return false;
        }
    }
}

