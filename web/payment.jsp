<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.CartItem" %>
<%@ page import="model.User" %>
<%@ page import="model.Showtime" %>
<%@ page import="model.Cinema" %>
<%@ page import="model.Room" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%@ page import="java.util.Map" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // If accessed directly (not through servlet), redirect to servlet
    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) request.getAttribute("cart");
    if (cart == null) {
        // Not loaded by servlet, redirect to servlet
        response.sendRedirect(request.getContextPath() + "/payment");
        return;
    }

    // Data loaded in servlet, not in JSP
    Double total = (Double) request.getAttribute("total");
    Map<Integer, Showtime> showtimeMap = (Map<Integer, Showtime>) request.getAttribute("showtimeMap");
    Map<Integer, Cinema> cinemaMap = (Map<Integer, Cinema>) request.getAttribute("cinemaMap");
    Map<Integer, Room> roomMap = (Map<Integer, Room>) request.getAttribute("roomMap");
    
    if (total == null) {
        total = 0.0;
    }
    if (showtimeMap == null) {
        showtimeMap = new java.util.HashMap<>();
    }
    if (cinemaMap == null) {
        cinemaMap = new java.util.HashMap<>();
    }
    if (roomMap == null) {
        roomMap = new java.util.HashMap<>();
    }
    
    // Calculate totalQuantity from cart
    int totalQuantity = 0;
    if (cart != null) {
        for (CartItem item : cart.values()) {
            totalQuantity += item.getQuantity();
        }
    }
    
    // Override with servlet value if available
    Integer servletTotalQuantity = (Integer) request.getAttribute("totalQuantity");
    if (servletTotalQuantity != null) {
        totalQuantity = servletTotalQuantity;
    }
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh toán - CGG Cinema</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .payment-container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
        }
        .payment-header {
            background: linear-gradient(135deg, #2c3e50 0%, #3498db 100%);
            color: white;
            padding: 25px;
            border-radius: 15px;
            margin-bottom: 30px;
            text-align: center;
        }
        .payment-method-card {
            border: 2px solid #e9ecef;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 20px;
            transition: all 0.3s;
            cursor: pointer;
            background: white;
        }
        .payment-method-card:hover {
            border-color: #007bff;
            box-shadow: 0 5px 15px rgba(0,123,255,0.2);
            transform: translateY(-2px);
        }
        .payment-method-card.selected {
            border-color: #007bff;
            background: #f0f8ff;
        }
        .total-section {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 25px;
            border-radius: 15px;
            margin-top: 30px;
        }
        .btn-pay {
            background: white;
            color: #f5576c;
            border: none;
            border-radius: 10px;
            padding: 15px 30px;
            font-weight: 600;
            font-size: 1.1rem;
            transition: all 0.3s;
        }
        .btn-pay:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="payment-container">
            <div class="payment-header">
                <h2><i class="bi bi-credit-card-2-front"></i> Thanh toán</h2>
                <p class="mb-0 mt-2">Chọn phương thức thanh toán của bạn</p>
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

            <div class="row">
                <div class="col-md-8">
                    <h4 class="mb-4"><i class="bi bi-cart-check"></i> Đơn hàng của bạn</h4>
                    
                    <% for (CartItem item : cart.values()) { 
                        model.Movie movie = item.getMovie();
                        Showtime showtime = item.getShowtimeId() > 0 ? showtimeMap.get(item.getShowtimeId()) : null;
                        Cinema cinema = showtime != null ? cinemaMap.get(showtime.getCinemaId()) : null;
                        Room room = showtime != null ? roomMap.get(showtime.getRoomId()) : null;
                    %>
                    <div class="card mb-3 shadow-sm">
                        <div class="card-body">
                            <div class="row align-items-center">
                                <div class="col-md-3">
                                    <img src="<%= movie.getPosterUrl() %>" alt="<%= movie.getTitle() %>" class="img-fluid rounded">
                                </div>
                                <div class="col-md-6">
                                    <h5 class="fw-bold"><%= movie.getTitle() %></h5>
                                    <% if (showtime != null) { %>
                                    <p class="mb-1 text-muted">
                                        <i class="bi bi-building"></i> <strong>Rạp:</strong> <%= cinema != null ? cinema.getName() : "N/A" %>
                                        <span class="ms-2"><i class="bi bi-door-open"></i> <strong>Phòng:</strong> <%= room != null ? room.getRoomName() : "N/A" %></span>
                                    </p>
                                    <p class="mb-1 text-muted">
                                        <i class="bi bi-calendar"></i> 
                                        <% if (showtime.getShowDate() != null) {
                                            SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
                                            out.print(sdf.format(showtime.getShowDate()));
                                        } %>
                                        <span class="ms-2"><i class="bi bi-clock"></i> <%= showtime.getShowTime() != null ? showtime.getShowTime().toString().substring(0, 5) : "" %></span>
                                    </p>
                                    <% } %>
                                    <p class="mb-1"><strong><i class="bi bi-ticket"></i> Số lượng:</strong> <%= item.getQuantity() %> vé</p>
                                    <p class="mb-0"><strong><i class="bi bi-grid-3x3-gap"></i> Ghế:</strong> <span class="badge bg-primary"><%= item.getSeatsAsString() %></span></p>
                                </div>
                                <div class="col-md-3 text-end">
                                    <h5 class="text-primary fw-bold"><%= String.format("%,.0f đ", item.getTotalPrice()) %></h5>
                                    <% 
                                        java.math.BigDecimal ticketPrice = null;
                                        if (item.getShowtimePrice() != null) {
                                            ticketPrice = item.getShowtimePrice();
                                        } else if (showtime != null && showtime.getPrice() != null) {
                                            ticketPrice = showtime.getPrice();
                                        }
                                    %>
                                    <% if (ticketPrice != null) { %>
                                    <small class="text-muted">Giá vé: <%= String.format("%,.0f đ", ticketPrice) %></small>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                    </div>
                    <% } %>
                </div>
                
                <div class="col-md-4">
                    <div class="total-section">
                        <h4 class="mb-4"><i class="bi bi-calculator"></i> Tổng thanh toán</h4>
                        <div class="d-flex justify-content-between mb-3">
                            <span>Số vé:</span>
                            <strong><%= totalQuantity %></strong>
                        </div>
                        <hr style="border-color: rgba(255,255,255,0.3);">
                        <div class="d-flex justify-content-between mb-4">
                            <span class="h5">Tổng tiền:</span>
                            <span class="h4"><%= String.format("%,.0f đ", total) %></span>
                        </div>

                        <button type="button" class="btn btn-pay w-100 mb-3" style="background: #0070ba; color: white;" id="paypalBtn" onclick="openPaymentWindow('PayPal')">
                            <i class="bi bi-paypal"></i> Thanh toán PayPal
                        </button>

                        <button type="button" class="btn btn-pay w-100" id="vnpayBtn" onclick="openPaymentWindow('VNPAY')">
                            <i class="bi bi-credit-card"></i> Thanh toán VNPAY
                        </button>
                    </div>
                </div>
            </div>

            <div class="mt-4 text-center">
                <a href="cart.jsp" class="btn btn-outline-secondary me-2">
                    <i class="bi bi-cart"></i> Xem giỏ hàng
                </a>
                <a href="home" class="btn btn-outline-primary">
                    <i class="bi bi-house-door"></i> Về trang chủ
                </a>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const totalAmount = <%= total %>;
        let paymentWindow = null;
        
        function openPaymentWindow(paymentMethod) {
            // Disable buttons
            document.getElementById('paypalBtn').disabled = true;
            document.getElementById('vnpayBtn').disabled = true;
            document.getElementById('paypalBtn').innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Đang xử lý...';
            document.getElementById('vnpayBtn').innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Đang xử lý...';
            
            // Create bookings first via AJAX
            fetch('process-payment', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: 'paymentMethod=' + encodeURIComponent(paymentMethod)
            })
            .then(response => {
                // Check if response is OK
                if (!response.ok) {
                    return response.text().then(text => {
                        try {
                            return JSON.parse(text);
                        } catch (e) {
                            return {success: false, error: 'Server error: ' + response.status};
                        }
                    });
                }
                return response.json();
            })
            .then(data => {
                if (data && data.success) {
                    // Open mock payment window
                    const mockUrl = 'mock-payment.jsp?paymentMethod=' + encodeURIComponent(paymentMethod) +
                                   '&bookingIds=' + encodeURIComponent(data.bookingIds) +
                                   '&totalAmount=' + encodeURIComponent(data.totalAmount);
                    
                    paymentWindow = window.open(mockUrl, 'paymentWindow', 
                        'width=600,height=700,scrollbars=yes,resizable=yes,centerscreen=yes');
                    
                    if (paymentWindow) {
                        // Monitor payment window for completion
                        const checkInterval = setInterval(() => {
                            if (paymentWindow.closed) {
                                clearInterval(checkInterval);
                                // Payment completed, redirect to My Tickets
                                setTimeout(() => {
                                    window.location.href = 'my-tickets';
                                }, 500);
                            }
                        }, 500);
                    } else {
                        alert('Không thể mở cửa sổ thanh toán. Vui lòng cho phép popup.');
                        document.getElementById('paypalBtn').disabled = false;
                        document.getElementById('vnpayBtn').disabled = false;
                        document.getElementById('paypalBtn').innerHTML = '<i class="bi bi-paypal"></i> Thanh toán PayPal';
                        document.getElementById('vnpayBtn').innerHTML = '<i class="bi bi-credit-card"></i> Thanh toán VNPAY';
                    }
                } else {
                    const errorMsg = data && data.error ? data.error : 'Không thể tạo đơn đặt vé. Vui lòng thử lại.';
                    alert('Lỗi: ' + errorMsg);
                    document.getElementById('paypalBtn').disabled = false;
                    document.getElementById('vnpayBtn').disabled = false;
                    document.getElementById('paypalBtn').innerHTML = '<i class="bi bi-paypal"></i> Thanh toán PayPal';
                    document.getElementById('vnpayBtn').innerHTML = '<i class="bi bi-credit-card"></i> Thanh toán VNPAY';
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('Có lỗi xảy ra khi xử lý thanh toán: ' + (error.message || 'Vui lòng thử lại.'));
                document.getElementById('paypalBtn').disabled = false;
                document.getElementById('vnpayBtn').disabled = false;
                document.getElementById('paypalBtn').innerHTML = '<i class="bi bi-paypal"></i> Thanh toán PayPal';
                document.getElementById('vnpayBtn').innerHTML = '<i class="bi bi-credit-card"></i> Thanh toán VNPAY';
            });
        }
    </script>
</body>
</html>

