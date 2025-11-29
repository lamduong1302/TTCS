<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="model.Room" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Cinema" %>
<%@ page import="model.User" %>
<%
    Room room = (Room) request.getAttribute("room");
    List<Cinema> cinemas = (List<Cinema>) request.getAttribute("cinemas");
    User admin = (User) session.getAttribute("user");

    if (admin == null || !admin.isAdmin()) {
        response.sendRedirect("../home.jsp");
        return;
    }
    
    boolean isEdit = room != null;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= isEdit ? "Sửa phòng" : "Thêm phòng mới" %> - Quản trị</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark px-3">
        <a class="navbar-brand" href="<%= request.getContextPath() %>/admin/room/list">⬅ Danh sách phòng</a>
        <div class="navbar-text text-white ms-4">
            👋 Xin chào, <strong><%= admin.getUsername() %></strong>
        </div>
    </nav>

<div class="container my-4">
    <h2 class="mb-4"><%= isEdit ? "✏️ Sửa phòng chiếu" : "➕ Thêm phòng chiếu mới" %></h2>

    <form method="post" action="<%= request.getContextPath() %>/admin/room/save">
        <% if (isEdit) { %>
            <input type="hidden" name="id" value="<%= room.getId() %>">
        <% } %>

        <div class="mb-3">
            <label for="cinemaId" class="form-label">Rạp chiếu <span class="text-danger">*</span></label>
            <select class="form-select" id="cinemaId" name="cinemaId" required>
                <option value="">-- Chọn rạp --</option>
                <% if (cinemas != null) {
                    for (Cinema c : cinemas) { %>
                    <option value="<%= c.getId() %>" 
                            <%= isEdit && room.getCinemaId() == c.getId() ? "selected" : "" %>>
                        <%= c.getName() %>
                    </option>
                <% }
                } %>
            </select>
        </div>

        <div class="mb-3">
            <label for="roomName" class="form-label">Tên phòng <span class="text-danger">*</span></label>
            <input type="text" class="form-control" id="roomName" name="roomName" 
                   value="<%= isEdit ? room.getRoomName() : "" %>" required>
        </div>

        <div class="mb-3">
            <label for="totalSeats" class="form-label">Tổng số ghế <span class="text-danger">*</span></label>
            <input type="number" class="form-control" id="totalSeats" name="totalSeats" 
                   value="<%= isEdit ? room.getTotalSeats() : "" %>" min="1" required>
        </div>

        <div class="mb-3">
            <label for="seatLayout" class="form-label">Layout ghế (JSON hoặc mô tả)</label>
            <textarea class="form-control" id="seatLayout" name="seatLayout" rows="3"><%= isEdit && room.getSeatLayout() != null ? room.getSeatLayout() : "" %></textarea>
            <small class="form-text text-muted">Ví dụ: {"rows": 10, "seatsPerRow": 20}</small>
        </div>

        <div class="mb-3">
            <label for="status" class="form-label">Trạng thái</label>
            <select class="form-select" id="status" name="status">
                <option value="active" <%= isEdit && "active".equals(room.getStatus()) ? "selected" : "" %>>Hoạt động</option>
                <option value="inactive" <%= isEdit && "inactive".equals(room.getStatus()) ? "selected" : "" %>>Ngừng hoạt động</option>
                <option value="maintenance" <%= isEdit && "maintenance".equals(room.getStatus()) ? "selected" : "" %>>Bảo trì</option>
            </select>
        </div>

        <button type="submit" class="btn btn-primary">Lưu</button>
        <a href="<%= request.getContextPath() %>/admin/room/list" class="btn btn-secondary">Hủy</a>
    </form>
</div>

</body>
</html>

