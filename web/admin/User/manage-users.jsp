<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    // Nếu truy cập trực tiếp JSP mà không qua servlet, redirect đến servlet
    if (request.getAttribute("userList") == null) {
        response.sendRedirect(request.getContextPath() + "/manage-users");
        return;
    }
%>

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
        
        <a href="<%= request.getContextPath() %>/admin/user/form" class="add-btn">➕ Thêm Người dùng Mới</a>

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
                <c:forEach var="user" items="${userList}">
                    <tr>
                        <td><c:out value="${user.id}" /></td>
                        <td><c:out value="${user.username}" /></td>
                        <td><c:out value="${user.email}" /></td>
                        <td><c:out value="${user.role}" /></td>
                        <td>Hoạt động</td>
                        <td>
                            <a href="<%= request.getContextPath() %>/admin/user/form?id=<c:out value='${user.id}' />" class="action-btn">Sửa</a>
                            <a href="<%= request.getContextPath() %>/admin/user/delete?id=<c:out value='${user.id}' />" class="action-btn" onclick="return confirm('Bạn có chắc chắn muốn xóa người dùng này?');">Xóa</a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty userList}">
                    <tr>
                        <td colspan="6" style="text-align: center;">
                            Không có người dùng nào.
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
        
        <p style="margin-top: 30px;">
            <a href="<c:url value='/admin/dashboard.jsp'/>">← Quay lại Dashboard</a>
        </p>

    </div>
</body>
</html>