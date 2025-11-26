package controller;

import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import model.Order;

@WebServlet(name="OrderAdminServlet", urlPatterns={"/manage-orders", "/admin/order/*"})
public class OrderAdminServlet extends HttpServlet {
    
    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        String action = request.getParameter("action");
        
        // Nếu là URL pattern /manage-orders (không có pathInfo)
        if (pathInfo == null && action == null) {
            listOrders(request, response);
            return;
        }
        
        // Nếu là URL pattern /admin/order/*
        if (pathInfo != null) {
            switch (pathInfo) {
                case "/update-status":
                    updateStatus(request, response);
                    break;
                case "/delete":
                    deleteOrder(request, response);
                    break;
                default:
                    listOrders(request, response);
                    break;
            }
        } else {
            listOrders(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        
        if (pathInfo != null && "/update-status".equals(pathInfo)) {
            updateStatus(request, response);
        } else {
            listOrders(request, response);
        }
    }

    private void listOrders(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        System.out.println("OrderAdminServlet: Đang lấy danh sách orders...");
        
        // Get all orders from DAO
        List<Order> orderList = orderDAO.getAllOrders();
        
        // Kiểm tra null và khởi tạo ArrayList rỗng nếu cần
        if (orderList == null) {
            System.out.println("WARNING: orderList là null, khởi tạo ArrayList rỗng");
            orderList = new java.util.ArrayList<>();
        }
        
        System.out.println("OrderAdminServlet: Nhận được " + orderList.size() + " orders từ DAO");
        
        // Set attribute for JSP
        request.setAttribute("orderList", orderList);
        
        // Forward to JSP view
        request.getRequestDispatcher("/admin/manage-orders.jsp").forward(request, response);
    }

    private void updateStatus(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String idStr = request.getParameter("id");
        String status = request.getParameter("status");
        
        if (idStr != null && !idStr.isEmpty() && status != null) {
            try {
                int id = Integer.parseInt(idStr);
                orderDAO.updateOrderStatus(id, status);
            } catch (NumberFormatException e) {
                // Ignore invalid ID
            }
        }
        response.sendRedirect(request.getContextPath() + "/manage-orders");
    }

    private void deleteOrder(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                orderDAO.deleteOrder(id);
            } catch (NumberFormatException e) {
                // Ignore invalid ID
            }
        }
        response.sendRedirect(request.getContextPath() + "/manage-orders");
    }
}

