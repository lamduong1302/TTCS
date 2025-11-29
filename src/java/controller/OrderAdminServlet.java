package controller;

import dao.BookingDAO;
import dao.MovieDAO;
import dao.CinemaDAO;
import dao.RoomDAO;
import dao.UserDAO;
import model.Booking;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/manage-orders")
public class OrderAdminServlet extends HttpServlet {

    private BookingDAO bookingDAO = new BookingDAO();
    private MovieDAO movieDAO = new MovieDAO();
    private CinemaDAO cinemaDAO = new CinemaDAO();
    private RoomDAO roomDAO = new RoomDAO();
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User admin = (User) session.getAttribute("user");
        
        if (admin == null || !admin.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");
        
        if ("update-status".equals(action)) {
            updateStatus(request, response);
        } else if ("delete".equals(action)) {
            deleteOrder(request, response);
        } else {
            listOrders(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private void listOrders(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Booking> bookings = bookingDAO.getAllBookings();
        
        // Enrich bookings with additional info
        for (Booking booking : bookings) {
            if (booking.getMovieTitle() == null) {
                booking.setMovieTitle(movieDAO.getMovieById(booking.getMovieId()).getTitle());
            }
            if (booking.getCinemaName() == null && booking.getCinemaId() > 0) {
                booking.setCinemaName(cinemaDAO.getCinemaById(booking.getCinemaId()).getName());
            }
            if (booking.getRoomName() == null && booking.getRoomId() > 0) {
                booking.setRoomName(roomDAO.getRoomById(booking.getRoomId()).getRoomName());
            }
            if (booking.getUsername() == null) {
                booking.setUsername(userDAO.getUserById(booking.getUserId()).getUsername());
            }
        }
        
        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("/admin/manage-orders.jsp").forward(request, response);
    }

    private void updateStatus(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String idStr = request.getParameter("id");
        String status = request.getParameter("status");
        
        if (idStr != null && status != null) {
            try {
                int id = Integer.parseInt(idStr);
                bookingDAO.updateBookingStatus(id, status);
            } catch (NumberFormatException e) {
                // Invalid ID
            }
        }
        
        response.sendRedirect(request.getContextPath() + "/manage-orders");
    }

    private void deleteOrder(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String idStr = request.getParameter("id");
        
        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                bookingDAO.deleteBooking(id);
            } catch (NumberFormatException e) {
                // Invalid ID
            }
        }
        
        response.sendRedirect(request.getContextPath() + "/manage-orders");
    }
}
