package controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import dao.ShowtimeDAO;
import dao.CinemaDAO;
import dao.RoomDAO;
import model.Showtime;
import model.Cinema;
import model.Room;
import util.JsonUtil;

@WebServlet("/ShowtimeServlet")
public class ShowtimeServlet extends HttpServlet {
    
    private ShowtimeDAO showtimeDAO = new ShowtimeDAO();
    private CinemaDAO cinemaDAO = new CinemaDAO();
    private RoomDAO roomDAO = new RoomDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        String action = request.getParameter("action");
        
        try {
            if ("getCinemas".equals(action)) {
                // Lấy danh sách rạp
                System.out.println("Loading cinemas...");
                List<Cinema> cinemas = cinemaDAO.getActiveCinemas();
                System.out.println("Found " + (cinemas != null ? cinemas.size() : 0) + " cinemas");
                String json = JsonUtil.toJson(cinemas != null ? cinemas : new java.util.ArrayList<>());
                System.out.println("Sending JSON (length: " + json.length() + ")");
                out.print(json);
                
            } else if ("getRooms".equals(action)) {
                // Lấy danh sách phòng theo rạp
                try {
                    String cinemaIdParam = request.getParameter("cinemaId");
                    System.out.println("Received cinemaId parameter: '" + cinemaIdParam + "'");
                    
                    if (cinemaIdParam == null || cinemaIdParam.trim().isEmpty()) {
                        System.err.println("cinemaId parameter is missing or empty");
                        response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                        out.print("{\"error\": \"cinemaId parameter is required\"}");
                        return;
                    }
                    
                    int cinemaId = Integer.parseInt(cinemaIdParam.trim());
                    System.out.println("Loading rooms for cinemaId=" + cinemaId);
                    
                    List<Room> rooms = roomDAO.getRoomsByCinemaId(cinemaId);
                    System.out.println("Found " + (rooms != null ? rooms.size() : 0) + " rooms");
                    
                    if (rooms == null) {
                        rooms = new java.util.ArrayList<>();
                    }
                    
                    String json = JsonUtil.toJson(rooms);
                    System.out.println("Sending JSON (length: " + json.length() + ")");
                    System.out.println("JSON preview: " + (json.length() > 200 ? json.substring(0, 200) + "..." : json));
                    out.print(json);
                } catch (NumberFormatException e) {
                    System.err.println("Invalid cinemaId parameter: '" + request.getParameter("cinemaId") + "'");
                    e.printStackTrace();
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.print("{\"error\": \"Invalid cinemaId parameter: must be a number\"}");
                } catch (Exception e) {
                    System.err.println("Error in getRooms: " + e.getMessage());
                    e.printStackTrace();
                    response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                    String errorMsg = e.getMessage() != null ? e.getMessage().replace("\"", "\\\"").replace("\n", " ") : "Unknown error";
                    out.print("{\"error\": \"" + errorMsg + "\"}");
                }
                
            } else if ("getShowtimes".equals(action)) {
                // Lấy danh sách suất chiếu
                int movieId = Integer.parseInt(request.getParameter("movieId"));
                String roomIdParam = request.getParameter("roomId");
                int cinemaId = Integer.parseInt(request.getParameter("cinemaId"));
                
                System.out.println("Loading showtimes for movieId=" + movieId + ", cinemaId=" + cinemaId + 
                                 (roomIdParam != null ? ", roomId=" + roomIdParam : ""));
                
                List<Showtime> showtimes;
                if (roomIdParam != null && !roomIdParam.isEmpty()) {
                    int roomId = Integer.parseInt(roomIdParam);
                    showtimes = showtimeDAO.getShowtimesByMovieAndCinemaAndRoom(movieId, cinemaId, roomId);
                } else if (cinemaId > 0) {
                    showtimes = showtimeDAO.getShowtimesByMovieAndCinema(movieId, cinemaId);
                } else {
                    showtimes = showtimeDAO.getShowtimesByMovieId(movieId);
                }
                
                System.out.println("Found " + (showtimes != null ? showtimes.size() : 0) + " showtimes");
                String json = JsonUtil.toJson(showtimes != null ? showtimes : new java.util.ArrayList<>());
                System.out.println("Sending JSON (length: " + json.length() + ")");
                out.print(json);
                
            } else {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"error\": \"Invalid action\"}");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            String errorMsg = e.getMessage() != null ? e.getMessage().replace("\"", "\\\"") : "Unknown error";
            out.print("{\"error\": \"" + errorMsg + "\"}");
        }
    }
}

