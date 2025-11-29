<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Room" %>
<%@ page import="model.User" %>
<%@ page import="dao.CinemaDAO" %>
<%@ page import="model.Cinema" %>
<%
    List<Room> rooms = (List<Room>) request.getAttribute("rooms");
    User admin = (User) session.getAttribute("user");
    CinemaDAO cinemaDAO = new CinemaDAO();

    if (admin == null || !admin.isAdmin()) {
        response.sendRedirect("../home.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách phòng chiếu - Quản trị</title>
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
    <h2 class="mb-4">🎬 Danh sách phòng chiếu</h2>

    <a href="<%= request.getContextPath() %>/admin/room/form" class="btn btn-success mb-3">➕ Thêm phòng mới</a>

    <table class="table table-bordered table-hover">
        <thead class="table-dark text-center">
        <tr>
            <th>ID</th>
            <th>Rạp chiếu</th>
            <th>Tên phòng</th>
            <th>Tổng số ghế</th>
            <th>Layout ghế</th>
            <th>Trạng thái</th>
            <th>Hành động</th>
        </tr>
        </thead>
        <tbody>
        <% if (rooms != null && !rooms.isEmpty()) {
            for (Room r : rooms) {
                Cinema cinema = cinemaDAO.getCinemaById(r.getCinemaId());
        %>
            <tr>
                <td><%= r.getId() %></td>
                <td><%= cinema != null ? cinema.getName() : "N/A" %></td>
                <td><%= r.getRoomName() %></td>
                <td><%= r.getTotalSeats() %></td>
                <td><%= r.getSeatLayout() != null ? r.getSeatLayout() : "Chưa có" %></td>
                <td>
                    <span class="badge <%= "active".equals(r.getStatus()) ? "bg-success" : "bg-secondary" %>">
                        <%= "active".equals(r.getStatus()) ? "Hoạt động" : "Ngừng hoạt động" %>
                    </span>
                </td>
                <td class="text-center">
                    <a href="<%= request.getContextPath() %>/admin/room/form?id=<%= r.getId() %>" class="btn btn-sm btn-warning">Sửa</a>
                    <a href="<%= request.getContextPath() %>/admin/room/delete?id=<%= r.getId() %>" class="btn btn-sm btn-danger" onclick="return confirm('Bạn có chắc muốn xoá phòng này không?')">Xoá</a>
                </td>
            </tr>
        <% }
        } else { %>
            <tr>
                <td colspan="7" class="text-center text-muted">Không có phòng nào trong danh sách.</td>
            </tr>
        <% } %>
        </tbody>
    </table>
</div>

</body>
</html>

