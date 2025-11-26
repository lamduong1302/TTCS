package controller;

import dao.CartDAO;
import dao.OrderDAO;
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
 * Servlet xử lý checkout - chuyển từ Cart sang Orders
 */
@WebServlet(name = "CheckoutServlet", urlPatterns = {"/checkout"})
public class CheckoutServlet extends HttpServlet {

    private OrderDAO orderDAO = new OrderDAO();
    private CartDAO cartDAO = new CartDAO();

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

        // Lấy giỏ hàng từ session
        @SuppressWarnings("unchecked")
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
        
        if (cart == null || cart.isEmpty()) {
            session.setAttribute("errorMessage", "Giỏ hàng trống!");
            response.sendRedirect("cart.jsp");
            return;
        }

        // Lấy thông tin thanh toán
        String paymentMethod = request.getParameter("paymentMethod");
        if (paymentMethod == null) {
            paymentMethod = "Tiền mặt";
        }

        try {
            // Tạo đơn hàng cho từng item trong giỏ hàng
            boolean success = true;
            for (CartItem item : cart.values()) {
                boolean created = orderDAO.createOrder(
                    user.getId(),
                    item.getMovie().getId(),
                    item.getQuantity(),
                    item.getSeatsAsString(),
                    item.getTotalPrice(),
                    paymentMethod
                );
                
                if (!created) {
                    success = false;
                    break;
                }
            }

            if (success) {
                // Xóa giỏ hàng sau khi checkout thành công
                cartDAO.clearCart(user.getId());
                session.removeAttribute("cart");
                session.setAttribute("cartCount", 0);

                // Thông báo thành công
                session.setAttribute("successMessage", 
                    "✅ Đặt vé thành công! Mã đơn hàng của bạn đã được gửi qua email.");
                
                response.sendRedirect("order-success.jsp");
            } else {
                session.setAttribute("errorMessage", 
                    "❌ Có lỗi xảy ra khi tạo đơn hàng. Vui lòng thử lại!");
                response.sendRedirect("cart.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", 
                "❌ Lỗi hệ thống: " + e.getMessage());
            response.sendRedirect("cart.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Hiển thị trang checkout
        request.getRequestDispatcher("checkout.jsp").forward(request, response);
    }
}
