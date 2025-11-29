package controller;

import dao.CartDAO;
import dao.BookingDAO;
import dao.ShowtimeSeatDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Map;
import model.CartItem;
import model.User;

/**
 * Servlet xử lý checkout - chuyển từ Cart sang Bookings
 */
@WebServlet(name = "CheckoutServlet", urlPatterns = {"/checkout"})
public class CheckoutServlet extends HttpServlet {

    private BookingDAO bookingDAO = new BookingDAO();
    private CartDAO cartDAO = new CartDAO();
    private ShowtimeSeatDAO showtimeSeatDAO = new ShowtimeSeatDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // Kiểm tra đăng nhập
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Lấy giỏ hàng từ database (đảm bảo dữ liệu luôn được đồng bộ)
        Map<Integer, CartItem> cart = cartDAO.getCartByUserId(user.getId());
        
        if (cart == null || cart.isEmpty()) {
            session.setAttribute("errorMessage", "Giỏ hàng trống!");
            response.sendRedirect("payment");
            return;
        }
        
        // Cập nhật session
        session.setAttribute("cart", cart);

        // Lấy thông tin thanh toán
        String paymentMethod = request.getParameter("paymentMethod");
        if (paymentMethod == null || paymentMethod.isEmpty()) {
            paymentMethod = "VNPAY";
        }

        // Tính tổng tiền
        double totalAmount = 0;
        for (CartItem item : cart.values()) {
            totalAmount += item.getTotalPrice();
        }

        try {
            // Tạo booking cho từng item trong giỏ hàng với trạng thái "Đang xử lý"
            boolean success = true;
            java.util.List<Integer> bookingIds = new java.util.ArrayList<>();
            
            for (CartItem item : cart.values()) {
                // Tạo booking với status "Đang xử lý"
                int bookingId = bookingDAO.createBookingWithStatus(
                    user.getId(),
                    item.getMovie().getId(),
                    item.getShowtimeId(),
                    item.getCinemaId(),
                    item.getRoomId(),
                    item.getQuantity(),
                    item.getSeatsAsString(),
                    item.getTotalPrice(),
                    paymentMethod,
                    "Đang xử lý"
                );
                
                if (bookingId <= 0) {
                    success = false;
                    break;
                }
                
                bookingIds.add(bookingId);
                
                // Reserve seats (chưa book, chỉ reserve)
                if (item.getSeats() != null) {
                    dao.SeatDAO seatDAO = new dao.SeatDAO();
                    for (String seatCode : item.getSeats()) {
                        String cleanedSeat = seatCode == null ? "" : seatCode.trim();
                        if (cleanedSeat.length() < 2) {
                            continue;
                        }
                        try {
                            String seatRow = cleanedSeat.substring(0, 1);
                            int seatNumber = Integer.parseInt(cleanedSeat.substring(1));

                            model.Seat seat = seatDAO.getSeatByCode(item.getRoomId(), seatRow, seatNumber);

                            if (seat != null) {
                                showtimeSeatDAO.reserveSeatForBooking(item.getShowtimeId(), seat.getId(), bookingId);
                            }
                        } catch (NumberFormatException ex) {
                            System.err.println("Không thể phân tích ghế: " + cleanedSeat + " - " + ex.getMessage());
                        }
                    }
                }
            }

            if (success && !bookingIds.isEmpty()) {
                // Lưu booking IDs vào session để xử lý sau khi VNPAY callback
                session.setAttribute("pendingBookingIds", bookingIds);
                session.setAttribute("vnpayTotalAmount", totalAmount);
                
                // Tạo payment token
                String paymentToken = java.util.UUID.randomUUID().toString();
                session.setAttribute("vnpayPaymentToken", paymentToken);
                
                // Redirect to VNPAY payment gateway
                // For demo, we'll use the sandbox URL
                String vnpayUrl = "http://sandbox.vnpayment.vn/tryitnow/Home/CreateOrder"
                    + "?Amount=" + (long)(totalAmount * 100) // VNPAY uses amount in cents
                    + "&OrderDescription=" + java.net.URLEncoder.encode("Thanh toan ve CGG Cinema", "UTF-8")
                    + "&OrderType=billpayment"
                    + "&Locale=vn"
                    + "&BankCode=VNPAYQR"
                    + "&OrderId=" + bookingIds.get(0) // Use first booking ID as order ID
                    + "&ReturnUrl=" + java.net.URLEncoder.encode("http://localhost:8080/CinemaLTW/vnpay-callback", "UTF-8");
                
                response.sendRedirect(vnpayUrl);
            } else {
                session.setAttribute("errorMessage", 
                    "❌ Có lỗi xảy ra khi tạo đơn hàng. Vui lòng thử lại!");
                response.sendRedirect("payment");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", 
                "❌ Lỗi hệ thống: " + e.getMessage());
            response.sendRedirect("payment");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Hiển thị trang checkout
        request.getRequestDispatcher("checkout.jsp").forward(request, response);
    }
}
