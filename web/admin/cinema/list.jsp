<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Cinema" %>
<%@ page import="model.User" %>
<%
    List<Cinema> cinemas = (List<Cinema>) request.getAttribute("cinemas");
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
    <title>Danh sách rạp chiếu - Quản trị</title>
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
    <h2 class="mb-4">🎭 Danh sách rạp chiếu</h2>

    <a href="<%= request.getContextPath() %>/admin/cinema/form" class="btn btn-success mb-3">➕ Thêm rạp mới</a>

    <table class="table table-bordered table-hover">
        <thead class="table-dark text-center">
        <tr>
            <th>ID</th>
            <th>Tên rạp</th>
            <th>Địa chỉ</th>
            <th>Số điện thoại</th>
            <th>Email</th>
            <th>Trạng thái</th>
            <th>Hành động</th>
        </tr>
        </thead>
        <tbody>
        <% if (cinemas != null && !cinemas.isEmpty()) {
            for (Cinema c : cinemas) { %>
            <tr>
                <td><%= c.getId() %></td>
                <td><%= c.getName() %></td>
                <td><%= c.getAddress() %></td>
                <td><%= c.getPhone() %></td>
                <td><%= c.getEmail() %></td>
                <td>
                    <span class="badge <%= "active".equals(c.getStatus()) ? "bg-success" : "bg-secondary" %>">
                        <%= "active".equals(c.getStatus()) ? "Hoạt động" : "Ngừng hoạt động" %>
                    </span>
                </td>
                <td class="text-center">
                    <a href="<%= request.getContextPath() %>/admin/cinema/form?id=<%= c.getId() %>" class="btn btn-sm btn-warning">Sửa</a>
                    <a href="<%= request.getContextPath() %>/admin/cinema/delete?id=<%= c.getId() %>" class="btn btn-sm btn-danger" onclick="return confirm('Bạn có chắc muốn xoá rạp này không?')">Xoá</a>
                </td>
            </tr>
        <% }
        } else { %>
            <tr>
                <td colspan="7" class="text-center text-muted">Không có rạp nào trong danh sách.</td>
            </tr>
        <% } %>
        </tbody>
    </table>
</div>

</body>
</html>

