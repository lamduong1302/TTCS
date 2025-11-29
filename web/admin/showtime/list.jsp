<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Showtime" %>
<%@ page import="model.User" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.Movie" %>
<%@ page import="model.Cinema" %>
<%@ page import="model.Room" %>
<%
    List<Showtime> showtimes = (List<Showtime>) request.getAttribute("showtimes");
    if (showtimes == null) {
        showtimes = new java.util.ArrayList<>();
    }
    // Data loaded in servlet, not in JSP
    Map<Integer, Movie> movieMap = (Map<Integer, Movie>) request.getAttribute("movieMap");
    Map<Integer, Cinema> cinemaMap = (Map<Integer, Cinema>) request.getAttribute("cinemaMap");
    Map<Integer, Room> roomMap = (Map<Integer, Room>) request.getAttribute("roomMap");
    
    if (movieMap == null) movieMap = new java.util.HashMap<>();
    if (cinemaMap == null) cinemaMap = new java.util.HashMap<>();
    if (roomMap == null) roomMap = new java.util.HashMap<>();
    
    User admin = (User) session.getAttribute("user");

    if (admin == null || !admin.isAdmin()) {
        response.sendRedirect("../home.jsp");
        return;
    }
    
    String errorMsg = request.getParameter("error");
    if (errorMsg != null) {
        if ("delete_failed".equals(errorMsg)) {
            request.setAttribute("errorMessage", "Không thể xóa suất chiếu. Có thể đã có đơn đặt vé liên quan.");
        } else if ("invalid_id".equals(errorMsg)) {
            request.setAttribute("errorMessage", "ID suất chiếu không hợp lệ.");
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách suất chiếu - Quản trị</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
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
    <h2 class="mb-4">🎞️ Danh sách suất chiếu</h2>
    
    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="alert alert-danger alert-dismissible fade show" role="alert">
        <i class="bi bi-exclamation-triangle"></i> <%= request.getAttribute("errorMessage") %>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <% } %>

    <a href="<%= request.getContextPath() %>/admin/showtime/form" class="btn btn-success mb-3">➕ Thêm suất chiếu mới</a>

    <table class="table table-bordered table-hover">
        <thead class="table-dark text-center">
        <tr>
            <th>ID</th>
            <th>Phim</th>
            <th>Rạp</th>
            <th>Phòng</th>
            <th>Ngày chiếu</th>
            <th>Giờ chiếu</th>
            <th>Giá vé</th>
            <th>Ghế còn lại</th>
            <th>Trạng thái</th>
            <th>Hành động</th>
        </tr>
        </thead>
        <tbody>
        <% if (showtimes != null && !showtimes.isEmpty()) {
            for (Showtime st : showtimes) {
                Movie movie = movieMap.get(st.getMovieId());
                Cinema cinema = cinemaMap.get(st.getCinemaId());
                Room room = roomMap.get(st.getRoomId());
        %>
            <tr>
                <td><%= st.getId() %></td>
                <td><%= movie != null ? movie.getTitle() : "N/A" %></td>
                <td><%= cinema != null ? cinema.getName() : "N/A" %></td>
                <td><%= room != null ? room.getRoomName() : "N/A" %></td>
                <td><%= st.getShowDate() != null ? st.getShowDate().toString() : "N/A" %></td>
                <td><%= st.getShowTime() != null ? st.getShowTime().toString().substring(0, 5) : "N/A" %></td>
                <td><%= st.getPrice() != null ? String.format("%,.0f đ", st.getPrice()) : "N/A" %></td>
                <td><%= st.getAvailableSeats() > 0 ? st.getAvailableSeats() : 0 %></td>
                <td>
                    <span class="badge <%= "active".equals(st.getStatus()) ? "bg-success" : "bg-secondary" %>">
                        <%= "active".equals(st.getStatus()) ? "Hoạt động" : "Ngừng" %>
                    </span>
                </td>
                <td class="text-center">
                    <a href="<%= request.getContextPath() %>/admin/showtime/form?id=<%= st.getId() %>" class="btn btn-sm btn-warning">Sửa</a>
                    <a href="<%= request.getContextPath() %>/admin/showtime/delete?id=<%= st.getId() %>" class="btn btn-sm btn-danger" onclick="return confirm('Bạn có chắc muốn xoá suất chiếu này không?')">Xoá</a>
                </td>
            </tr>
        <% }
        } else { %>
            <tr>
                <td colspan="10" class="text-center text-muted">Không có suất chiếu nào trong danh sách.</td>
            </tr>
        <% } %>
        </tbody>
    </table>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

