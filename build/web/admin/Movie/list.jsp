<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Movie" %>
<%@ page import="model.User" %>
<%
    List<Movie> movies = (List<Movie>) request.getAttribute("movies");
    User admin = (User) session.getAttribute("user");

    if (admin == null || !admin.isAdmin()) {
        response.sendRedirect("../home.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Phim - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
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
            max-width: 1600px;
        }
        
        .admin-header {
            background: var(--gradient-2);
            color: white;
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
        }
        
        .table {
            border-radius: 10px;
            overflow: hidden;
        }
        
        .table thead {
            background: var(--gradient-2);
            color: white;
        }
        
        .table tbody tr {
            transition: all 0.2s;
        }
        
        .table tbody tr:hover {
            background: #f8f9fa;
        }
        
        .btn-action {
            margin: 0 3px;
        }
        
        .poster-thumb {
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="<%= request.getContextPath() %>/admin/dashboard.jsp">
                <i class="bi bi-arrow-left"></i> Dashboard
            </a>
        <div class="navbar-text text-white ms-4">
                <i class="bi bi-person-circle"></i> <strong><%= admin.getUsername() %></strong>
        </div>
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
                <h2><i class="bi bi-film"></i> Quản lý Phim</h2>
            </div>

            <a href="<%= request.getContextPath() %>/admin/movie/form" class="btn btn-success mb-4">
                <i class="bi bi-plus-circle"></i> Thêm phim mới
            </a>

            <div class="table-responsive">
                <table class="table table-hover">
                    <thead>
        <tr>
            <th>ID</th>
                            <th>Poster</th>
            <th>Tiêu đề</th>
            <th>Thể loại</th>
            <th>Đạo diễn</th>
                            <th>Năm</th>
                            <th>Thời lượng</th>
            <th>Lượt xem</th>
            <th>Vé đã bán</th>
            <th>Hành động</th>
        </tr>
        </thead>
        <tbody>
        <% if (movies != null && !movies.isEmpty()) {
            for (Movie m : movies) { %>
            <tr>
                <td><%= m.getId() %></td>
                            <td>
                                <img src="<%= request.getContextPath() + "/" + m.getPosterUrl() %>" 
                                     width="60" alt="Poster" class="poster-thumb">
                            </td>
                            <td><strong><%= m.getTitle() %></strong></td>
                <td><%= m.getGenre() %></td>
                <td><%= m.getDirector() %></td>
                <td><%= m.getReleaseYear() %></td>
                            <td><%= m.getFormattedDuration() %></td>
                            <td><%= String.format("%,d", m.getViews()) %></td>
                <td><%= m.getTicketsSold() %></td>
                            <td>
                                <a href="<%= request.getContextPath() %>/admin/movie/form?id=<%= m.getId() %>" 
                                   class="btn btn-sm btn-warning btn-action">
                                    <i class="bi bi-pencil"></i> Sửa
                                </a>
                                <a href="<%= request.getContextPath() %>/admin/movie/delete?id=<%= m.getId() %>" 
                                   class="btn btn-sm btn-danger btn-action"
                                   onclick="return confirm('Bạn có chắc muốn xoá phim này không?')">
                                    <i class="bi bi-trash"></i> Xóa
                                </a>
                </td>
            </tr>
        <% }
        } else { %>
            <tr>
                            <td colspan="11" class="text-center text-muted py-5">
                                <i class="bi bi-inbox" style="font-size: 3rem;"></i>
                                <p class="mt-3">Không có phim nào trong danh sách.</p>
                            </td>
            </tr>
        <% } %>
        </tbody>
    </table>
            </div>
        </div>
</div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
