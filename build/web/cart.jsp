<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.CartItem" %>
<%@ page import="model.User" %>
<%@ page import="dao.ShowtimeDAO" %>
<%@ page import="dao.CinemaDAO" %>
<%@ page import="dao.RoomDAO" %>
<%@ page import="model.Showtime" %>
<%@ page import="model.Cinema" %>
<%@ page import="model.Room" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Load cart từ database (đảm bảo dữ liệu luôn được đồng bộ)
    dao.CartDAO cartDAO = new dao.CartDAO();
    Map<Integer, CartItem> cart = cartDAO.getCartByUserId(user.getId());
    if (cart == null) {
        cart = new java.util.HashMap<>();
    }
    
    // Cập nhật session
    session.setAttribute("cart", cart);
    int totalQuantity = cart.values().stream().mapToInt(CartItem::getQuantity).sum();
    session.setAttribute("cartCount", totalQuantity);

    ShowtimeDAO showtimeDAO = new ShowtimeDAO();
    CinemaDAO cinemaDAO = new CinemaDAO();
    RoomDAO roomDAO = new RoomDAO();

    double total = 0;
    for (CartItem item : cart.values()) {
        total += item.getTotalPrice();
    }
%>

<!DOCTYPE html>
<html lang="vi">
    <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giỏ hàng - CGG Cinema</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        :root {
            --gradient-1: #c2185b;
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
        
        .cart-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
            margin: 30px auto;
            max-width: 1200px;
        }
        
        .cart-header {
            background: var(--gradient-2);
            color: white;
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
            text-align: center;
        }
        
        .cart-item {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
            transition: all 0.3s;
        }
        
        .cart-item:hover {
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .cart-item img {
            border-radius: 10px;
            width: 100%;
            max-width: 150px;
        }
        
        .total-section {
            background: var(--gradient-2);
            color: white;
            padding: 30px;
            border-radius: 15px;
            margin-top: 30px;
        }
        
        .btn-payment {
            background: white;
            color: #f5576c;
            border: none;
            border-radius: 10px;
            padding: 12px 30px;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .btn-payment:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        
        .empty-cart {
            text-align: center;
            padding: 60px 20px;
        }
        
        .empty-cart i {
            font-size: 5rem;
            color: #ccc;
            margin-bottom: 20px;
        }
    </style>
    </head>
    <body>
    <div class="container py-4 main-content">
        <div class="cart-container">
            <div class="cart-header">
                <h2><i class="bi bi-cart3"></i> Giỏ hàng của bạn</h2>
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
            %>

            <% if (cart.isEmpty()) { %>
            <div class="empty-cart">
                <i class="bi bi-cart-x"></i>
                <h3>Giỏ hàng của bạn đang trống</h3>
                <p class="text-muted">Hãy chọn phim và đặt vé ngay!</p>
                <a href="home" class="btn btn-primary mt-3">
                    <i class="bi bi-house-door"></i> Về trang chủ
                </a>
            </div>
            <% } else { %>
            
            <div class="row">
                <div class="col-md-8">
                    <% for (CartItem item : cart.values()) { 
                        model.Movie movie = item.getMovie();
                        Showtime showtime = item.getShowtimeId() > 0 ? showtimeDAO.getShowtimeById(item.getShowtimeId()) : null;
                        Cinema cinema = item.getCinemaId() > 0 ? cinemaDAO.getCinemaById(item.getCinemaId()) : null;
                        Room room = item.getRoomId() > 0 ? roomDAO.getRoomById(item.getRoomId()) : null;
                    %>
                    <div class="cart-item">
                        <div class="row align-items-center">
                            <div class="col-md-3">
                                <img src="<%= movie.getPosterUrl() %>" alt="<%= movie.getTitle() %>" class="img-fluid">
                            </div>
                            <div class="col-md-6">
                                <h5><%= movie.getTitle() %></h5>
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
                                <p class="mb-1"><strong><i class="bi bi-ticket"></i> Ghế:</strong> <%= item.getSeatsAsString() %></p>
                                <p class="mb-0"><strong><i class="bi bi-123"></i> Số lượng:</strong> <%= item.getQuantity() %> vé</p>
                            </div>
                            <div class="col-md-3 text-end">
                                <p class="h5 text-primary"><%= String.format("%,.0f đ", item.getTotalPrice()) %></p>
                                <form action="cart-action" method="post" class="mt-2">
                            <input type="hidden" name="action" value="remove" />
                            <input type="hidden" name="movieId" value="<%= movie.getId() %>" />
                                    <button type="submit" class="btn btn-danger btn-sm">
                                        <i class="bi bi-trash"></i> Xóa
                                    </button>
                        </form>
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
                            <strong><%= cart.size() %></strong>
                        </div>
                        <hr style="border-color: rgba(255,255,255,0.3);">
                        <div class="d-flex justify-content-between mb-4">
                            <span class="h5">Tổng tiền:</span>
                            <span class="h4"><%= String.format("%,.0f đ", total) %></span>
                        </div>

                        <form action="paypal-payment" method="post" class="mb-2">
                            <input type="hidden" name="paymentMethod" value="PayPal" />
                            <button type="submit" class="btn btn-payment w-100 mb-2" style="background: #0070ba; color: white;">
                                <i class="bi bi-paypal"></i> Thanh toán PayPal
                            </button>
                        </form>

                        <form action="checkout" method="post">
                            <input type="hidden" name="paymentMethod" value="VNPAY" />
                            <button type="submit" class="btn btn-payment w-100 mb-2">
                                <i class="bi bi-credit-card"></i> Thanh toán VNPAY
                            </button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="mt-4">
                <a href="home" class="btn btn-outline-primary">
                    <i class="bi bi-arrow-left"></i> Tiếp tục mua vé
                </a>
            </div>
            <% } %>
            </div>
    </div>

    <footer class="footer" style="background: rgba(26, 26, 26, 0.95); color: white; padding: 40px 0; margin-top: auto; text-align: center; width: 100%;">
        <div class="container">
            <p class="mb-2"><strong>© 2025 CGG Cinema. All rights reserved.</strong></p>
            <p class="mb-0">
                <i class="bi bi-envelope"></i> cgg@support.vn | 
                <i class="bi bi-telephone"></i> 0123 456 789
            </p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
