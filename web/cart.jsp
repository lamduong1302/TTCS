<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.CartItem" %>
<%@ page import="model.User" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
    if (cart == null) {
        cart = new java.util.HashMap<>();
    }

    double total = 0;
    for (CartItem item : cart.values()) {
        total += item.getTotalPrice();
    }
%>

<html>
    <head>
        <title>Giỏ hàng của bạn - CGG Cinema</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    </head>
    <body>

        <div class="container mt-5">
            <%
                String successMessage = (String) session.getAttribute("successMessage");
                if (successMessage != null) {
            %>
            <div class="alert alert-success alert-dismissible fade show mt-3" role="alert">
                <%= successMessage %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <%
                    session.removeAttribute("successMessage");
                }
            %>

            <h2>Giỏ hàng của bạn</h2>

            <% if (cart.isEmpty()) { %>
            <p class="text-muted">Giỏ hàng của bạn đang trống.</p>
            <% } else { %>
            <table class="table table-bordered align-middle">
                <thead class="table-light">
                    <tr>
                    <th>Poster</th>
                    <th>Tiêu đề</th>
                    <th>Số lượng</th>
                    <th>Giá</th>
                    <th>Tổng</th>
                    <th>Trạng thái</th>
                    <th>Ghế đã đặt</th>
                    <th>Mã vé</th>
                    <th>Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (CartItem item : cart.values()) { 
                        model.Movie movie = item.getMovie();
                    %>
                    <tr>
                    <td><img src="<%= movie.getPosterUrl() %>" alt="Poster" style="width: 80px; height: auto;"></td>
                    <td><%= movie.getTitle() %></td>
                    <td><%= item.getQuantity() %></td>
                    <td><%= String.format("%.0f VND", movie.getPriceStandard()) %></td>
                    <td><%= String.format("%.0f VND", item.getTotalPrice()) %></td>
                    <td><%= item.getPaymentStatus() %></td>
                    <td><%= item.getSeatsAsString() %></td>
                    <td><%= item.getTicketCode() != null ? item.getTicketCode() : "-" %></td> 

                    <td>
                        <form action="cart-action" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="remove" />
                            <input type="hidden" name="movieId" value="<%= movie.getId() %>" />
                            <button type="submit" class="btn btn-danger btn-sm">Xóa</button>
                        </form>
                    </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>

            <div class="d-flex justify-content-between align-items-center">
                <h4>Tổng tiền: <span class="text-success"><%= String.format("%.0f VND", total) %></span></h4>

                <form action="http://sandbox.vnpayment.vn/tryitnow/Home/CreateOrder" method="post" target="_blank" style="display:inline;">
                    <input type="hidden" name="Amount" value="<%= (int) total %>" />
                    <input type="hidden" name="OrderDescription" value="Thanh toán vé CGG Cinema" />
                    <input type="hidden" name="OrderType" value="billpayment" />
                    <input type="hidden" name="Locale" value="vn" />
                    <input type="hidden" name="BankCode" value="VNPAYQR" />
                    <button type="submit" class="btn btn-outline-primary">Thanh toán bằng VNPAY (Demo)</button>
                </form>

                    <form action="PaymentSuccessServlet" method="post" style="display:inline;">
                        <button type="submit" class="btn btn-success ms-2">Hoàn tất thanh toán (Demo)</button>
                    </form>


            </div>
            <% } %>
            <div class="mt-3">
                <a href="home" class="btn btn-primary">Quay lại trang chủ</a>
            </div>

        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
