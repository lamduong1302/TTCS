<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="model.Showtime" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Movie" %>
<%@ page import="model.Cinema" %>
<%@ page import="model.Room" %>
<%@ page import="model.User" %>
<%
    Showtime showtime = (Showtime) request.getAttribute("showtime");
    List<Movie> movies = (List<Movie>) request.getAttribute("movies");
    List<Cinema> cinemas = (List<Cinema>) request.getAttribute("cinemas");
    List<Room> rooms = (List<Room>) request.getAttribute("rooms");
    User admin = (User) session.getAttribute("user");

    if (admin == null || !admin.isAdmin()) {
        response.sendRedirect("../home.jsp");
        return;
    }
    
    boolean isEdit = showtime != null;
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= isEdit ? "Sửa suất chiếu" : "Thêm suất chiếu mới" %> - Quản trị</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark px-3">
        <a class="navbar-brand" href="<%= request.getContextPath() %>/admin/showtime/list">⬅ Danh sách suất chiếu</a>
        <div class="navbar-text text-white ms-4">
            👋 Xin chào, <strong><%= admin.getUsername() %></strong>
        </div>
    </nav>

<div class="container my-4">
    <h2 class="mb-4"><%= isEdit ? "✏️ Sửa suất chiếu" : "➕ Thêm suất chiếu mới" %></h2>
    
    <% if (errorMessage != null) { %>
    <div class="alert alert-danger alert-dismissible fade show" role="alert">
        <i class="bi bi-exclamation-triangle"></i> <%= errorMessage %>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <% } %>

    <form method="post" action="<%= request.getContextPath() %>/admin/showtime/save">
        <% if (isEdit) { %>
            <input type="hidden" name="id" value="<%= showtime.getId() %>">
        <% } %>

        <div class="mb-3">
            <label for="movieId" class="form-label">Phim <span class="text-danger">*</span></label>
            <select class="form-select" id="movieId" name="movieId" required>
                <option value="">-- Chọn phim --</option>
                <% if (movies != null && !movies.isEmpty()) {
                    for (Movie m : movies) { %>
                    <option value="<%= m.getId() %>" 
                            <%= isEdit && showtime != null && showtime.getMovieId() == m.getId() ? "selected" : "" %>>
                        <%= m.getTitle() %>
                    </option>
                <% }
                } else { %>
                    <option value="" disabled>Không có phim nào. Vui lòng thêm phim trước.</option>
                <% } %>
            </select>
        </div>

        <div class="mb-3">
            <label for="cinemaId" class="form-label">Rạp chiếu <span class="text-danger">*</span></label>
            <select class="form-select" id="cinemaId" name="cinemaId" required>
                <option value="">-- Chọn rạp --</option>
                <% if (cinemas != null && !cinemas.isEmpty()) {
                    for (Cinema c : cinemas) { %>
                    <option value="<%= c.getId() %>" 
                            <%= isEdit && showtime != null && showtime.getCinemaId() == c.getId() ? "selected" : "" %>>
                        <%= c.getName() %>
                    </option>
                <% }
                } else { %>
                    <option value="" disabled>Không có rạp nào. Vui lòng thêm rạp trước.</option>
                <% } %>
            </select>
        </div>

        <div class="mb-3">
            <label for="roomId" class="form-label">Phòng chiếu <span class="text-danger">*</span></label>
            <select class="form-select" id="roomId" name="roomId" required>
                <option value="">-- Chọn phòng --</option>
                <% if (rooms != null && !rooms.isEmpty()) {
                    for (Room r : rooms) { %>
                    <option value="<%= r.getId() %>" 
                            <%= isEdit && showtime != null && showtime.getRoomId() == r.getId() ? "selected" : "" %>>
                        <%= r.getRoomName() %>
                    </option>
                <% }
                } else { %>
                    <option value="" disabled>Không có phòng nào. Vui lòng thêm phòng trước.</option>
                <% } %>
            </select>
        </div>

        <div class="mb-3">
            <label for="showDate" class="form-label">Ngày chiếu <span class="text-danger">*</span></label>
            <input type="date" class="form-control" id="showDate" name="showDate" 
                   value="<%= isEdit && showtime.getShowDate() != null ? showtime.getShowDate().toString() : "" %>" required>
        </div>

        <div class="mb-3">
            <label for="showTime" class="form-label">Giờ chiếu (HH:mm) <span class="text-danger">*</span></label>
            <input type="time" class="form-control" id="showTime" name="showTime" 
                   value="<%= isEdit && showtime.getShowTime() != null ? showtime.getShowTime().toString().substring(0, 5) : "" %>" required>
        </div>

        <div class="mb-3">
            <label for="price" class="form-label">Giá vé <span class="text-danger">*</span></label>
            <input type="number" class="form-control" id="price" name="price" 
                   value="<%= isEdit && showtime.getPrice() != null ? showtime.getPrice() : "" %>" min="0" step="1000" required>
        </div>

        <div class="mb-3">
            <label for="availableSeats" class="form-label">Số ghế còn lại <span class="text-danger">*</span></label>
            <input type="number" class="form-control" id="availableSeats" name="availableSeats" 
                   value="<%= isEdit && showtime.getAvailableSeats() > 0 ? showtime.getAvailableSeats() : "" %>" min="0" required>
        </div>

        <div class="mb-3">
            <label for="status" class="form-label">Trạng thái</label>
            <select class="form-select" id="status" name="status">
                <option value="active" <%= isEdit && "active".equals(showtime.getStatus()) ? "selected" : "" %>>Hoạt động</option>
                <option value="cancelled" <%= isEdit && "cancelled".equals(showtime.getStatus()) ? "selected" : "" %>>Đã hủy</option>
                <option value="full" <%= isEdit && "full".equals(showtime.getStatus()) ? "selected" : "" %>>Hết chỗ</option>
            </select>
        </div>

        <button type="submit" class="btn btn-primary">Lưu</button>
        <a href="<%= request.getContextPath() %>/admin/showtime/list" class="btn btn-secondary">Hủy</a>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

