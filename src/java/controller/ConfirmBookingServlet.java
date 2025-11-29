package controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Map;
import java.util.HashMap;
import java.util.Arrays;
import java.util.List;
import java.util.ArrayList;
import java.util.stream.Collectors;
import java.sql.Timestamp;
import java.util.Calendar;

import model.CartItem;
import model.Movie;
import model.User;
import model.Seat;
import dao.MovieDAO;
import dao.CartDAO;
import dao.SeatDAO;
import dao.ShowtimeSeatDAO;

@WebServlet("/ConfirmBookingServlet")
public class ConfirmBookingServlet extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();
    private final CartDAO cartDAO = new CartDAO();
    private final SeatDAO seatDAO = new SeatDAO();
    private final ShowtimeSeatDAO showtimeSeatDAO = new ShowtimeSeatDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int movieId = Integer.parseInt(request.getParameter("movieId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        String[] selectedSeatParams = request.getParameterValues("selectedSeats");
        int showtimeId = Integer.parseInt(request.getParameter("showtimeId"));
        int cinemaId = Integer.parseInt(request.getParameter("cinemaId"));
        int roomId = Integer.parseInt(request.getParameter("roomId"));

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<String> seats = (selectedSeatParams == null) ? new ArrayList<>() :
                Arrays.stream(selectedSeatParams)
                      .map(seat -> seat == null ? "" : seat.trim())
                      .filter(seat -> !seat.isEmpty())
                      .collect(Collectors.toList());

        if (seats.isEmpty() || seats.size() != quantity) {
            session.setAttribute("errorMessage", "Vui lòng chọn đúng số lượng ghế tương ứng với số vé.");
            response.sendRedirect("booking.jsp?movieId=" + movieId);
            return;
        }

        Movie movie = movieDAO.getMovieById(movieId);

        if (movie == null) {
            response.sendRedirect("home.jsp");
            return;
        }

        // Convert seat IDs to seat codes for storage
        List<String> seatCodes = new ArrayList<>();
        StringBuilder seatsStrBuilder = new StringBuilder();
        boolean allSeatsReserved = true;
        
        try {
            // Reserve seats in database before adding to cart
            // This prevents double booking
            for (String seatIdStr : seats) {
                if (seatIdStr != null && !seatIdStr.trim().isEmpty()) {
                    try {
                        int seatId = Integer.parseInt(seatIdStr.trim());
                        Seat seat = seatDAO.getSeatById(seatId);
                        
                        if (seat != null) {
                            // Create seat code for display (A1, B2, etc.)
                            String seatCode = seat.getSeatRow() + seat.getSeatNumber();
                            seatCodes.add(seatCode);
                            if (seatsStrBuilder.length() > 0) {
                                seatsStrBuilder.append(",");
                            }
                            seatsStrBuilder.append(seatCode);
                            
                            // Check if seat is already booked
                            model.ShowtimeSeat existingSeat = showtimeSeatDAO.getShowtimeSeatByShowtimeAndSeat(showtimeId, seat.getId());
                            if (existingSeat != null && "booked".equals(existingSeat.getStatus())) {
                                session.setAttribute("errorMessage", "Ghế " + seatCode + " đã được đặt. Vui lòng chọn ghế khác.");
                                response.sendRedirect("booking.jsp?movieId=" + movieId + "&showtimeId=" + showtimeId);
                                return;
                            }
                            
                            // Reserve the seat (10 minutes reservation time)
                            // If seat doesn't exist in showtime_seats, create it as reserved
                            // If it exists and is available, update to reserved
                            if (existingSeat == null) {
                                // Create new showtime_seat entry as reserved
                                Calendar cal = Calendar.getInstance();
                                cal.add(Calendar.MINUTE, 10);
                                Timestamp reservedUntil = new Timestamp(cal.getTimeInMillis());
                                
                                model.ShowtimeSeat newShowtimeSeat = new model.ShowtimeSeat();
                                newShowtimeSeat.setShowtimeId(showtimeId);
                                newShowtimeSeat.setSeatId(seat.getId());
                                newShowtimeSeat.setStatus("reserved");
                                newShowtimeSeat.setReservedUntil(reservedUntil);
                                showtimeSeatDAO.addShowtimeSeat(newShowtimeSeat);
                            } else if ("available".equals(existingSeat.getStatus())) {
                                // Update to reserved
                                showtimeSeatDAO.reserveSeat(showtimeId, seat.getId(), 10);
                            } else if ("reserved".equals(existingSeat.getStatus())) {
                                // Already reserved - check if expired
                                if (existingSeat.getReservedUntil() != null && 
                                    existingSeat.getReservedUntil().before(new Timestamp(System.currentTimeMillis()))) {
                                    // Reservation expired, can reserve again
                                    showtimeSeatDAO.reserveSeat(showtimeId, seat.getId(), 10);
                                } else {
                                    // Still reserved by someone else
                                    session.setAttribute("errorMessage", "Ghế " + seatCode + " đang được giữ. Vui lòng chọn ghế khác.");
                                    response.sendRedirect("booking.jsp?movieId=" + movieId + "&showtimeId=" + showtimeId);
                                    return;
                                }
                            }
                        } else {
                            allSeatsReserved = false;
                            System.err.println("Seat not found with ID: " + seatId);
                        }
                    } catch (NumberFormatException e) {
                        System.err.println("Invalid seat ID: " + seatIdStr);
                        allSeatsReserved = false;
                    }
                }
            }
            
            if (!allSeatsReserved || seatCodes.isEmpty()) {
                session.setAttribute("errorMessage", "Một số ghế không tồn tại. Vui lòng thử lại.");
                response.sendRedirect("booking.jsp?movieId=" + movieId + "&showtimeId=" + showtimeId);
                return;
            }
            
            String seatsStr = seatsStrBuilder.toString();
            
            // Lưu vào database
            cartDAO.addOrUpdateCartItemFull(user.getId(), movieId, quantity, showtimeId, cinemaId, roomId, seatsStr);
            
            System.out.println("Đã lưu cart item và reserve seats: userId=" + user.getId() + ", movieId=" + movieId + ", quantity=" + quantity + ", seats=" + seatsStr);

            // Load lại cart từ database và cập nhật session
            Map<Integer, CartItem> cart = cartDAO.getCartByUserId(user.getId());
            System.out.println("Cart sau khi load: " + (cart != null ? cart.size() : 0) + " items");
            
            if (cart == null) {
                cart = new HashMap<>();
        }

        session.setAttribute("cart", cart);

        int totalQuantity = cart.values().stream().mapToInt(CartItem::getQuantity).sum();
        session.setAttribute("cartCount", totalQuantity);
            
            System.out.println("Total quantity: " + totalQuantity);

        session.setAttribute("successMessage", "🎉 Đặt vé thành công! Vui lòng thanh toán.");

        // Redirect to payment page instead of cart
        response.sendRedirect("payment");
        // lưu movieId vào session để biết cần thanh toán phim nào
        List<Integer> payMovieIds = new ArrayList<>();
        payMovieIds.add(movieId);
        session.setAttribute("payMovieIds", payMovieIds);
        } catch (NumberFormatException e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Dữ liệu không hợp lệ: " + e.getMessage());
            response.sendRedirect("booking.jsp?movieId=" + movieId + (showtimeId > 0 ? "&showtimeId=" + showtimeId : ""));
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Lỗi khi lưu vào giỏ hàng: " + e.getMessage());
            response.sendRedirect("booking.jsp?movieId=" + movieId + (showtimeId > 0 ? "&showtimeId=" + showtimeId : ""));
        }
    }
}
