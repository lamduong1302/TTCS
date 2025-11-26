package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {

    private static final String jdbcURL = "jdbc:mysql://localhost:3306/TTCS";
    private static final String jdbcUsername = "root";
    private static final String jdbcPassword = "";

    public static Connection getConnection() throws Exception {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
            System.out.println("Kết nối DB thành công!");
            return conn;
        } catch (Exception e) {
            System.err.println("Lỗi kết nối DB:");
            e.printStackTrace();
            throw e;
        }
    }
}
