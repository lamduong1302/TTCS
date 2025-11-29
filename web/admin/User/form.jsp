<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="model.User" %>
<%
    User user = (User) request.getAttribute("user");
    String errorMessage = (String) request.getAttribute("errorMessage");
    boolean isEdit = user != null && user.getId() > 0;
    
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
    <title><%= isEdit ? "Sửa người dùng" : "Thêm người dùng mới" %> - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .form-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
            margin: 30px auto;
            max-width: 600px;
        }
        .form-header {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
            text-align: center;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark" style="background: rgba(26, 26, 26, 0.95);">
        <div class="container-fluid">
            <a class="navbar-brand" href="<%= request.getContextPath() %>/manage-users">
                <i class="bi bi-arrow-left"></i> Quay lại
            </a>
            <div class="ms-auto">
                <a href="<%= request.getContextPath() %>/logout.jsp" class="btn btn-outline-light">
                    <i class="bi bi-box-arrow-right"></i> Đăng xuất
                </a>
            </div>
        </div>
    </nav>

    <div class="container py-4">
        <div class="form-container">
            <div class="form-header">
                <h2><i class="bi bi-person-<%= isEdit ? "check" : "plus" %>"></i> <%= isEdit ? "Sửa người dùng" : "Thêm người dùng mới" %></h2>
            </div>

            <% if (errorMessage != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-triangle"></i> <%= errorMessage %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } %>

            <form method="post" action="<%= request.getContextPath() %>/admin/user/save">
                <% if (isEdit) { %>
                    <input type="hidden" name="id" value="<%= user.getId() %>">
                <% } %>

                <div class="mb-3">
                    <label for="username" class="form-label">
                        <i class="bi bi-person"></i> Tên đăng nhập <span class="text-danger">*</span>
                    </label>
                    <input type="text" class="form-control" id="username" name="username" 
                           value="<%= user != null ? user.getUsername() : "" %>" required>
                </div>

                <div class="mb-3">
                    <label for="email" class="form-label">
                        <i class="bi bi-envelope"></i> Email <span class="text-danger">*</span>
                    </label>
                    <input type="email" class="form-control" id="email" name="email" 
                           value="<%= user != null ? user.getEmail() : "" %>" required>
                </div>

                <div class="mb-3">
                    <label for="password" class="form-label">
                        <i class="bi bi-lock"></i> Mật khẩu <span class="text-danger">*</span>
                    </label>
                    <input type="password" class="form-control" id="password" name="password" 
                           <%= isEdit ? "" : "required" %>>
                    <% if (isEdit) { %>
                        <small class="text-muted">Để trống nếu không muốn thay đổi mật khẩu</small>
                    <% } %>
                </div>

                <div class="mb-3">
                    <label for="role" class="form-label">
                        <i class="bi bi-shield-check"></i> Quyền
                    </label>
                    <select class="form-select" id="role" name="role">
                        <option value="user" <%= user != null && "user".equals(user.getRole()) ? "selected" : "" %>>Người dùng</option>
                        <option value="admin" <%= user != null && "admin".equals(user.getRole()) ? "selected" : "" %>>Quản trị viên</option>
                    </select>
                </div>

                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-check-circle"></i> <%= isEdit ? "Cập nhật" : "Thêm mới" %>
                    </button>
                    <a href="<%= request.getContextPath() %>/manage-users" class="btn btn-secondary">
                        <i class="bi bi-x-circle"></i> Hủy
                    </a>
                </div>
            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
