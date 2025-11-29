package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

import model.User;
import model.Booking;
import dao.BookingDAO;

@WebServlet("/my-tickets")
public class MyTicketsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private BookingDAO bookingDAO = new BookingDAO();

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
            // Lấy danh sách vé đã mua của user
            List<Booking> bookings = bookingDAO.getBookingsByUserId(user.getId());
            
            request.setAttribute("bookings", bookings);
            request.getRequestDispatcher("my-tickets.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Lỗi khi tải danh sách vé: " + e.getMessage());
            response.sendRedirect("home");
        }
    }
}

