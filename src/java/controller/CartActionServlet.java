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

@WebServlet("/cart-action")
public class CartActionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String movieIdStr = request.getParameter("movieId");

        if (action != null && movieIdStr != null) {
            int movieId = Integer.parseInt(movieIdStr);

            HttpSession session = request.getSession();
            @SuppressWarnings("unchecked")
            Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");

            if (cart == null) {
                cart = new java.util.HashMap<>();
            }

            switch (action) {
                case "remove":
                    if (cart.containsKey(movieId)) {
                        cart.remove(movieId);
                    }
                    break;

            }

            session.setAttribute("cart", cart);

            int totalQuantity = cart.values().stream().mapToInt(CartItem::getQuantity).sum();
            session.setAttribute("cartCount", totalQuantity);
        }

        response.sendRedirect("cart.jsp");
    }
}
