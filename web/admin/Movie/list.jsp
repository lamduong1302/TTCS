<%@ page contentType="text/html;charset=UTF-8" language="java" %>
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
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách phim - Quản trị</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark px-3">
        <a class="navbar-brand" href="<%= request.getContextPath() %>/admin/dashboard.jsp">⬅ Dashboard</a>
        <div class="navbar-text text-white ms-4">
            👋 Xin chào, <strong><%= admin.getUsername() %></strong>
        </div>
        <div class="ms-auto">
            <a href="<%= request.getContextPath() %>/logout.jsp" class="btn btn-outline-light">Đăng xuất</a>
        </div>
    </nav>


<div class="container my-4">
    <h2 class="mb-4">🎬 Danh sách phim</h2>

    <a href="<%= request.getContextPath() %>/movies?action=add" class="btn btn-success mb-3">➕ Thêm phim mới</a>

    <table class="table table-bordered table-hover">
        <thead class="table-dark text-center">
        <tr>
            <th>ID</th>
            <th>Tiêu đề</th>
            <th>Thể loại</th>
            <th>Đạo diễn</th>
            <th>Năm phát hành</th>
            <th>Ngày phát hành</th>
            <th>Poster</th>
            <th>Mô tả</th>
            <th>Lượt xem</th>
            <th>Trailer</th>
            <th>Diễn viên chính</th>
            <th>Vé đã bán</th>
            <th>Giá vé chuẩn</th>
            <th>Hành động</th>
        </tr>
        </thead>
        <tbody>
        <% if (movies != null && !movies.isEmpty()) {
            for (Movie m : movies) { %>
            <tr>
                <td><%= m.getId() %></td>
                <td><%= m.getTitle() %></td>
                <td><%= m.getGenre() %></td>
                <td><%= m.getDirector() %></td>
                <td><%= m.getReleaseYear() %></td>
                <td><%= m.getReleaseDate() %></td>
                <td><img src="<%= request.getContextPath() + "/" + m.getPosterUrl() %>" width="80" alt="Poster phim" /></td>
                <td><%= m.getDescription() %></td>
                <td><%= m.getViews() %></td>
                <td><a href="<%= m.getTrailerUrl() %>" target="_blank">Xem trailer</a></td>
                <td><%= m.getMainActors() != null ? m.getMainActors() : "Không có" %></td>
                <td><%= m.getTicketsSold() %></td>
                <td><%= String.format("%,.0f đ", m.getPriceStandard()) %></td>
                <td class="text-center">
                    <a href="movies?action=edit&id=<%= m.getId() %>" class="btn btn-sm btn-warning">Sửa</a>
                    <a href="movies?action=delete&id=<%= m.getId() %>" class="btn btn-sm btn-danger" onclick="return confirm('Bạn có chắc muốn xoá phim này không?')">Xoá</a>
                </td>

            </tr>
        <% }
        } else { %>
            <tr>
                <td colspan="14" class="text-center text-muted">Không có phim nào trong danh sách.</td>
            </tr>
        <% } %>
        </tbody>
    </table>
        <footer class="custom-footer">
            <div class="container text-center">
                <p class="mb-1">© 2025 CGG Cinema. All rights reserved.</p>
                <p>Liên hệ: cgg@support.vn | SĐT: 0123 456 789</p>
            </div>
        </footer>

</div>

</body>
</html>
