<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${user != null ? 'Sửa' : 'Thêm'} Người dùng - Admin</title>
    <style>
        .container {
            width: 60%;
            margin: 20px auto;
            font-family: Arial, sans-serif;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="text"],
        input[type="email"],
        input[type="password"],
        select {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .btn {
            padding: 10px 20px;
            margin-right: 10px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .btn-primary {
            background-color: #4CAF50;
            color: white;
        }
        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        .error {
            color: red;
            margin-bottom: 15px;
            padding: 10px;
            background-color: #ffe6e6;
            border: 1px solid #ff9999;
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>${user != null ? '✏️ Sửa' : '➕ Thêm'} Người dùng</h1>
        
        <c:if test="${not empty errorMessage}">
            <div class="error">
                <strong>Lỗi:</strong> ${errorMessage}
            </div>
        </c:if>

        <form method="POST" action="<%= request.getContextPath() %>/admin/user/save">
            <c:if test="${user != null}">
                <input type="hidden" name="id" value="${user.id}" />
            </c:if>

            <div class="form-group">
                <label for="username">Tên đăng nhập (Username) *</label>
                <input type="text" id="username" name="username" 
                       value="${user != null ? user.username : ''}" 
                       required />
            </div>

            <div class="form-group">
                <label for="password">Mật khẩu (Password) *</label>
                <input type="password" id="password" name="password" 
                       value="${user != null ? user.password : ''}" 
                       required />
            </div>

            <div class="form-group">
                <label for="email">Email *</label>
                <input type="email" id="email" name="email" 
                       value="${user != null ? user.email : ''}" 
                       required />
            </div>

            <div class="form-group">
                <label for="role">Quyền (Role) *</label>
                <select id="role" name="role" required>
                    <option value="user" ${user != null && user.role == 'user' ? 'selected' : ''}>Người dùng</option>
                    <option value="admin" ${user != null && user.role == 'admin' ? 'selected' : ''}>Quản trị viên</option>
                </select>
            </div>

            <div class="form-group">
                <button type="submit" class="btn btn-primary">
                    ${user != null ? 'Cập nhật' : 'Thêm mới'}
                </button>
                <a href="<%= request.getContextPath() %>/manage-users" class="btn btn-secondary">
                    Hủy
                </a>
            </div>
        </form>

        <p style="margin-top: 30px;">
            <a href="<%= request.getContextPath() %>/manage-users">← Quay lại Danh sách</a>
        </p>
    </div>
</body>
</html>

