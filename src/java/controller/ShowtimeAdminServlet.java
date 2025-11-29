package controller;

import dao.ShowtimeDAO;
import dao.MovieDAO;
import dao.CinemaDAO;
import dao.RoomDAO;
import model.Showtime;
import model.Movie;
import model.Cinema;
import model.Room;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Time;
import java.util.List;
import java.util.Map;

@WebServlet("/admin/showtime/*")
public class ShowtimeAdminServlet extends HttpServlet {

    private ShowtimeDAO showtimeDAO = new ShowtimeDAO();
    private MovieDAO movieDAO = new MovieDAO();
    private CinemaDAO cinemaDAO = new CinemaDAO();
    private RoomDAO roomDAO = new RoomDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        
        // Check admin authentication
        HttpSession session = request.getSession();
        model.User admin = (model.User) session.getAttribute("user");
        if (admin == null || !admin.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String pathInfo = request.getPathInfo();
        String action = pathInfo;
        
        // Handle root path or null
        if (action == null || action.isEmpty() || action.equals("/")) {
            action = "/list";
        }
        
        // Handle .jsp extension (in case someone accesses /list.jsp directly)
        if (action.endsWith(".jsp")) {
            action = action.substring(0, action.length() - 4);
        }
        
        System.out.println("ShowtimeAdminServlet - PathInfo: " + pathInfo + ", Action: " + action);

        switch(action) {
            case "/list":
                listShowtimes(request, response);
                break;
            case "/form":
                showForm(request, response);
                break;
            case "/delete":
                deleteShowtime(request, response);
                break;
            default:
                System.err.println("Unknown action: " + action);
                // Try to forward to list if it's a JSP request
                if (action.contains("list")) {
                    listShowtimes(request, response);
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Action not found: " + action);
                }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        // Check admin authentication
        HttpSession session = request.getSession();
        model.User admin = (model.User) session.getAttribute("user");
        if (admin == null || !admin.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String action = request.getPathInfo();
        if ("/save".equals(action)) {
            saveShowtime(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void listShowtimes(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        // Initialize maps first to ensure they're always set
        Map<Integer, model.Movie> movieMap = new java.util.HashMap<>();
        Map<Integer, model.Cinema> cinemaMap = new java.util.HashMap<>();
        Map<Integer, model.Room> roomMap = new java.util.HashMap<>();
        List<Showtime> showtimes = new java.util.ArrayList<>();
        
        try {
            System.out.println("ShowtimeAdminServlet - Starting to load showtimes...");
            showtimes = showtimeDAO.getAllShowtimes();
            if (showtimes == null) {
                System.out.println("ShowtimeAdminServlet - getAllShowtimes returned null");
                showtimes = new java.util.ArrayList<>();
            }
            
            System.out.println("ShowtimeAdminServlet - Loaded " + showtimes.size() + " showtimes from DB");
            
            // Load related data (Movie, Cinema, Room) in servlet, not in JSP
            MovieDAO movieDAO = new MovieDAO();
            CinemaDAO cinemaDAO = new CinemaDAO();
            RoomDAO roomDAO = new RoomDAO();
            
            // Load related data with error handling
            for (Showtime st : showtimes) {
                try {
                    if (st.getMovieId() > 0 && !movieMap.containsKey(st.getMovieId())) {
                        model.Movie movie = movieDAO.getMovieById(st.getMovieId());
                        if (movie != null) {
                            movieMap.put(st.getMovieId(), movie);
                        }
                    }
                } catch (Exception e) {
                    System.err.println("Error loading movie for showtime " + st.getId() + ": " + e.getMessage());
                }
                
                try {
                    if (st.getCinemaId() > 0 && !cinemaMap.containsKey(st.getCinemaId())) {
                        model.Cinema cinema = cinemaDAO.getCinemaById(st.getCinemaId());
                        if (cinema != null) {
                            cinemaMap.put(st.getCinemaId(), cinema);
                        }
                    }
                } catch (Exception e) {
                    System.err.println("Error loading cinema for showtime " + st.getId() + ": " + e.getMessage());
                }
                
                try {
                    if (st.getRoomId() > 0 && !roomMap.containsKey(st.getRoomId())) {
                        model.Room room = roomDAO.getRoomById(st.getRoomId());
                        if (room != null) {
                            roomMap.put(st.getRoomId(), room);
                        }
                    }
                } catch (Exception e) {
                    System.err.println("Error loading room for showtime " + st.getId() + ": " + e.getMessage());
                }
            }
            
            // Always set attributes, even if maps are empty
            request.setAttribute("showtimes", showtimes);
            request.setAttribute("movieMap", movieMap);
            request.setAttribute("cinemaMap", cinemaMap);
            request.setAttribute("roomMap", roomMap);
            
            System.out.println("ShowtimeAdminServlet - Loaded " + showtimes.size() + " showtimes");
            System.out.println("ShowtimeAdminServlet - movieMap size: " + movieMap.size());
            System.out.println("ShowtimeAdminServlet - cinemaMap size: " + cinemaMap.size());
            System.out.println("ShowtimeAdminServlet - roomMap size: " + roomMap.size());
            
            String jspPath = "/admin/showtime/list.jsp";
            System.out.println("Forwarding to JSP: " + jspPath);
            request.getRequestDispatcher(jspPath).forward(request, response);
        } catch (Exception e) {
            System.err.println("ShowtimeAdminServlet ERROR: " + e.getClass().getName() + ": " + e.getMessage());
            e.printStackTrace();
            
            String errorMsg = "Lỗi khi tải danh sách suất chiếu";
            if (e.getMessage() != null) {
                errorMsg += ": " + e.getMessage();
            }
            
            // Always set attributes even on error
            request.setAttribute("errorMessage", errorMsg);
            request.setAttribute("showtimes", new java.util.ArrayList<>());
            request.setAttribute("movieMap", new java.util.HashMap<>());
            request.setAttribute("cinemaMap", new java.util.HashMap<>());
            request.setAttribute("roomMap", new java.util.HashMap<>());
            
            System.out.println("ShowtimeAdminServlet - Error handler: Set empty maps");
            try {
                request.getRequestDispatcher("/admin/showtime/list.jsp").forward(request, response);
            } catch (Exception ex) {
                ex.printStackTrace();
                // If forward fails, try redirect
                try {
                    response.sendRedirect(request.getContextPath() + "/admin/showtime/list?error=load_failed");
                } catch (IOException ioEx) {
                    ioEx.printStackTrace();
                    response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error loading showtime list");
                }
            }
        }
    }

    private void showForm(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        try {
            List<Movie> movies = movieDAO.getAllMovies();
            List<Cinema> cinemas = cinemaDAO.getAllCinemas();
            List<Room> rooms = roomDAO.getAllRooms();
            
            if (movies == null) movies = new java.util.ArrayList<>();
            if (cinemas == null) cinemas = new java.util.ArrayList<>();
            if (rooms == null) rooms = new java.util.ArrayList<>();
            
            request.setAttribute("movies", movies);
            request.setAttribute("cinemas", cinemas);
            request.setAttribute("rooms", rooms);
            
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) {
                try {
                    int id = Integer.parseInt(idStr);
                    Showtime showtime = showtimeDAO.getShowtimeById(id);
                    if (showtime != null) {
                        request.setAttribute("showtime", showtime);
                    } else {
                        request.setAttribute("errorMessage", "Không tìm thấy suất chiếu với ID: " + id);
                    }
                } catch (NumberFormatException e) {
                    request.setAttribute("errorMessage", "ID suất chiếu không hợp lệ.");
                }
            }
            request.getRequestDispatcher("/admin/showtime/form.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Lỗi khi tải form: " + e.getMessage());
            request.getRequestDispatcher("/admin/showtime/list.jsp").forward(request, response);
        }
    }

    private void saveShowtime(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        request.setCharacterEncoding("UTF-8");
        String idStr = request.getParameter("id");
        Showtime showtime = new Showtime();
        
        try {
            if (idStr != null && !idStr.isEmpty()) {
                showtime.setId(Integer.parseInt(idStr));
            }
            
            String movieIdStr = request.getParameter("movieId");
            String cinemaIdStr = request.getParameter("cinemaId");
            String roomIdStr = request.getParameter("roomId");
            String showDateStr = request.getParameter("showDate");
            String showTimeStr = request.getParameter("showTime");
            String priceStr = request.getParameter("price");
            String availableSeatsStr = request.getParameter("availableSeats");
            String statusStr = request.getParameter("status");
            
            if (movieIdStr == null || movieIdStr.isEmpty() ||
                cinemaIdStr == null || cinemaIdStr.isEmpty() ||
                roomIdStr == null || roomIdStr.isEmpty() ||
                showDateStr == null || showDateStr.isEmpty() ||
                showTimeStr == null || showTimeStr.isEmpty() ||
                priceStr == null || priceStr.isEmpty() ||
                availableSeatsStr == null || availableSeatsStr.isEmpty()) {
                request.setAttribute("errorMessage", "Vui lòng điền đầy đủ thông tin");
                showForm(request, response);
                return;
            }
            
            showtime.setMovieId(Integer.parseInt(movieIdStr));
            showtime.setCinemaId(Integer.parseInt(cinemaIdStr));
            showtime.setRoomId(Integer.parseInt(roomIdStr));
            
            // Validate and parse date
            try {
                showtime.setShowDate(Date.valueOf(showDateStr));
            } catch (IllegalArgumentException e) {
                request.setAttribute("errorMessage", "Ngày chiếu không hợp lệ. Vui lòng chọn ngày đúng định dạng.");
                showForm(request, response);
                return;
            }
            
            // Handle time format (HH:mm or HH:mm:ss)
            try {
                if (showTimeStr.length() == 5) {
                    showtime.setShowTime(Time.valueOf(showTimeStr + ":00"));
                } else if (showTimeStr.length() == 8) {
                    showtime.setShowTime(Time.valueOf(showTimeStr));
                } else {
                    throw new IllegalArgumentException("Invalid time format");
                }
            } catch (IllegalArgumentException e) {
                request.setAttribute("errorMessage", "Giờ chiếu không hợp lệ. Vui lòng nhập đúng định dạng HH:mm.");
                showForm(request, response);
                return;
            }
            
            // Validate and parse price
            try {
                BigDecimal price = new BigDecimal(priceStr);
                if (price.compareTo(BigDecimal.ZERO) < 0) {
                    throw new IllegalArgumentException("Price cannot be negative");
                }
                showtime.setPrice(price);
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Giá vé không hợp lệ. Vui lòng nhập số hợp lệ.");
                showForm(request, response);
                return;
            }
            
            // Validate and parse available seats
            try {
                int availableSeats = Integer.parseInt(availableSeatsStr);
                if (availableSeats < 0) {
                    throw new IllegalArgumentException("Available seats cannot be negative");
                }
                showtime.setAvailableSeats(availableSeats);
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Số ghế còn lại không hợp lệ. Vui lòng nhập số hợp lệ.");
                showForm(request, response);
                return;
            }
            
            showtime.setStatus(statusStr != null && !statusStr.isEmpty() ? statusStr : "active");

            boolean success;
            if (showtime.getId() > 0) {
                success = showtimeDAO.updateShowtime(showtime);
            } else {
                success = showtimeDAO.addShowtime(showtime);
            }

            if (success) {
                response.sendRedirect(request.getContextPath() + "/admin/showtime/list");
            } else {
                request.setAttribute("errorMessage", "Lỗi khi lưu dữ liệu");
                showForm(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Lỗi: " + e.getMessage());
            showForm(request, response);
        }
    }

    private void deleteShowtime(HttpServletRequest request, HttpServletResponse response)
        throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean success = showtimeDAO.deleteShowtime(id);
        if (success) {
            response.sendRedirect(request.getContextPath() + "/admin/showtime/list");
        } else {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
