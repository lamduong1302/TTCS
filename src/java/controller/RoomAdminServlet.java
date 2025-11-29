package controller;

import dao.RoomDAO;
import dao.CinemaDAO;
import model.Room;
import model.Cinema;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/room/*")
public class RoomAdminServlet extends HttpServlet {

    private RoomDAO roomDAO = new RoomDAO();
    private CinemaDAO cinemaDAO = new CinemaDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        
        String action = request.getPathInfo();
        if (action == null) action = "/list";

        switch(action) {
            case "/list":
                listRooms(request, response);
                break;
            case "/form":
                showForm(request, response);
                break;
            case "/delete":
                deleteRoom(request, response);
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
            saveRoom(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void listRooms(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        List<Room> rooms = roomDAO.getAllRooms();
        request.setAttribute("rooms", rooms);
        request.getRequestDispatcher("/admin/room/list.jsp").forward(request, response);
    }

    private void showForm(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        List<Cinema> cinemas = cinemaDAO.getAllCinemas();
        request.setAttribute("cinemas", cinemas);
        
        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            int id = Integer.parseInt(idStr);
            Room room = roomDAO.getRoomById(id);
            request.setAttribute("room", room);
        }
        request.getRequestDispatcher("/admin/room/form.jsp").forward(request, response);
    }

    private void saveRoom(HttpServletRequest request, HttpServletResponse response)
        throws IOException {
        String idStr = request.getParameter("id");
        Room room = new Room();
        
        if (idStr != null && !idStr.isEmpty()) {
            room.setId(Integer.parseInt(idStr));
        }
        
        room.setCinemaId(Integer.parseInt(request.getParameter("cinemaId")));
        room.setRoomName(request.getParameter("roomName"));
        room.setTotalSeats(Integer.parseInt(request.getParameter("totalSeats")));
        room.setSeatLayout(request.getParameter("seatLayout"));
        room.setStatus(request.getParameter("status") != null ? request.getParameter("status") : "active");

        boolean success;
        if (room.getId() > 0) {
            success = roomDAO.updateRoom(room);
        } else {
            success = roomDAO.addRoom(room);
        }

        if (success) {
            response.sendRedirect(request.getContextPath() + "/admin/room/list");
        } else {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    private void deleteRoom(HttpServletRequest request, HttpServletResponse response)
        throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean success = roomDAO.deleteRoom(id);
        if (success) {
            response.sendRedirect(request.getContextPath() + "/admin/cinema/list");
        } else {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
