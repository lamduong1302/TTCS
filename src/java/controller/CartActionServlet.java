package controller;

import java.io.IOException;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.CartItem;
import model.User;
import dao.CartDAO;

@WebServlet("/cart-action")
public class CartActionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private CartDAO cartDAO = new CartDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String movieIdStr = request.getParameter("movieId");

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        if (action != null && movieIdStr != null) {
            int movieId = Integer.parseInt(movieIdStr);

            switch (action) {
                case "remove":
                    cartDAO.removeCartItem(user.getId(), movieId);
                    break;
            }

            // Load lại cart từ database và cập nhật session
            Map<Integer, CartItem> cart = cartDAO.getCartByUserId(user.getId());
            session.setAttribute("cart", cart);

            int totalQuantity = cart.values().stream().mapToInt(CartItem::getQuantity).sum();
            session.setAttribute("cartCount", totalQuantity);
        }

        response.sendRedirect("cart.jsp");
    }
}
