<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.text.*, java.util.*" %>
<%@ page import="java.util.*,java.sql.*" %>
<%
    List<String> movieTitles = new ArrayList<>();
    List<Double> revenues = new ArrayList<>();
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/rapchieuphim", "root", "");
        String sqlTop5 = "SELECT title, (views * price_standard) AS revenue FROM movies ORDER BY revenue DESC LIMIT 5";
        PreparedStatement psTop5 = conn.prepareStatement(sqlTop5);
        ResultSet rsTop5 = psTop5.executeQuery();
        while (rsTop5.next()) {
            movieTitles.add(rsTop5.getString("title"));
            revenues.add(rsTop5.getDouble("revenue"));
        }
        rsTop5.close();
        psTop5.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<%
    String role = (String) session.getAttribute("role");
    if (role == null || !role.equals("admin")) {
        response.sendRedirect("../login.jsp");
        return;
    }

    int movieCount = 0, totalViews = 0;
    double maxPrice = 0, minPrice = 0, avgPrice = 0;
    String topMovie = "", lowMovie = "";
    double topRevenue = 0, lowRevenue = 0;

    NumberFormat currencyFormatter = NumberFormat.getCurrencyInstance(new Locale("vi", "VN"));

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/rapchieuphim", "root", "");

        String sql = "SELECT COUNT(*) AS movie_count, " +
                     "SUM(views) AS total_views, " +
                     "MAX(price_standard) AS max_price, " +
                     "MIN(price_standard) AS min_price, " +
                     "AVG(price_standard) AS avg_price " +
                     "FROM movies";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            movieCount = rs.getInt("movie_count");
            totalViews = rs.getInt("total_views");
            maxPrice = rs.getDouble("max_price");
            minPrice = rs.getDouble("min_price");
            avgPrice = rs.getDouble("avg_price");
        }
        rs.close();
        ps.close();

        String topSql = "SELECT title, (views * price_standard) AS revenue " +
                        "FROM movies ORDER BY revenue DESC LIMIT 1";
        ps = conn.prepareStatement(topSql);
        rs = ps.executeQuery();
        if (rs.next()) {
            topMovie = rs.getString("title");
            topRevenue = rs.getDouble("revenue");
        }
        rs.close();
        ps.close();

        String lowSql = "SELECT title, (views * price_standard) AS revenue " +
                        "FROM movies ORDER BY revenue ASC LIMIT 1";
        ps = conn.prepareStatement(lowSql);
        rs = ps.executeQuery();
        if (rs.next()) {
            lowMovie = rs.getString("title");
            lowRevenue = rs.getDouble("revenue");
        }
        rs.close();
        ps.close();

        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <title>Thống kê Phim</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
            padding: 40px;
        }
        .container {
            max-width: 800px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
        }
        h1 {
            text-align: center;
            color: #333;
        }
        ul {
            list-style-type: none;
            padding-left: 0;
        }
        li {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
        strong {
            color: #007bff;
        }
        .back {
            margin-top: 20px;
            display: inline-block;
            text-decoration: none;
            padding: 10px 20px;
            background-color: #6c757d;
            color: white;
            border-radius: 5px;
        }
        .back:hover {
            background-color: #5a6268;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📊 Thống kê Phim</h1>
        <ul>
            <li>🎬 Số lượng phim: <strong><%= movieCount %></strong></li>
            <li>👁️ Tổng lượt xem: <strong><%= totalViews %></strong></li>
            <li>💵 Giá vé cao nhất: <strong><%= currencyFormatter.format(maxPrice) %></strong></li>
            <li>💴 Giá vé thấp nhất: <strong><%= currencyFormatter.format(minPrice) %></strong></li>
            <li>📈 Giá vé trung bình: <strong><%= currencyFormatter.format(avgPrice) %></strong></li>
            <li>🏆 Phim doanh thu cao nhất: <strong><%= topMovie %></strong> – <%= currencyFormatter.format(topRevenue) %></li>
            <li>📉 Phim doanh thu thấp nhất: <strong><%= lowMovie %></strong> – <%= currencyFormatter.format(lowRevenue) %></li>
        </ul>
        <h2>Biểu đồ doanh thu top 5 phim</h2>
        <canvas id="revenueChart" width="600" height="400"></canvas>

    <a class="back" href="dashboard.jsp">← Quay lại Bảng điều khiển</a>
    </div>
            <script src="https://cdn.jsdelivr.net/npm/chart.js"></script> <!-- nếu chưa có ở head thì chèn đây -->

            <script>
    const movieTitles = <%= new com.google.gson.Gson().toJson(movieTitles) %>;
    const revenues = <%= new com.google.gson.Gson().toJson(revenues) %>;

    const ctx = document.getElementById('revenueChart').getContext('2d');
    const revenueChart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: movieTitles,
            datasets: [{
                label: 'Doanh thu (VNĐ)',
                data: revenues,
                backgroundColor: 'rgba(54, 162, 235, 0.7)',
                borderColor: 'rgba(54, 162, 235, 1)',
                borderWidth: 1
            }]
        },
        options: {
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: {
                        callback: function(value) {
                            return value.toLocaleString('vi-VN', {style: 'currency', currency: 'VND'});
                        }
                    }
                }
            }
        }
    });
            </script>

</body>
</html>
