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

@WebServlet("/vnpay-callback")
public class VNPayCallbackServlet extends HttpServlet {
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

        // Lấy thông tin từ VNPAY callback
        String vnp_ResponseCode = request.getParameter("vnp_ResponseCode");
        String vnp_TransactionStatus = request.getParameter("vnp_TransactionStatus");
        // String orderId = request.getParameter("vnp_TxnRef"); // Can be used for verification
        
        BookingDAO bookingDAO = new BookingDAO();
        CartDAO cartDAO = new CartDAO();
        ShowtimeSeatDAO showtimeSeatDAO = new ShowtimeSeatDAO();

        try {
            // VNPAY Response Code: 00 = Success
            // Also accept mock payments (when called from mock-payment.jsp)
            boolean paymentSuccess = false;
            if (vnp_ResponseCode != null && vnp_TransactionStatus != null) {
                paymentSuccess = "00".equals(vnp_ResponseCode) && 
                                ("00".equals(vnp_TransactionStatus) || "success".equalsIgnoreCase(vnp_TransactionStatus));
            } else {
                // Mock payment - accept if we have booking IDs in session
                paymentSuccess = session.getAttribute("pendingBookingIds") != null;
            }
            
            if (paymentSuccess) {
                // Lấy danh sách booking IDs từ session
                @SuppressWarnings("unchecked")
                java.util.List<Integer> bookingIds = (java.util.List<Integer>) session.getAttribute("pendingBookingIds");
                
                if (bookingIds != null && !bookingIds.isEmpty()) {
                    // Cập nhật status thành "Đã thanh toán" cho tất cả bookings và book seats
                    for (Integer bookingId : bookingIds) {
                        bookingDAO.updateBookingStatus(bookingId, "Đã thanh toán");
                        
                        // Book seats (chuyển từ reserved sang booked)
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
                        "✅ Thanh toán VNPAY thành công! Mã đơn hàng: #" + bookingIdsStr);
                    
                    // Xóa giỏ hàng
                    cartDAO.clearCart(user.getId());
                    session.removeAttribute("cart");
                    session.setAttribute("cartCount", 0);
                }
                
                // Xóa các thông tin VNPAY
                session.removeAttribute("vnpayPaymentToken");
                session.removeAttribute("vnpayTotalAmount");
                session.removeAttribute("pendingBookingIds");
                
                // Redirect đến trang vé đã mua
                response.sendRedirect("my-tickets");
                
            } else {
                // Payment failed hoặc cancelled
                session.setAttribute("errorMessage", 
                    "Thanh toán VNPAY không thành công hoặc đã bị hủy.");
                
                // Xóa booking tạm thời nếu có
                @SuppressWarnings("unchecked")
                java.util.List<Integer> bookingIds = (java.util.List<Integer>) session.getAttribute("pendingBookingIds");
                if (bookingIds != null && !bookingIds.isEmpty()) {
                    for (Integer bookingId : bookingIds) {
                        bookingDAO.deleteBooking(bookingId);
                    }
                }
                
                session.removeAttribute("vnpayPaymentToken");
                session.removeAttribute("vnpayTotalAmount");
                session.removeAttribute("pendingBookingIds");
                
                response.sendRedirect("payment");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", 
                "Lỗi khi xử lý thanh toán VNPAY: " + e.getMessage());
            response.sendRedirect("payment");
        }
    }
}

