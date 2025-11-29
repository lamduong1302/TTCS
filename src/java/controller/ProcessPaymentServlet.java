package controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Map;
import java.util.List;
import java.util.ArrayList;

import model.CartItem;
import model.User;
import dao.BookingDAO;
import dao.CartDAO;
import dao.ShowtimeSeatDAO;

@WebServlet("/process-payment")
public class ProcessPaymentServlet extends HttpServlet {

    private final BookingDAO bookingDAO = new BookingDAO();
    private final CartDAO cartDAO = new CartDAO();
    private final ShowtimeSeatDAO showtimeSeatDAO = new ShowtimeSeatDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        PrintWriter out = null;
        try {
            out = response.getWriter();
        } catch (IOException e) {
            e.printStackTrace();
        }

        if (user == null) {
            if (out != null) {
                out.print("{\"success\":false,\"error\":\"Not logged in\"}");
                out.flush();
            }
            return;
        }

        // Load cart from database
        Map<Integer, CartItem> cart = cartDAO.getCartByUserId(user.getId());
        
        if (cart == null || cart.isEmpty()) {
            if (out != null) {
                out.print("{\"success\":false,\"error\":\"Cart is empty\"}");
                out.flush();
            }
            return;
        }
        
        String paymentMethod = request.getParameter("paymentMethod");
        if (paymentMethod == null || paymentMethod.isEmpty()) {
            paymentMethod = "VNPAY";
        }

        try {
            // Create bookings with "Đang xử lý" status
            List<Integer> bookingIds = new ArrayList<>();
            double totalAmount = 0;
            List<String> errorMessages = new ArrayList<>();
            int skippedItems = 0;
            
            for (CartItem item : cart.values()) {
                // Validate cart item has required data
                if (item.getMovie() == null) {
                    System.err.println("Cart item has null movie");
                    errorMessages.add("Cart item has null movie");
                    skippedItems++;
                    continue;
                }
                if (item.getShowtimeId() <= 0 || item.getCinemaId() <= 0 || item.getRoomId() <= 0) {
                    String error = "Invalid cart item IDs: showtimeId=" + item.getShowtimeId() + 
                                 ", cinemaId=" + item.getCinemaId() + ", roomId=" + item.getRoomId();
                    System.err.println(error);
                    errorMessages.add(error);
                    skippedItems++;
                    continue;
                }
                
                totalAmount += item.getTotalPrice();
                
                int movieId = item.getMovie().getId();
                int showtimeId = item.getShowtimeId();
                int cinemaId = item.getCinemaId();
                int roomId = item.getRoomId();
                
                System.out.println("Creating booking: userId=" + user.getId() + 
                                 ", movieId=" + movieId + 
                                 ", showtimeId=" + showtimeId + 
                                 ", cinemaId=" + cinemaId +
                                 ", roomId=" + roomId +
                                 ", quantity=" + item.getQuantity() + 
                                 ", seats=" + item.getSeatsAsString() + 
                                 ", totalPrice=" + item.getTotalPrice());
                
                // Validate IDs exist in database before attempting to create booking
                dao.MovieDAO movieDAO = new dao.MovieDAO();
                dao.ShowtimeDAO showtimeDAO = new dao.ShowtimeDAO();
                dao.CinemaDAO cinemaDAO = new dao.CinemaDAO();
                dao.RoomDAO roomDAO = new dao.RoomDAO();
                
                if (movieDAO.getMovieById(movieId) == null) {
                    String error = "Movie ID " + movieId + " does not exist";
                    System.err.println(error);
                    errorMessages.add(error);
                    continue;
                }
                
                if (showtimeDAO.getShowtimeById(showtimeId) == null) {
                    String error = "Showtime ID " + showtimeId + " does not exist";
                    System.err.println(error);
                    errorMessages.add(error);
                    continue;
                }
                
                if (cinemaDAO.getCinemaById(cinemaId) == null) {
                    String error = "Cinema ID " + cinemaId + " does not exist";
                    System.err.println(error);
                    errorMessages.add(error);
                    continue;
                }
                
                if (roomDAO.getRoomById(roomId) == null) {
                    String error = "Room ID " + roomId + " does not exist";
                    System.err.println(error);
                    errorMessages.add(error);
                    continue;
                }
                
                int bookingId = bookingDAO.createBookingWithStatus(
                    user.getId(),
                    movieId,
                    showtimeId,
                    cinemaId,
                    roomId,
                    item.getQuantity(),
                    item.getSeatsAsString(),
                    item.getTotalPrice(),
                    paymentMethod,
                    "Đang xử lý"
                );
                
                if (bookingId > 0) {
                    bookingIds.add(bookingId);
                    System.out.println("Booking created successfully with ID: " + bookingId);
                    
                    // Reserve seats
                    if (item.getSeats() != null && !item.getSeats().isEmpty()) {
                        dao.SeatDAO seatDAO = new dao.SeatDAO();
                        for (String seatCode : item.getSeats()) {
                            String cleanedSeat = seatCode == null ? "" : seatCode.trim();
                            if (cleanedSeat.length() < 2) {
                                System.err.println("Invalid seat code format: " + cleanedSeat);
                                continue;
                            }
                            
                            try {
                                String seatRow = cleanedSeat.substring(0, 1);
                                int seatNumber = Integer.parseInt(cleanedSeat.substring(1));
                                model.Seat seat = seatDAO.getSeatByCode(item.getRoomId(), seatRow, seatNumber);
                                
                                if (seat != null) {
                                    boolean reserved = showtimeSeatDAO.reserveSeatForBooking(item.getShowtimeId(), seat.getId(), bookingId);
                                    if (!reserved) {
                                        System.err.println("Failed to reserve seat: " + cleanedSeat + " for showtime: " + item.getShowtimeId());
                                    }
                                } else {
                                    System.err.println("Seat not found: " + cleanedSeat + " in room: " + item.getRoomId());
                                }
                            } catch (NumberFormatException ex) {
                                System.err.println("Cannot parse seat: " + cleanedSeat + " - " + ex.getMessage());
                            } catch (Exception ex) {
                                System.err.println("Error reserving seat: " + cleanedSeat + " - " + ex.getMessage());
                                ex.printStackTrace();
                            }
                        }
                    }
                } else {
                    String error = "Failed to create booking for movie: " + item.getMovie().getId() + 
                                 ", showtime: " + item.getShowtimeId();
                    System.err.println(error);
                    errorMessages.add(error);
                }
            }
            
            if (bookingIds.isEmpty()) {
                String errorDetail = "Không thể tạo đơn đặt vé. ";
                if (skippedItems > 0) {
                    errorDetail += skippedItems + " mục trong giỏ hàng không hợp lệ. ";
                }
                if (!errorMessages.isEmpty()) {
                    errorDetail += "Chi tiết: " + String.join("; ", errorMessages.subList(0, Math.min(3, errorMessages.size())));
                }
                if (out != null) {
                    out.print("{\"success\":false,\"error\":\"" + errorDetail.replace("\"", "\\\"") + "\"}");
                    out.flush();
                }
                return;
            }
            
            // Store in session for callback
            session.setAttribute("pendingBookingIds", bookingIds);
            session.setAttribute("paymentMethod", paymentMethod);
            session.setAttribute("paymentTotalAmount", totalAmount);
            
            // Return JSON with booking IDs
            if (out == null) {
                out = response.getWriter();
            }
            out.print("{\"success\":true,\"bookingIds\":\"" + 
                     bookingIds.stream().map(String::valueOf).collect(java.util.stream.Collectors.joining(",")) + 
                     "\",\"totalAmount\":" + totalAmount + "}");
            out.flush();
            
        } catch (Exception e) {
            e.printStackTrace();
            try {
                if (out == null) {
                    out = response.getWriter();
                }
                String errorMsg = e.getMessage() != null ? e.getMessage().replace("\"", "\\\"") : "Unknown error";
                out.print("{\"success\":false,\"error\":\"" + errorMsg + "\"}");
                out.flush();
            } catch (IOException ioException) {
                ioException.printStackTrace();
            }
        }
    }
}

