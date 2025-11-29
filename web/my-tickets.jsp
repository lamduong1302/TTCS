<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Booking" %>
<%@ page import="model.User" %>
<%@ page import="dao.ShowtimeDAO" %>
<%@ page import="dao.CinemaDAO" %>
<%@ page import="dao.RoomDAO" %>
<%@ page import="model.Showtime" %>
<%@ page import="model.Cinema" %>
<%@ page import="model.Room" %>

<%
    request.setAttribute("headerCurrentPage", "my-tickets");
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
    ShowtimeDAO showtimeDAO = new ShowtimeDAO();
    CinemaDAO cinemaDAO = new CinemaDAO();
    RoomDAO roomDAO = new RoomDAO();
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Vé của tôi - CGG Cinema</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        :root {
            --gradient-1: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --gradient-2: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        
        body {
            background: #c2185b;
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            flex-direction: column;
        }
        
        .main-content {
            flex: 1;
        }
        
        .navbar {
            background: rgba(26, 26, 26, 0.95) !important;
            backdrop-filter: blur(10px);
        }
        
        .navbar-brand {
            font-size: 1.8rem;
            font-weight: bold;
            background: var(--gradient-2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .tickets-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
            margin: 30px auto;
            max-width: 1200px;
        }
        
        .tickets-header {
            background: var(--gradient-2);
            color: white;
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
            text-align: center;
        }
        
        .ticket-card {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: all 0.3s;
        }
        
        .ticket-card:hover {
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }
        
        .status-badge {
            padding: 5px 12px;
            border-radius: 8px;
            font-size: 0.85rem;
            font-weight: 600;
        }
        
        .status-paid {
            background: #28a745;
            color: white;
        }
        
        .status-pending {
            background: #ffc107;
            color: #000;
        }
        
        .status-cancelled {
            background: #dc3545;
            color: white;
        }
        
        .status-processing {
            background: #17a2b8;
            color: white;
        }
        
        .empty-tickets {
            text-align: center;
            padding: 60px 20px;
        }
        
        .empty-tickets i {
            font-size: 5rem;
            color: #ccc;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <%@ include file="includes/header.jsp" %>

    <div class="container py-4 main-content">
        <div class="tickets-container">
            <div class="tickets-header">
                <h2><i class="bi bi-ticket-perforated"></i> Vé của tôi</h2>
            </div>

            <%
                String successMessage = (String) session.getAttribute("successMessage");
                if (successMessage != null) {
            %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="bi bi-check-circle"></i> <%= successMessage %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <%
                    session.removeAttribute("successMessage");
                }
                
                String errorMessage = (String) session.getAttribute("errorMessage");
                if (errorMessage != null) {
            %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-triangle"></i> <%= errorMessage %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <%
                    session.removeAttribute("errorMessage");
                }
            %>

            <% if (bookings == null || bookings.isEmpty()) { %>
            <div class="empty-tickets">
                <i class="bi bi-ticket-x"></i>
                <h3>Bạn chưa có vé nào</h3>
                <p class="text-muted">Hãy đặt vé ngay để xem phim!</p>
                <a href="home" class="btn btn-primary mt-3">
                    <i class="bi bi-house-door"></i> Về trang chủ
                </a>
            </div>
            <% } else { %>
            
            <div class="row">
                <% for (Booking booking : bookings) { 
                    Showtime showtime = booking.getShowtimeId() > 0 ? showtimeDAO.getShowtimeById(booking.getShowtimeId()) : null;
                    Cinema cinema = booking.getCinemaId() > 0 ? cinemaDAO.getCinemaById(booking.getCinemaId()) : null;
                    Room room = booking.getRoomId() > 0 ? roomDAO.getRoomById(booking.getRoomId()) : null;
                %>
                <div class="col-12 mb-3">
                    <div class="ticket-card">
                        <div class="row align-items-center">
                            <div class="col-md-8">
                                <h5><%= booking.getMovieTitle() %></h5>
                                <p class="mb-1"><strong><i class="bi bi-geo-alt"></i> Rạp:</strong> <%= cinema != null ? cinema.getName() : "N/A" %></p>
                                <p class="mb-1"><strong><i class="bi bi-door-open"></i> Phòng:</strong> <%= room != null ? room.getRoomName() : "N/A" %></p>
                                <p class="mb-1"><strong><i class="bi bi-calendar"></i> Suất chiếu:</strong>
                                    <% if (showtime != null) { %>
                                        <%= showtime.getShowDate() != null ? new java.text.SimpleDateFormat("dd/MM/yyyy").format(showtime.getShowDate()) : "" %> 
                                        <%= showtime.getShowTime() != null ? showtime.getShowTime().toString() : "" %>
                                    <% } else { %>
                                        N/A
                                    <% } %>
                                </p>
                                <p class="mb-1"><strong><i class="bi bi-ticket"></i> Ghế:</strong> <%= booking.getSeats() != null ? booking.getSeats() : "N/A" %></p>
                                <p class="mb-1"><strong><i class="bi bi-123"></i> Số lượng:</strong> <%= booking.getQuantity() %> vé</p>
                                <p class="mb-1"><strong><i class="bi bi-currency-dollar"></i> Tổng tiền:</strong> <%= String.format("%,.0f đ", booking.getTotalPrice()) %></p>
                                <p class="mb-1"><strong><i class="bi bi-credit-card"></i> Phương thức:</strong> <%= booking.getPaymentMethod() != null ? booking.getPaymentMethod() : "N/A" %></p>
                                <p class="mb-0"><strong><i class="bi bi-clock"></i> Ngày đặt:</strong> 
                                    <%= booking.getBookingDate() != null ? new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(booking.getBookingDate()) : "N/A" %>
                                </p>
                            </div>
                            <div class="col-md-4 text-end">
                                <p class="mb-3">
                                    <%
                                        String statusClass = "pending";
                                        if (booking.getStatus().equals("Đã thanh toán")) {
                                            statusClass = "paid";
                                        } else if (booking.getStatus().equals("Đã hủy")) {
                                            statusClass = "cancelled";
                                        } else if (booking.getStatus().equals("Đang xử lý")) {
                                            statusClass = "processing";
                                        }
                                    %>
                                    <span class="status-badge status-<%= statusClass %>">
                                        <%= booking.getStatus() %>
                                    </span>
                                </p>
                                <p class="text-muted small">Mã đơn: #<%= booking.getId() %></p>
                            </div>
                        </div>
                    </div>
                </div>
                <% } %>
            </div>
            
            <div class="mt-4">
                <a href="home" class="btn btn-outline-primary">
                    <i class="bi bi-arrow-left"></i> Về trang chủ
                </a>
            </div>
            <% } %>
        </div>
    </div>

    <%@ include file="includes/footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

