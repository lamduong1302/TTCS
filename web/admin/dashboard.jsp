<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !role.equals("admin")) {
        response.sendRedirect("../login.jsp"); 
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 40px;
            background-color: #f5f5f5;
        }
        .dashboard {
            max-width: 800px;
            margin: auto;
            background: white;
            border-radius: 8px;
            box-shadow: 0 0 10px #ccc;
            padding: 30px;
        }
        h1 {
            text-align: center;
            color: #333;
        }
        .nav-links {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-top: 30px;
        }
        .nav-links a {
            text-decoration: none;
            padding: 12px 20px;
            background-color: #007bff;
            color: white;
            border-radius: 5px;
            transition: background 0.2s;
        }
        .nav-links a:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="dashboard">
        <h1>👑 Xin chào Quản trị viên!</h1>
        <p style="text-align:center;">Chọn chức năng bạn muốn quản lý:</p>

        <div class="nav-links">
            <a href="<%= request.getContextPath() %>/movies?action=list">🎬 Quản lý Phim</a>

            <a href="<%= request.getContextPath() %>/manage-users">👤 Quản lý Người dùng</a>
            <a href="<%= request.getContextPath() %>/manage-orders">🧾 Quản lý Đơn hàng</a>
            <a href="<%= request.getContextPath() %>/admin/revenue-report.jsp">📊 Thống kê Doanh thu</a>

            <a href="<%= request.getContextPath() %>/logout.jsp">🏠 Về Trang chính</a>

        </div>
    </div>
</body>
</html>
