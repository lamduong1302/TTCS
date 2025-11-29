package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

import model.User;
import dao.BookingDAO;
import dao.CartDAO;
import dao.ShowtimeSeatDAO;
import java.util.Map;
import model.CartItem;

@WebServlet("/paypal-callback")
public class PayPalCallbackServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Lấy thông tin từ PayPal callback
        String paymentId = request.getParameter("paymentId");
        String payerId = request.getParameter("PayerID");
        String token = request.getParameter("token");
        
        // Kiểm tra token (optional for demo, but should verify in production)
        String sessionToken = (String) session.getAttribute("paypalPaymentToken");
        if (token != null && sessionToken != null && !sessionToken.equals(token)) {
            session.setAttribute("errorMessage", "Token không hợp lệ!");
            response.sendRedirect("payment.jsp");
            return;
        }

        // Trong thực tế, bạn cần verify payment với PayPal API
        // Ở đây tôi giả sử payment thành công nếu có paymentId và payerId
        // Also accept mock payments (paymentId starting with PAYID-MOCK)
        boolean paymentSuccess = (paymentId != null && !paymentId.isEmpty() && 
                                  (payerId != null && !payerId.isEmpty())) ||
                                 (paymentId != null && paymentId.startsWith("PAYID-MOCK"));

        BookingDAO bookingDAO = new BookingDAO();
        CartDAO cartDAO = new CartDAO();
        ShowtimeSeatDAO showtimeSeatDAO = new ShowtimeSeatDAO();

        try {
            if (paymentSuccess) {
                // Lấy danh sách booking IDs từ session
                @SuppressWarnings("unchecked")
                java.util.List<Integer> bookingIds = (java.util.List<Integer>) session.getAttribute("pendingBookingIds");
                
                if (bookingIds != null && !bookingIds.isEmpty()) {
                    // Cập nhật status thành "Đã thanh toán" cho tất cả bookings và book seats
                    for (Integer bookingId : bookingIds) {
                        bookingDAO.updateBookingStatus(bookingId, "Đã thanh toán");
                        
                        // Book seats (chuyển từ reserved sang booked)
                        // Lấy booking để có thông tin showtime và seats
                        model.Booking booking = bookingDAO.getBookingById(bookingId);
                        if (booking != null && booking.getSeats() != null) {
                            // Parse seats và book từng ghế
                            String[] seats = booking.getSeats().split(",");
                            for (String seatCode : seats) {
                                if (seatCode != null && seatCode.trim().length() >= 2) {
                                    String seatRow = seatCode.trim().substring(0, 1);
                                    int seatNumber = Integer.parseInt(seatCode.trim().substring(1));
                                    
                                    dao.SeatDAO seatDAO = new dao.SeatDAO();
                                    model.Seat seat = seatDAO.getSeatByCode(booking.getRoomId(), seatRow, seatNumber);
                                    
                                    if (seat != null) {
                                        showtimeSeatDAO.bookSeat(booking.getShowtimeId(), seat.getId(), bookingId);
                                    }
                                }
                            }
                        }
                    }
                    
                    // Thông báo thành công với danh sách mã đơn
                    String bookingIdsStr = bookingIds.stream()
                        .map(String::valueOf)
                        .collect(java.util.stream.Collectors.joining(", #"));
                    session.setAttribute("successMessage", 
                        "✅ Thanh toán PayPal thành công! Mã đơn hàng: #" + bookingIdsStr);
                }
                
                // Chỉ xóa các item trong giỏ thuộc các booking đã thanh toán
                if (bookingIds != null) {
                    for (Integer bookingId : bookingIds) {
                        model.Booking booking = bookingDAO.getBookingById(bookingId);
                        if (booking != null) {
                            cartDAO.removeCartItem(user.getId(), booking.getMovieId());
                        }
                    }
                }
                // Load lại giỏ hàng sau khi xoá từng item
                Map<Integer, CartItem> updatedCart = cartDAO.getCartByUserId(user.getId());
                session.setAttribute("cart", updatedCart);

                // Cập nhật số lượng vé
                int newCartCount = updatedCart.values()
                        .stream()
                        .mapToInt(CartItem::getQuantity)
                        .sum();

                session.setAttribute("cartCount", newCartCount);
                
                // Xóa các thông tin PayPal
                session.removeAttribute("paypalPaymentToken");
                session.removeAttribute("paypalTotalAmount");
                session.removeAttribute("pendingBookingIds");
                
                // Redirect đến trang vé đã mua
                response.sendRedirect("my-tickets");
                
            } else {
                // Payment failed hoặc cancelled
                session.setAttribute("errorMessage", 
                    "Thanh toán PayPal không thành công hoặc đã bị hủy.");
                
                // Xóa booking tạm thời nếu có
                @SuppressWarnings("unchecked")
                java.util.List<Integer> bookingIds = (java.util.List<Integer>) session.getAttribute("pendingBookingIds");
                if (bookingIds != null && !bookingIds.isEmpty()) {
                    for (Integer bookingId : bookingIds) {
                        bookingDAO.deleteBooking(bookingId);
                    }
                }
                
                session.removeAttribute("paypalPaymentToken");
                session.removeAttribute("paypalTotalAmount");
                session.removeAttribute("pendingBookingIds");
                
                response.sendRedirect("payment");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", 
                "Lỗi khi xử lý thanh toán PayPal: " + e.getMessage());
            response.sendRedirect("payment.jsp");
        }
    }
}

