<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    if (request.getAttribute("userList") == null) {
        response.sendRedirect(request.getContextPath() + "/manage-users");
        return;
    }
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Người dùng - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        :root {
            --gradient-1: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --gradient-2: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        
        body {
            background: var(--gradient-1);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .navbar {
            background: rgba(26, 26, 26, 0.95) !important;
            backdrop-filter: blur(10px);
        }
        
        .admin-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
            margin: 30px auto;
            max-width: 1400px;
        }
        
        .admin-header {
            background: var(--gradient-2);
            color: white;
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
        }
        
        .table {
            border-radius: 10px;
            overflow: hidden;
        }
        
        .table thead {
            background: var(--gradient-2);
            color: white;
        }
        
        .table tbody tr {
            transition: all 0.2s;
        }
        
        .table tbody tr:hover {
            background: #f8f9fa;
        }
        
        .badge-role {
            padding: 5px 10px;
            border-radius: 5px;
            font-size: 0.85rem;
        }
        
        .badge-admin {
            background: #dc3545;
            color: white;
        }
        
        .badge-user {
            background: #28a745;
            color: white;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="<%= request.getContextPath() %>/admin/dashboard.jsp">
                <i class="bi bi-arrow-left"></i> Dashboard
            </a>
            <div class="ms-auto">
                <a href="<%= request.getContextPath() %>/logout.jsp" class="btn btn-outline-light">
                    <i class="bi bi-box-arrow-right"></i> Đăng xuất
                </a>
            </div>
        </div>
    </nav>

    <div class="container py-4">
        <div class="admin-container">
            <div class="admin-header">
                <h2><i class="bi bi-people"></i> Quản lý Người dùng</h2>
            </div>
        
            <a href="<%= request.getContextPath() %>/admin/user/form" class="btn btn-success mb-4">
                <i class="bi bi-person-plus"></i> Thêm Người dùng Mới
            </a>

            <div class="table-responsive">
                <table class="table table-hover">
            <thead>
                <tr>
                    <th>ID</th>
                            <th>Tên đăng nhập</th>
                    <th>Email</th>
                            <th>Quyền</th>
                    <th>Trạng thái</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="user" items="${userList}">
                    <tr>
                        <td><c:out value="${user.id}" /></td>
                                <td><strong><c:out value="${user.username}" /></strong></td>
                        <td><c:out value="${user.email}" /></td>
                                <td>
                                    <span class="badge-role ${user.role == 'admin' ? 'badge-admin' : 'badge-user'}">
                                        <c:out value="${user.role}" />
                                    </span>
                                </td>
                                <td>
                                    <span class="badge bg-success">Hoạt động</span>
                                </td>
                        <td>
                                    <a href="<%= request.getContextPath() %>/admin/user/form?id=<c:out value='${user.id}' />" 
                                       class="btn btn-sm btn-warning">
                                        <i class="bi bi-pencil"></i> Sửa
                                    </a>
                                    <a href="<%= request.getContextPath() %>/admin/user/delete?id=<c:out value='${user.id}' />" 
                                       class="btn btn-sm btn-danger"
                                       onclick="return confirm('Bạn có chắc chắn muốn xóa người dùng này?');">
                                        <i class="bi bi-trash"></i> Xóa
                                    </a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty userList}">
                    <tr>
                                <td colspan="6" class="text-center text-muted py-5">
                                    <i class="bi bi-inbox" style="font-size: 3rem;"></i>
                                    <p class="mt-3">Không có người dùng nào.</p>
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
