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

import model.CartItem;
import model.Movie;
import dao.MovieDAO;

@WebServlet("/ConfirmBookingServlet")
public class ConfirmBookingServlet extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int movieId = Integer.parseInt(request.getParameter("movieId"));
        String showtime = request.getParameter("showtime"); 
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        String[] selectedSeats = request.getParameterValues("selectedSeats");

        HttpSession session = request.getSession();

        if (selectedSeats == null || selectedSeats.length != quantity) {
            session.setAttribute("errorMessage", "Vui lòng chọn đúng số lượng ghế tương ứng với số vé.");
            response.sendRedirect("booking.jsp?movieId=" + movieId);
            return;
        }

        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new HashMap<>();
        }

        Movie movie = movieDAO.getMovieById(movieId);

        if (movie == null) {
            response.sendRedirect("home.jsp");
            return;
        }

        List<String> seats = Arrays.asList(selectedSeats);

        if (cart.containsKey(movieId)) {
            CartItem existingItem = cart.get(movieId);
            existingItem.setQuantity(existingItem.getQuantity() + quantity);

            List<String> existingSeats = new ArrayList<>();
            if (existingItem.getSeats() != null) {
                existingSeats.addAll(existingItem.getSeats());
            }
            existingSeats.addAll(seats);
            existingItem.setSeats(existingSeats);

        } else {
            CartItem newItem = new CartItem(movie, quantity);
            newItem.setSeats(new ArrayList<>(seats));
            cart.put(movieId, newItem);
        }

        session.setAttribute("cart", cart);

        int totalQuantity = cart.values().stream().mapToInt(CartItem::getQuantity).sum();
        session.setAttribute("cartCount", totalQuantity);

        session.setAttribute("successMessage", "🎉 Đặt vé thành công! Đã thêm " + quantity + " vé vào giỏ hàng.");

        response.sendRedirect("cart.jsp");
    }
}
