package controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import dao.SeatDAO;
import dao.ShowtimeSeatDAO;
import model.Seat;
import model.ShowtimeSeat;
import util.JsonUtil;

@WebServlet("/SeatSelectionServlet")
public class SeatSelectionServlet extends HttpServlet {
    
    private SeatDAO seatDAO = new SeatDAO();
    private ShowtimeSeatDAO showtimeSeatDAO = new ShowtimeSeatDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            int showtimeId = Integer.parseInt(request.getParameter("showtimeId"));
            int roomId = Integer.parseInt(request.getParameter("roomId"));
            
            System.out.println("Loading seats for showtimeId=" + showtimeId + ", roomId=" + roomId);
            
            // Lấy danh sách ghế trong phòng
            List<Seat> allSeats = seatDAO.getSeatsByRoomId(roomId);
            System.out.println("Found " + (allSeats != null ? allSeats.size() : 0) + " seats in room");
            
            // Lấy trạng thái ghế cho suất chiếu này
            List<ShowtimeSeat> showtimeSeats = showtimeSeatDAO.getShowtimeSeatsByShowtimeId(showtimeId);
            System.out.println("Found " + (showtimeSeats != null ? showtimeSeats.size() : 0) + " showtime_seats records");
            
            // Tạo map để tra cứu nhanh trạng thái ghế
            Map<Integer, String> seatStatusMap = new HashMap<>();
            if (showtimeSeats != null) {
                for (ShowtimeSeat ss : showtimeSeats) {
                    seatStatusMap.put(ss.getSeatId(), ss.getStatus());
                }
            }
            
            // Nếu chưa có showtime_seats, tất cả ghế mặc định là 'available'
            if (allSeats != null) {
                for (Seat seat : allSeats) {
                    if (!seatStatusMap.containsKey(seat.getId())) {
                        seatStatusMap.put(seat.getId(), "available");
                    }
                }
            }
            
            // Tạo response với thông tin ghế và trạng thái
            Map<String, Object> result = new HashMap<>();
            result.put("seats", allSeats != null ? allSeats : new java.util.ArrayList<>());
            result.put("seatStatus", seatStatusMap);
            
            String json = JsonUtil.toJson(result);
            System.out.println("Sending JSON response (length: " + json.length() + ")");
            out.print(json);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            String errorMsg = e.getMessage() != null ? e.getMessage().replace("\"", "\\\"") : "Unknown error";
            out.print("{\"error\": \"" + errorMsg + "\"}");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        String action = request.getParameter("action");
        
        try {
            if ("checkSeats".equals(action)) {
                // Kiểm tra ghế có còn trống không
                int showtimeId = Integer.parseInt(request.getParameter("showtimeId"));
                String[] seatIds = request.getParameterValues("seatIds");
                
                boolean allAvailable = true;
                Map<String, Boolean> seatAvailability = new HashMap<>();
                
                for (String seatIdStr : seatIds) {
                    int seatId = Integer.parseInt(seatIdStr);
                    ShowtimeSeat showtimeSeat = showtimeSeatDAO.getShowtimeSeatByShowtimeAndSeat(showtimeId, seatId);
                    
                    boolean available = (showtimeSeat == null || 
                                        "available".equals(showtimeSeat.getStatus()) ||
                                        (showtimeSeat.isReservationExpired()));
                    seatAvailability.put(seatIdStr, available);
                    if (!available) {
                        allAvailable = false;
                    }
                }
                
                Map<String, Object> result = new HashMap<>();
                result.put("allAvailable", allAvailable);
                result.put("seatAvailability", seatAvailability);
                
                out.print(JsonUtil.toJson(result));
                
            } else if ("reserveSeats".equals(action)) {
                // Tạm thời giữ ghế (reserve)
                int showtimeId = Integer.parseInt(request.getParameter("showtimeId"));
                String[] seatIds = request.getParameterValues("seatIds");
                int minutesToReserve = 15; // Giữ ghế trong 15 phút
                
                boolean success = true;
                for (String seatIdStr : seatIds) {
                    int seatId = Integer.parseInt(seatIdStr);
                    if (!showtimeSeatDAO.reserveSeat(showtimeId, seatId, minutesToReserve)) {
                        success = false;
                    }
                }
                
                Map<String, Object> result = new HashMap<>();
                result.put("success", success);
                out.print(JsonUtil.toJson(result));
                
            } else {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"error\": \"Invalid action\"}");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"error\": \"" + e.getMessage() + "\"}");
        }
    }
}

