<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Booking" %>
<%@ page import="model.User" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
    User admin = (User) session.getAttribute("user");

    if (admin == null || !admin.isAdmin()) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    if (bookings == null) {
        bookings = new java.util.ArrayList<>();
    }
    
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Đơn hàng - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .admin-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
            margin: 30px auto;
            max-width: 1600px;
        }
        .admin-header {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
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
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
        }
        .badge-status {
            padding: 5px 10px;
            border-radius: 5px;
            font-size: 0.85rem;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark" style="background: rgba(26, 26, 26, 0.95);">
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
                <h2><i class="bi bi-receipt-cutoff"></i> Quản lý Đơn hàng</h2>
            </div>

            <div class="table-responsive">
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Người dùng</th>
                            <th>Phim</th>
                            <th>Rạp</th>
                            <th>Phòng</th>
                            <th>Số lượng</th>
                            <th>Ghế</th>
                            <th>Tổng tiền</th>
                            <th>Phương thức</th>
                            <th>Trạng thái</th>
                            <th>Ngày đặt</th>
                            <th>Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (bookings != null && !bookings.isEmpty()) {
                            for (Booking booking : bookings) { %>
                            <tr>
                                <td><%= booking.getId() %></td>
                                <td><strong><%= booking.getUsername() != null ? booking.getUsername() : "N/A" %></strong></td>
                                <td><%= booking.getMovieTitle() != null ? booking.getMovieTitle() : "N/A" %></td>
                                <td><%= booking.getCinemaName() != null ? booking.getCinemaName() : "N/A" %></td>
                                <td><%= booking.getRoomName() != null ? booking.getRoomName() : "N/A" %></td>
                                <td><%= booking.getQuantity() %></td>
                                <td><span class="badge bg-primary"><%= booking.getSeats() != null ? booking.getSeats() : "N/A" %></span></td>
                                <td><strong><%= String.format("%,.0f đ", booking.getTotalPrice()) %></strong></td>
                                <td><%= booking.getPaymentMethod() != null ? booking.getPaymentMethod() : "N/A" %></td>
                                <td>
                                    <% 
                                        String status = booking.getStatus() != null ? booking.getStatus() : "Chưa thanh toán";
                                        String badgeClass = "bg-secondary";
                                        if ("Đã thanh toán".equals(status)) badgeClass = "bg-success";
                                        else if ("Đang xử lý".equals(status)) badgeClass = "bg-warning";
                                        else if ("Đã hủy".equals(status)) badgeClass = "bg-danger";
                                    %>
                                    <span class="badge <%= badgeClass %> badge-status"><%= status %></span>
                                </td>
                                <td><%= booking.getBookingDate() != null ? sdf.format(booking.getBookingDate()) : "N/A" %></td>
                                <td>
                                    <div class="btn-group" role="group">
                                        <form method="post" action="<%= request.getContextPath() %>/manage-orders" style="display: inline;">
                                            <input type="hidden" name="action" value="update-status">
                                            <input type="hidden" name="id" value="<%= booking.getId() %>">
                                            <select name="status" class="form-select form-select-sm" onchange="this.form.submit()">
                                                <option value="Chưa thanh toán" <%= "Chưa thanh toán".equals(status) ? "selected" : "" %>>Chưa thanh toán</option>
                                                <option value="Đang xử lý" <%= "Đang xử lý".equals(status) ? "selected" : "" %>>Đang xử lý</option>
                                                <option value="Đã thanh toán" <%= "Đã thanh toán".equals(status) ? "selected" : "" %>>Đã thanh toán</option>
                                                <option value="Đã hủy" <%= "Đã hủy".equals(status) ? "selected" : "" %>>Đã hủy</option>
                                            </select>
                                        </form>
                                        <a href="<%= request.getContextPath() %>/manage-orders?action=delete&id=<%= booking.getId() %>" 
                                           class="btn btn-sm btn-danger"
                                           onclick="return confirm('Bạn có chắc muốn xóa đơn hàng này không?')">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        <% }
                        } else { %>
                            <tr>
                                <td colspan="12" class="text-center text-muted py-5">
                                    <i class="bi bi-inbox" style="font-size: 3rem;"></i>
                                    <p class="mt-3">Không có đơn hàng nào.</p>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
