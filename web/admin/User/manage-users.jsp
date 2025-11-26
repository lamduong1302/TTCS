<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>👤 Quản lý Người dùng - Admin</title>
    <link rel="stylesheet" href="<c:url value='/css/admin.css'/>">
    <style>
        .container {
            width: 80%;
            margin: 20px auto;
            font-family: Arial, sans-serif;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
        }
        .action-btn {
            padding: 5px 10px;
            margin-right: 5px;
            cursor: pointer;
        }
        .add-btn {
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 10px 15px;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            margin-bottom: 10px;
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>👤 Quản lý Người dùng</h1>
        <p>Đây là khu vực quản lý thông tin tài khoản người dùng của hệ thống.</p>
        
        <a href="add-user.jsp" class="add-btn">➕ Thêm Người dùng Mới</a>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Tên đăng nhập (Username)</th>
                    <th>Email</th>
                    <th>Quyền (Role)</th>
                    <th>Trạng thái</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <%-- Vòng lặp JSTL để hiển thị danh sách người dùng --%>
                <%-- 
                <c:forEach var="user" items="${listUsers}">
                    <tr>
                        <td><c:out value="${user.id}" /></td>
                        <td><c:out value="${user.username}" /></td>
                        <td><c:out value="${user.email}" /></td>
                        <td><c:out value="${user.role}" /></td>
                        <td><c:out value="${user.status}" /></td>
                        <td>
                            <a href="edit-user?id=<c:out value='${user.id}' />" class="action-btn">Sửa</a>
                            <a href="delete-user?id=<c:out value='${user.id}' />" class="action-btn" onclick="return confirm('Bạn có chắc chắn muốn xóa người dùng này?');">Xóa</a>
                        </td>
                    </tr>
                </c:forEach>
                --%>

                <%-- Dữ liệu mẫu để minh họa --%>
                <tr>
                    <td>1</td>
                    <td>admin</td>
                    <td>admin@example.com</td>
                    <td>Quản trị viên</td>
                    <td>Hoạt động</td>
                    <td>
                        <button class="action-btn">Sửa</button>
                        <button class="action-btn">Xóa</button>
                    </td>
                </tr>
                <tr>
                    <td>2</td>
                    <td>nguyenvana</td>
                    <td>vana@gmail.com</td>
                    <td>Người dùng</td>
                    <td>Hoạt động</td>
                    <td>
                        <button class="action-btn">Sửa</button>
                        <button class="action-btn">Xóa</button>
                    </td>
                </tr>
            </tbody>
        </table>
        
        <p style="margin-top: 30px;">
            <a href="<c:url value='/admin/dashboard.jsp'/>">← Quay lại Dashboard</a>
        </p>

    </div>
</body>
</html>