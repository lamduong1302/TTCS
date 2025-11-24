package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {

    private static final String jdbcURL = "jdbc:mysql://localhost:3306/TTCS";
    private static final String jdbcUsername = "root";
    private static final String jdbcPassword = "";

    public static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }
}
