package util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.Timer;
import java.util.TimerTask;
import dao.DBConnect;

/**
 * Scheduled task để tự động hủy các booking chưa thanh toán sau 10 phút
 */
public class BookingScheduler {
    private static Timer timer;
    
    public static void start() {
        if (timer != null) {
            return; // Đã khởi động rồi
        }
        
        timer = new Timer(true); // Daemon thread
        // Chạy mỗi 1 phút để kiểm tra
        timer.scheduleAtFixedRate(new TimerTask() {
            @Override
            public void run() {
                cancelExpiredBookings();
            }
        }, 60000, 60000); // Bắt đầu sau 1 phút, lặp lại mỗi 1 phút
    }
    
    public static void stop() {
        if (timer != null) {
            timer.cancel();
            timer = null;
        }
    }
    
    private static void cancelExpiredBookings() {
        String sql = "UPDATE bookings SET status = 'Đã hủy' " +
                     "WHERE status IN ('Đang xử lý', 'Chưa thanh toán') " +
                     "AND booking_date < DATE_SUB(NOW(), INTERVAL 10 MINUTE)";
        
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            int rowsAffected = stmt.executeUpdate();
            if (rowsAffected > 0) {
                System.out.println("Đã tự động hủy " + rowsAffected + " booking quá hạn");
            }
        } catch (Exception e) {
            System.err.println("Lỗi khi hủy booking quá hạn: " + e.getMessage());
            e.printStackTrace();
        }
    }
}

