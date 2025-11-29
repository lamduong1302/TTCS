package controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.ServletException;
import java.io.IOException;
import java.util.Map;
import java.util.HashMap;

import model.CartItem;
import model.User;
import dao.CartDAO;
import dao.ShowtimeDAO;
import dao.CinemaDAO;
import dao.RoomDAO;
import java.util.List;
import model.Showtime;
import model.Cinema;
import model.Room;

@WebServlet("/payment")
public class PaymentPageServlet extends HttpServlet {

    private final CartDAO cartDAO = new CartDAO();
    private final ShowtimeDAO showtimeDAO = new ShowtimeDAO();
    private final CinemaDAO cinemaDAO = new CinemaDAO();
    private final RoomDAO roomDAO = new RoomDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            // lấy danh sách movieId cần thanh toán
            List<Integer> payMovieIds = (List<Integer>) session.getAttribute("payMovieIds");

            // load toàn bộ cart 1 lần
            Map<Integer, CartItem> fullCart = cartDAO.getCartByUserId(user.getId());
            Map<Integer, CartItem> cart = new HashMap<>();

                // lọc đúng item cần thanh toán
            if (payMovieIds != null) {
                for (Integer mid : payMovieIds) {
                    if (fullCart.containsKey(mid)) {
                        cart.put(mid, fullCart.get(mid));
                    }
                }
            } else {
                cart = fullCart; // fallback khi không có payMovieIds
            }

// đưa vào request để hiển thị lên JSP
            request.setAttribute("cart", cart);
            
            // Update session
            session.setAttribute("cart", cart);
            int totalQuantity = cart.values().stream().mapToInt(CartItem::getQuantity).sum();
            session.setAttribute("cartCount", totalQuantity);

            double total = 0;
            for (CartItem item : cart.values()) {
                total += item.getTotalPrice();
            }
            
            // Set attributes for JSP
            request.setAttribute("totalQuantity", totalQuantity);
            
            // Load related data (Showtime, Cinema, Room) in servlet, not in JSP
            Map<Integer, Showtime> showtimeMap = new HashMap<>();
            Map<Integer, Cinema> cinemaMap = new HashMap<>();
            Map<Integer, Room> roomMap = new HashMap<>();
            
            for (CartItem item : cart.values()) {
                try {
                    if (item.getShowtimeId() > 0 && !showtimeMap.containsKey(item.getShowtimeId())) {
                        Showtime showtime = showtimeDAO.getShowtimeById(item.getShowtimeId());
                        if (showtime != null) {
                            showtimeMap.put(item.getShowtimeId(), showtime);
                            
                            // Load cinema and room
                            try {
                                if (!cinemaMap.containsKey(showtime.getCinemaId())) {
                                    Cinema cinema = cinemaDAO.getCinemaById(showtime.getCinemaId());
                                    if (cinema != null) {
                                        cinemaMap.put(showtime.getCinemaId(), cinema);
                                    }
                                }
                            } catch (Exception e) {
                                System.err.println("Error loading cinema for showtime " + item.getShowtimeId() + ": " + e.getMessage());
                            }
                            
                            try {
                                if (!roomMap.containsKey(showtime.getRoomId())) {
                                    Room room = roomDAO.getRoomById(showtime.getRoomId());
                                    if (room != null) {
                                        roomMap.put(showtime.getRoomId(), room);
                                    }
                                }
                            } catch (Exception e) {
                                System.err.println("Error loading room for showtime " + item.getShowtimeId() + ": " + e.getMessage());
                            }
                        }
                    }
                } catch (Exception e) {
                    System.err.println("Error loading showtime " + item.getShowtimeId() + ": " + e.getMessage());
                }
            }
            
            if (cart.isEmpty()) {
                session.setAttribute("errorMessage", "Giỏ hàng trống! Vui lòng chọn vé trước.");
                response.sendRedirect("home.jsp");
                return;
            }
            
            // Always set attributes, even if maps are empty
            request.setAttribute("cart", cart);
            request.setAttribute("total", total);
            request.setAttribute("totalQuantity", totalQuantity);
            request.setAttribute("showtimeMap", showtimeMap);
            request.setAttribute("cinemaMap", cinemaMap);
            request.setAttribute("roomMap", roomMap);
            
            System.out.println("PaymentPageServlet - cart size: " + cart.size());
            System.out.println("PaymentPageServlet - total: " + total);
            System.out.println("PaymentPageServlet - showtimeMap size: " + showtimeMap.size());
            System.out.println("PaymentPageServlet - cinemaMap size: " + cinemaMap.size());
            System.out.println("PaymentPageServlet - roomMap size: " + roomMap.size());
            
            request.getRequestDispatcher("/payment.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            System.err.println("PaymentPageServlet ERROR: " + e.getClass().getName() + ": " + e.getMessage());
            e.printStackTrace();
            
            String errorMsg = "Lỗi khi tải trang thanh toán";
            if (e.getMessage() != null) {
                errorMsg += ": " + e.getMessage();
            }
            session.setAttribute("errorMessage", errorMsg);
            response.sendRedirect("home.jsp");
        }
    }
}

