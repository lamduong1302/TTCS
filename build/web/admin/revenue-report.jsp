<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.sql.*, java.text.*, java.util.*" %>
<%@ page import="dao.DBConnect" %>
<%
    String role = (String) session.getAttribute("role");
    model.User user = (model.User) session.getAttribute("user");
    if (user == null || !user.isAdmin()) {
        response.sendRedirect("../login.jsp");
        return;
    }

    int movieCount = 0, totalViews = 0;
    double maxPrice = 0, minPrice = 0, avgPrice = 0;
    String topMovie = "", lowMovie = "";
    double topRevenue = 0, lowRevenue = 0;
    List<String> movieTitles = new ArrayList<>();
    List<Double> revenues = new ArrayList<>();

    NumberFormat currencyFormatter = NumberFormat.getCurrencyInstance(new Locale("vi", "VN"));

    try {
        Connection conn = DBConnect.getConnection();

        // Get movie count
        String sql = "SELECT COUNT(*) AS movie_count FROM movies";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            movieCount = rs.getInt("movie_count");
        }
        rs.close();
        ps.close();

        // Get total views
        String viewsSql = "SELECT SUM(views) AS total_views FROM movies";
        ps = conn.prepareStatement(viewsSql);
        rs = ps.executeQuery();
        if (rs.next()) {
            totalViews = rs.getInt("total_views");
        }
        rs.close();
        ps.close();

        // Get revenue statistics from actual bookings (only paid orders)
        String revenueSql = "SELECT " +
                           "COUNT(DISTINCT b.movie_id) AS movie_count, " +
                           "SUM(b.total_price) AS total_revenue, " +
                           "MAX(b.total_price) AS max_price, " +
                           "MIN(b.total_price) AS min_price, " +
                           "AVG(b.total_price) AS avg_price " +
                           "FROM bookings b " +
                           "WHERE b.status = 'Đã thanh toán'";
        ps = conn.prepareStatement(revenueSql);
        rs = ps.executeQuery();
        if (rs.next()) {
            maxPrice = rs.getDouble("max_price");
            minPrice = rs.getDouble("min_price");
            avgPrice = rs.getDouble("avg_price");
        }
        rs.close();
        ps.close();

        // Get top movie by revenue (from actual bookings)
        String topSql = "SELECT m.title, SUM(b.total_price) AS revenue " +
                       "FROM bookings b " +
                       "JOIN movies m ON b.movie_id = m.id " +
                       "WHERE b.status = 'Đã thanh toán' " +
                       "GROUP BY m.id, m.title " +
                       "ORDER BY revenue DESC LIMIT 1";
        ps = conn.prepareStatement(topSql);
        rs = ps.executeQuery();
        if (rs.next()) {
            topMovie = rs.getString("title");
            topRevenue = rs.getDouble("revenue");
        }
        rs.close();
        ps.close();

        // Get lowest revenue movie
        String lowSql = "SELECT m.title, SUM(b.total_price) AS revenue " +
                       "FROM bookings b " +
                       "JOIN movies m ON b.movie_id = m.id " +
                       "WHERE b.status = 'Đã thanh toán' " +
                       "GROUP BY m.id, m.title " +
                       "ORDER BY revenue ASC LIMIT 1";
        ps = conn.prepareStatement(lowSql);
        rs = ps.executeQuery();
        if (rs.next()) {
            lowMovie = rs.getString("title");
            lowRevenue = rs.getDouble("revenue");
        }
        rs.close();
        ps.close();

        // Get top 5 movies by revenue from actual bookings
        String sqlTop5 = "SELECT m.title, SUM(b.total_price) AS revenue " +
                        "FROM bookings b " +
                        "JOIN movies m ON b.movie_id = m.id " +
                        "WHERE b.status = 'Đã thanh toán' " +
                        "GROUP BY m.id, m.title " +
                        "ORDER BY revenue DESC LIMIT 5";
        ps = conn.prepareStatement(sqlTop5);
        rs = ps.executeQuery();
        while (rs.next()) {
            movieTitles.add(rs.getString("title"));
            revenues.add(rs.getDouble("revenue"));
        }
        rs.close();
        ps.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
    
    // Convert lists to JSON strings manually
    StringBuilder titlesJson = new StringBuilder("[");
    for (int i = 0; i < movieTitles.size(); i++) {
        if (i > 0) titlesJson.append(",");
        titlesJson.append("\"").append(movieTitles.get(i).replace("\"", "\\\"")).append("\"");
    }
    titlesJson.append("]");
    
    StringBuilder revenuesJson = new StringBuilder("[");
    for (int i = 0; i < revenues.size(); i++) {
        if (i > 0) revenuesJson.append(",");
        revenuesJson.append(revenues.get(i));
    }
    revenuesJson.append("]");
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thống kê Doanh thu - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        :root {
            --gradient-1: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --gradient-2: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        
        body {
            background: var(--gradient-1);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .navbar {
            background: rgba(26, 26, 26, 0.95) !important;
            backdrop-filter: blur(10px);
        }
        
        .admin-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
            margin: 30px auto;
            max-width: 1200px;
        }
        
        .admin-header {
            background: var(--gradient-2);
            color: white;
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
            text-align: center;
        }
        
        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            border-left: 4px solid;
        }
        
        .stat-card.primary {
            border-left-color: #007bff;
        }
        
        .stat-card.success {
            border-left-color: #28a745;
        }
        
        .stat-card.warning {
            border-left-color: #ffc107;
        }
        
        .stat-card.danger {
            border-left-color: #dc3545;
        }
        
        .stat-value {
            font-size: 2rem;
            font-weight: bold;
            color: #333;
        }
        
        .stat-label {
            color: #666;
            font-size: 0.9rem;
            margin-top: 5px;
        }
        
        .chart-container {
            background: white;
            border-radius: 15px;
            padding: 30px;
            margin-top: 30px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="<%= request.getContextPath() %>/admin/dashboard.jsp">
                <i class="bi bi-arrow-left"></i> Dashboard
            </a>
            <div class="ms-auto">
                <a href="<%= request.getContextPath() %>/logout.jsp" class="btn btn-outline-light">
                    <i class="bi bi-box-arrow-right"></i> Đăng xuất
                </a>
            </div>
        </div>
    </nav>

    <div class="container py-4">
        <div class="admin-container">
            <div class="admin-header">
                <h2><i class="bi bi-graph-up"></i> Thống kê Doanh thu</h2>
            </div>

            <div class="row g-4">
                <div class="col-md-3">
                    <div class="stat-card primary">
                        <div class="stat-value"><%= movieCount %></div>
                        <div class="stat-label"><i class="bi bi-film"></i> Tổng số phim</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card success">
                        <div class="stat-value"><%= String.format("%,d", totalViews) %></div>
                        <div class="stat-label"><i class="bi bi-eye"></i> Tổng lượt xem</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card warning">
                        <div class="stat-value"><%= String.format("%,.0f", maxPrice) %> đ</div>
                        <div class="stat-label"><i class="bi bi-arrow-up"></i> Đơn hàng cao nhất</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card danger">
                        <div class="stat-value"><%= String.format("%,.0f", minPrice) %> đ</div>
                        <div class="stat-label"><i class="bi bi-arrow-down"></i> Đơn hàng thấp nhất</div>
                    </div>
                </div>
            </div>

            <div class="row g-4 mt-2">
                <div class="col-md-6">
                    <div class="stat-card">
                        <div class="stat-value text-success"><%= String.format("%,.0f", avgPrice) %> đ</div>
                        <div class="stat-label"><i class="bi bi-calculator"></i> Giá trị đơn hàng trung bình</div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="stat-card">
                        <div class="stat-value text-primary"><%= String.format("%,.0f", topRevenue) %> đ</div>
                        <div class="stat-label"><i class="bi bi-trophy"></i> Doanh thu cao nhất: <strong><%= topMovie %></strong></div>
                    </div>
                </div>
            </div>

            <div class="chart-container">
                <h4 class="mb-4"><i class="bi bi-bar-chart"></i> Biểu đồ doanh thu Top 5 phim</h4>
                <canvas id="revenueChart" height="100"></canvas>
            </div>
        </div>
    </div>

            <script>
        const movieTitles = <%= titlesJson.toString() %>;
        const revenues = <%= revenuesJson.toString() %>;

    const ctx = document.getElementById('revenueChart').getContext('2d');
    const revenueChart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: movieTitles,
            datasets: [{
                label: 'Doanh thu (VNĐ)',
                data: revenues,
                    backgroundColor: 'rgba(102, 126, 234, 0.7)',
                    borderColor: 'rgba(102, 126, 234, 1)',
                    borderWidth: 2,
                    borderRadius: 8
            }]
        },
        options: {
                responsive: true,
                maintainAspectRatio: true,
                plugins: {
                    legend: {
                        display: true,
                        position: 'top'
                    }
                },
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: {
                        callback: function(value) {
                                return value.toLocaleString('vi-VN') + ' đ';
                        }
                    }
                }
            }
        }
    });
            </script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
