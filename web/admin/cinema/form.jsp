<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="model.Cinema" %>
<%@ page import="model.User" %>
<%
    Cinema cinema = (Cinema) request.getAttribute("cinema");
    User admin = (User) session.getAttribute("user");

    if (admin == null || !admin.isAdmin()) {
        response.sendRedirect("../home.jsp");
        return;
    }
    
    boolean isEdit = cinema != null;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= isEdit ? "Sửa rạp" : "Thêm rạp mới" %> - Quản trị</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark px-3">
        <a class="navbar-brand" href="<%= request.getContextPath() %>/admin/cinema/list">⬅ Danh sách rạp</a>
        <div class="navbar-text text-white ms-4">
            👋 Xin chào, <strong><%= admin.getUsername() %></strong>
        </div>
    </nav>

<div class="container my-4">
    <h2 class="mb-4"><%= isEdit ? "✏️ Sửa rạp chiếu" : "➕ Thêm rạp chiếu mới" %></h2>

    <form method="post" action="<%= request.getContextPath() %>/admin/cinema/save">
        <% if (isEdit) { %>
            <input type="hidden" name="id" value="<%= cinema.getId() %>">
        <% } %>

        <div class="mb-3">
            <label for="name" class="form-label">Tên rạp <span class="text-danger">*</span></label>
            <input type="text" class="form-control" id="name" name="name" 
                   value="<%= isEdit ? cinema.getName() : "" %>" required>
        </div>

        <div class="mb-3">
            <label for="address" class="form-label">Địa chỉ <span class="text-danger">*</span></label>
            <input type="text" class="form-control" id="address" name="address" 
                   value="<%= isEdit ? cinema.getAddress() : "" %>" required>
        </div>

        <div class="mb-3">
            <label for="phone" class="form-label">Số điện thoại</label>
            <input type="text" class="form-control" id="phone" name="phone" 
                   value="<%= isEdit ? cinema.getPhone() : "" %>">
        </div>

        <div class="mb-3">
            <label for="email" class="form-label">Email</label>
            <input type="email" class="form-control" id="email" name="email" 
                   value="<%= isEdit ? cinema.getEmail() : "" %>">
        </div>

        <div class="mb-3">
            <label for="status" class="form-label">Trạng thái</label>
            <select class="form-select" id="status" name="status">
                <option value="active" <%= isEdit && "active".equals(cinema.getStatus()) ? "selected" : "" %>>Hoạt động</option>
                <option value="inactive" <%= isEdit && "inactive".equals(cinema.getStatus()) ? "selected" : "" %>>Ngừng hoạt động</option>
            </select>
        </div>

        <button type="submit" class="btn btn-primary">Lưu</button>
        <a href="<%= request.getContextPath() %>/admin/cinema/list" class="btn btn-secondary">Hủy</a>
    </form>
</div>

</body>
</html>

