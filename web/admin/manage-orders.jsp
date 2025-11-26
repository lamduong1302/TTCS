<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    // Nếu truy cập trực tiếp JSP mà không qua servlet, redirect đến servlet
    if (request.getAttribute("orderList") == null) {
        response.sendRedirect(request.getContextPath() + "/manage-orders");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>🧾 Quản lý Đơn hàng - Admin</title>
    <link rel="stylesheet" href="<c:url value='/css/admin.css'/>">
    <style>
        .container {
            width: 90%;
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
            font-weight: bold;
        }
        .action-btn {
            padding: 5px 10px;
            margin-right: 5px;
            cursor: pointer;
            text-decoration: none;
            border-radius: 4px;
            display: inline-block;
            font-size: 12px;
        }
        .btn-success {
            background-color: #28a745;
            color: white;
        }
        .btn-danger {
            background-color: #dc3545;
            color: white;
        }
        .btn-warning {
            background-color: #ffc107;
            color: black;
        }
        .status-badge {
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: bold;
        }
        .status-pending {
            background-color: #ffc107;
            color: #000;
        }
        .status-paid {
            background-color: #28a745;
            color: white;
        }
        .status-cancelled {
            background-color: #dc3545;
            color: white;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🧾 Quản lý Đơn hàng</h1>
        <p>Đây là khu vực quản lý tất cả đơn hàng/đặt vé của hệ thống.</p>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Người dùng</th>
                    <th>Phim</th>
                    <th>Số lượng vé</th>
                    <th>Ghế ngồi</th>
                    <th>Tổng tiền</th>
                    <th>Trạng thái</th>
                    <th>Ngày đặt</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="order" items="${orderList}">
                    <tr>
                        <td><c:out value="${order.id}" /></td>
                        <td><c:out value="${order.username}" /></td>
                        <td><c:out value="${order.movieTitle}" /></td>
                        <td><c:out value="${order.quantity}" /></td>
                        <td>
                            <c:choose>
                                <c:when test="${not empty order.seats}">
                                    <c:out value="${order.seats}" />
                                </c:when>
                                <c:otherwise>
                                    <span style="color: #999;">Chưa chọn</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${order.totalPrice != null}">
                                    <c:out value="${order.totalPrice}" /> đ
                                </c:when>
                                <c:otherwise>
                                    N/A
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${order.status == 'Đã thanh toán'}">
                                    <span class="status-badge status-paid">${order.status}</span>
                                </c:when>
                                <c:when test="${order.status == 'Đã hủy'}">
                                    <span class="status-badge status-cancelled">${order.status}</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="status-badge status-pending">${order.status}</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${order.orderDate != null}">
                                    <%
                                        model.Order order = (model.Order) pageContext.getAttribute("order");
                                        if (order != null && order.getOrderDate() != null) {
                                            SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
                                            out.print(sdf.format(order.getOrderDate()));
                                        }
                                    %>
                                </c:when>
                                <c:otherwise>
                                    N/A
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <c:if test="${order.status != 'Đã thanh toán'}">
                                <a href="<%= request.getContextPath() %>/admin/order/update-status?id=<c:out value='${order.id}' />&status=Đã thanh toán" 
                                   class="action-btn btn-success"
                                   onclick="return confirm('Xác nhận đơn hàng đã thanh toán?');">
                                    ✓ Xác nhận
                                </a>
                            </c:if>
                            <c:if test="${order.status != 'Đã hủy'}">
                                <a href="<%= request.getContextPath() %>/admin/order/update-status?id=<c:out value='${order.id}' />&status=Đã hủy" 
                                   class="action-btn btn-danger"
                                   onclick="return confirm('Bạn có chắc chắn muốn hủy đơn hàng này?');">
                                    ✗ Hủy
                                </a>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty orderList}">
                    <tr>
                        <td colspan="9" style="text-align: center;">
                            Không có đơn hàng nào.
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

