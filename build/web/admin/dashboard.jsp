<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page session="true" %>
<%
    String role = (String) session.getAttribute("role");
    model.User user = (model.User) session.getAttribute("user");
    if (user == null || !user.isAdmin()) {
        response.sendRedirect("../login.jsp"); 
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - CGG Cinema</title>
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
        
        .dashboard-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
            margin: 30px auto;
            max-width: 1000px;
        }
        
        .dashboard-header {
            background: var(--gradient-2);
            color: white;
            padding: 30px;
            border-radius: 15px;
            text-align: center;
            margin-bottom: 40px;
        }
        
        .dashboard-header h1 {
            margin: 0;
            font-size: 2.5rem;
        }
        
        .admin-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: all 0.3s;
            text-decoration: none;
            color: inherit;
            display: block;
        }
        
        .admin-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            color: inherit;
        }
        
        .admin-card-icon {
            font-size: 3rem;
            margin-bottom: 15px;
        }
        
        .admin-card-title {
            font-size: 1.3rem;
            font-weight: bold;
            margin-bottom: 10px;
        }
        
        .admin-card-desc {
            color: #666;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
    <div class="container py-4">
        <div class="dashboard-container">
            <div class="dashboard-header">
                <h1><i class="bi bi-shield-check"></i> Xin chào Quản trị viên!</h1>
                <p class="mb-0 mt-2">Chọn chức năng bạn muốn quản lý</p>
            </div>

            <div class="row g-4">
                <div class="col-md-6">
                    <a href="<%= request.getContextPath() %>/admin/movie/list" class="admin-card">
                        <div class="text-center">
                            <div class="admin-card-icon" style="color: #e50914;">
                                <i class="bi bi-film"></i>
                            </div>
                            <div class="admin-card-title">Quản lý Phim</div>
                            <div class="admin-card-desc">Thêm, sửa, xóa phim</div>
                        </div>
                    </a>
                </div>

                <div class="col-md-6">
                    <a href="<%= request.getContextPath() %>/manage-users" class="admin-card">
                        <div class="text-center">
                            <div class="admin-card-icon" style="color: #007bff;">
                                <i class="bi bi-people"></i>
                            </div>
                            <div class="admin-card-title">Quản lý Người dùng</div>
                            <div class="admin-card-desc">Quản lý tài khoản người dùng</div>
                        </div>
                    </a>
                </div>

                <div class="col-md-6">
                    <a href="<%= request.getContextPath() %>/manage-orders" class="admin-card">
                        <div class="text-center">
                            <div class="admin-card-icon" style="color: #28a745;">
                                <i class="bi bi-receipt"></i>
                            </div>
                            <div class="admin-card-title">Quản lý Đơn hàng</div>
                            <div class="admin-card-desc">Xem và quản lý đơn đặt vé</div>
                        </div>
                    </a>
                </div>

                <div class="col-md-6">
                    <a href="<%= request.getContextPath() %>/admin/revenue-report.jsp" class="admin-card">
                        <div class="text-center">
                            <div class="admin-card-icon" style="color: #ffc107;">
                                <i class="bi bi-graph-up"></i>
                            </div>
                            <div class="admin-card-title">Thống kê Doanh thu</div>
                            <div class="admin-card-desc">Xem báo cáo doanh thu</div>
                        </div>
                    </a>
                </div>

                <div class="col-md-6">
                    <a href="<%= request.getContextPath() %>/admin/showtime/list" class="admin-card">
                        <div class="text-center">
                            <div class="admin-card-icon" style="color: #17a2b8;">
                                <i class="bi bi-calendar-event"></i>
                            </div>
                            <div class="admin-card-title">Quản lý Suất chiếu</div>
                            <div class="admin-card-desc">Thêm, sửa, xóa suất chiếu</div>
                        </div>
                    </a>
                </div>
            </div>

            <div class="text-center mt-4">
                <a href="<%= request.getContextPath() %>/home" class="btn btn-outline-secondary">
                    <i class="bi bi-house-door"></i> Về Trang chủ
                </a>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
