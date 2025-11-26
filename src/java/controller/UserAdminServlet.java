package controller;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import model.User;

@WebServlet(name="UserAdminServlet", urlPatterns={"/manage-users", "/admin/user/*"})
public class UserAdminServlet extends HttpServlet {
    
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        String action = request.getParameter("action");
        
        // Nếu là URL pattern /manage-users (không có pathInfo)
        if (pathInfo == null && action == null) {
            listUsers(request, response);
            return;
        }
        
        // Nếu là URL pattern /admin/user/*
        if (pathInfo != null) {
            switch (pathInfo) {
                case "/form":
                    showForm(request, response);
                    break;
                case "/delete":
                    deleteUser(request, response);
                    break;
                default:
                    listUsers(request, response);
                    break;
            }
        } else if (action != null) {
            // Xử lý action parameter
            switch (action) {
                case "edit":
                    showForm(request, response);
                    break;
                case "delete":
                    deleteUser(request, response);
                    break;
                default:
                    listUsers(request, response);
                    break;
            }
        } else {
            listUsers(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        
        if (pathInfo != null && "/save".equals(pathInfo)) {
            saveUser(request, response);
        } else {
            // Fallback: xử lý như save
            saveUser(request, response);
        }
    }

    private void listUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        System.out.println("Servlet đang chuyển dữ liệu sang JSP...");
        
        // Get all users from DAO
        List<User> userList = userDAO.getAllUsers();
        
        // Kiểm tra null và khởi tạo ArrayList rỗng nếu cần
        if (userList == null) {
            System.out.println("WARNING: userList là null, khởi tạo ArrayList rỗng");
            userList = new java.util.ArrayList<>();
        }
        
        System.out.println("Servlet nhận được " + userList.size() + " users từ DAO");
        
        // Set attribute for JSP
        request.setAttribute("userList", userList);
        
        // Forward to JSP view
        request.getRequestDispatcher("/admin/User/manage-users.jsp").forward(request, response);
    }

    private void showForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                User user = userDAO.getUserById(id);
                if (user != null) {
                    request.setAttribute("user", user);
                } else {
                    request.setAttribute("errorMessage", "Người dùng không tồn tại");
                }
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "ID người dùng không hợp lệ");
            }
        }
        request.getRequestDispatcher("/admin/User/form.jsp").forward(request, response);
    }

    private void deleteUser(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                userDAO.deleteUser(id);
            } catch (NumberFormatException e) {
                // Ignore invalid ID
            }
        }
        response.sendRedirect(request.getContextPath() + "/manage-users");
    }

    private void saveUser(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        request.setCharacterEncoding("UTF-8");
        
        String idStr = request.getParameter("id");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        String role = request.getParameter("role");

        int id = 0;
        if (idStr != null && !idStr.isEmpty()) {
            try {
                id = Integer.parseInt(idStr);
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "ID không hợp lệ");
                request.getRequestDispatcher("/admin/User/form.jsp").forward(request, response);
                return;
            }
        }

        // Validation
        if (username == null || username.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Vui lòng điền đầy đủ thông tin");
            if (id > 0) {
                User user = userDAO.getUserById(id);
                request.setAttribute("user", user);
            }
            request.getRequestDispatcher("/admin/User/form.jsp").forward(request, response);
            return;
        }

        User user = new User(id, username, password, email, role != null ? role : "user");

        boolean success;
        if (id > 0) {
            System.out.println("=== BẮT ĐẦU CẬP NHẬT USER ID=" + id + " ===");
            success = userDAO.updateUser(user);
            System.out.println("=== KẾT QUẢ CẬP NHẬT: " + (success ? "THÀNH CÔNG" : "THẤT BẠI") + " ===");
        } else {
            // Kiểm tra username/email đã tồn tại chưa
            if (userDAO.checkUsernameExists(username)) {
                request.setAttribute("errorMessage", "Tên đăng nhập đã tồn tại");
                request.getRequestDispatcher("/admin/User/form.jsp").forward(request, response);
                return;
            }
            if (userDAO.checkEmailExists(email)) {
                request.setAttribute("errorMessage", "Email đã tồn tại");
                request.getRequestDispatcher("/admin/User/form.jsp").forward(request, response);
                return;
            }
            success = userDAO.addUser(user);
        }

        if (success) {
            response.sendRedirect(request.getContextPath() + "/manage-users");
        } else {
            request.setAttribute("errorMessage", "Lỗi khi lưu dữ liệu");
            request.setAttribute("user", user);
            request.getRequestDispatcher("/admin/User/form.jsp").forward(request, response);
        }
    }
}
