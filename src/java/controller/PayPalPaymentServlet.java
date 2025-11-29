package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Map;
import java.util.UUID;

import model.CartItem;
import model.User;
import dao.BookingDAO;
import dao.ShowtimeSeatDAO;

@WebServlet("/paypal-payment")
public class PayPalPaymentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private static final String PAYPAL_CLIENT_ID = "AWHUWxSnqnNW3MRjSGesp1wGNZSXk2vbkQT4oZaR6yZsz3uQ2QoGfTttNM7MUsnGnTCkzhexH7nQHYsy";
    @SuppressWarnings("unused")
    private static final String PAYPAL_SECRET = "EIuQakFNALj3fEgybYGNIjHIgwW9BWkR-QG57o7ByIm-2dEgg1lUmcRTDS3Q57DdbxTEVpRNeU-i7IHx";
    private static final String PAYPAL_MODE = "sandbox"; // hoặc "live" cho production
    private static final String PAYPAL_RETURN_URL = "http://localhost:8080/CinemaLTW/paypal-callback";
    private static final String PAYPAL_CANCEL_URL = "http://localhost:8080/CinemaLTW/payment.jsp";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Load cart from database (ensure data consistency)
        dao.CartDAO cartDAO = new dao.CartDAO();
        Map<Integer, CartItem> cart = cartDAO.getCartByUserId(user.getId());
        
        if (cart == null || cart.isEmpty()) {
            session.setAttribute("errorMessage", "Giỏ hàng trống!");
            response.sendRedirect("payment");
            return;
        }
        
        // Update session
        session.setAttribute("cart", cart);

        // Tính tổng tiền
        double totalAmount = 0;
        for (CartItem item : cart.values()) {
            totalAmount += item.getTotalPrice();
        }

        // Tạo booking tạm thời với status "Chờ thanh toán"
        BookingDAO bookingDAO = new BookingDAO();
        ShowtimeSeatDAO showtimeSeatDAO = new ShowtimeSeatDAO();
        
        try {
            // Tạo booking cho từng item với status "Đang xử lý"
            java.util.List<Integer> bookingIds = new java.util.ArrayList<>();
            for (CartItem item : cart.values()) {
                int bookingId = bookingDAO.createBookingWithStatus(
                    user.getId(),
                    item.getMovie().getId(),
                    item.getShowtimeId(),
                    item.getCinemaId(),
                    item.getRoomId(),
                    item.getQuantity(),
                    item.getSeatsAsString(),
                    item.getTotalPrice(),
                    "PayPal",
                    "Đang xử lý"
                );
                
                if (bookingId > 0) {
                    bookingIds.add(bookingId);
                }
                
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
            
            if (bookingIds.isEmpty()) {
                session.setAttribute("errorMessage", "Lỗi khi tạo booking. Vui lòng thử lại!");
                response.sendRedirect("payment");
                return;
            }
            
            // Lưu danh sách booking IDs vào session để xử lý sau khi PayPal callback
            session.setAttribute("pendingBookingIds", bookingIds);
            
            // Tạo payment token
            String paymentToken = UUID.randomUUID().toString();
            session.setAttribute("paypalPaymentToken", paymentToken);
            
            String paypalBaseUrl = "https://www.paypal.com/checkoutnow";
            if ("sandbox".equalsIgnoreCase(PAYPAL_MODE)) {
                paypalBaseUrl = "https://www.sandbox.paypal.com/checkoutnow";
            }
            String encodedReturn = URLEncoder.encode(PAYPAL_RETURN_URL, StandardCharsets.UTF_8);
            String encodedCancel = URLEncoder.encode(PAYPAL_CANCEL_URL, StandardCharsets.UTF_8);
            String paypalUrl = paypalBaseUrl
                    + "?token=" + paymentToken
                    + "&client_id=" + PAYPAL_CLIENT_ID
                    + "&returnUrl=" + encodedReturn
                    + "&cancelUrl=" + encodedCancel;
            
            // Lưu thông tin vào session để xử lý callback
            session.setAttribute("paypalTotalAmount", totalAmount);
            session.setAttribute("paypalReturnUrl", PAYPAL_RETURN_URL);
            
            // Redirect đến PayPal
            response.sendRedirect(paypalUrl);
            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Lỗi khi tạo thanh toán PayPal: " + e.getMessage());
            response.sendRedirect("payment");
        }
    }
}

