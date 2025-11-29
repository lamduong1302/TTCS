package controller;

import dao.CinemaDAO;
import model.Cinema;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/cinema/*")
public class CinemaAdminServlet extends HttpServlet {

    private CinemaDAO cinemaDAO = new CinemaDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        
        String action = request.getPathInfo();
        if (action == null) action = "/list";

        switch(action) {
            case "/list":
                listCinemas(request, response);
                break;
            case "/form":
                showForm(request, response);
                break;
            case "/delete":
                deleteCinema(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        String action = request.getPathInfo();
        if ("/save".equals(action)) {
            saveCinema(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void listCinemas(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        List<Cinema> cinemas = cinemaDAO.getAllCinemas();
        request.setAttribute("cinemas", cinemas);
        request.getRequestDispatcher("/admin/cinema/list.jsp").forward(request, response);
    }

    private void showForm(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            int id = Integer.parseInt(idStr);
            Cinema cinema = cinemaDAO.getCinemaById(id);
            request.setAttribute("cinema", cinema);
        }
        request.getRequestDispatcher("/admin/cinema/form.jsp").forward(request, response);
    }

    private void saveCinema(HttpServletRequest request, HttpServletResponse response)
        throws IOException {
        String idStr = request.getParameter("id");
        Cinema cinema = new Cinema();
        
        if (idStr != null && !idStr.isEmpty()) {
            cinema.setId(Integer.parseInt(idStr));
        }
        
        cinema.setName(request.getParameter("name"));
        cinema.setAddress(request.getParameter("address"));
        cinema.setPhone(request.getParameter("phone"));
        cinema.setEmail(request.getParameter("email"));
        cinema.setStatus(request.getParameter("status") != null ? request.getParameter("status") : "active");

        boolean success;
        if (cinema.getId() > 0) {
            success = cinemaDAO.updateCinema(cinema);
        } else {
            success = cinemaDAO.addCinema(cinema);
        }

        if (success) {
            response.sendRedirect(request.getContextPath() + "/admin/cinema/list");
        } else {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    private void deleteCinema(HttpServletRequest request, HttpServletResponse response)
        throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean success = cinemaDAO.deleteCinema(id);
        if (success) {
            response.sendRedirect(request.getContextPath() + "/admin/cinema/list");
        } else {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
