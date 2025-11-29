package dao;

import static dao.DBConnect.getConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Showtime;
import model.Movie;

public class ShowtimeDAO {
    
    public boolean addShowtime(Showtime showtime) {
        String sql = "INSERT INTO showtimes (movie_id, cinema_id, room_id, show_date, show_time, price, available_seats, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtime.getMovieId());
            ps.setInt(2, showtime.getCinemaId());
            ps.setInt(3, showtime.getRoomId());
            ps.setDate(4, showtime.getShowDate());
            ps.setTime(5, showtime.getShowTime());
            ps.setBigDecimal(6, showtime.getPrice());
            ps.setInt(7, showtime.getAvailableSeats());
            ps.setString(8, showtime.getStatus());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updateShowtime(Showtime showtime) {
        String sql = "UPDATE showtimes SET movie_id=?, cinema_id=?, room_id=?, show_date=?, show_time=?, price=?, available_seats=?, status=? WHERE id=?";
        try (Connection conn = getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtime.getMovieId());
            ps.setInt(2, showtime.getCinemaId());
            ps.setInt(3, showtime.getRoomId());
            ps.setDate(4, showtime.getShowDate());
            ps.setTime(5, showtime.getShowTime());
            ps.setBigDecimal(6, showtime.getPrice());
            ps.setInt(7, showtime.getAvailableSeats());
            ps.setString(8, showtime.getStatus());
            ps.setInt(9, showtime.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteShowtime(int id) {
        String sql = "DELETE FROM showtimes WHERE id=?";
        try (Connection conn = getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public Showtime getShowtimeById(int id) {
        String sql = "SELECT * FROM showtimes WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractShowtimeFromResultSet(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public List<Showtime> getAllShowtimes() {
        List<Showtime> list = new ArrayList<>();
        String sql = "SELECT * FROM showtimes ORDER BY show_date, show_time";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(extractShowtimeFromResultSet(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public List<Showtime> getShowtimesByMovieId(int movieId) {
        List<Showtime> list = new ArrayList<>();
        String sql = "SELECT * FROM showtimes WHERE movie_id = ? AND status = 'active' ORDER BY show_date, show_time";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractShowtimeFromResultSet(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public List<Showtime> getShowtimesByCinemaId(int cinemaId) {
        List<Showtime> list = new ArrayList<>();
        String sql = "SELECT * FROM showtimes WHERE cinema_id = ? AND status = 'active' ORDER BY show_date, show_time";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, cinemaId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractShowtimeFromResultSet(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public List<Showtime> getShowtimesByMovieAndCinema(int movieId, int cinemaId) {
        List<Showtime> list = new ArrayList<>();
        String sql = "SELECT * FROM showtimes WHERE movie_id = ? AND cinema_id = ? AND status = 'active' ORDER BY show_date, show_time";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            ps.setInt(2, cinemaId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractShowtimeFromResultSet(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public List<Showtime> getShowtimesByMovieAndCinemaAndRoom(int movieId, int cinemaId, int roomId) {
        List<Showtime> list = new ArrayList<>();
        String sql = "SELECT * FROM showtimes WHERE movie_id = ? AND cinema_id = ? AND room_id = ? AND status = 'active' ORDER BY show_date, show_time";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            ps.setInt(2, cinemaId);
            ps.setInt(3, roomId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractShowtimeFromResultSet(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public boolean updateAvailableSeats(int showtimeId, int seats) {
        String sql = "UPDATE showtimes SET available_seats = ? WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, seats);
            ps.setInt(2, showtimeId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Movie> getMoviesWithShowtimeToday() {
        List<Movie> movies = new ArrayList<>();
        String sql = "SELECT DISTINCT m.* FROM movies m " +
                     "INNER JOIN showtimes st ON m.id = st.movie_id " +
                     "WHERE DATE(st.show_date) = CURDATE() " +
                     "AND st.status = 'active' " +
                     "ORDER BY m.title";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Movie movie = extractMovieFromResultSet(rs);
                movies.add(movie);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return movies;
    }
    
    public List<Showtime> getUpcomingShowtimesByMovieId(int movieId) {
        List<Showtime> list = new ArrayList<>();
        String sql = "SELECT * FROM showtimes " +
                     "WHERE movie_id = ? " +
                     "AND show_date >= CURDATE() " +
                     "AND show_date <= DATE_ADD(CURDATE(), INTERVAL 7 DAY) " +
                     "AND status = 'active' " +
                     "ORDER BY show_date, show_time";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractShowtimeFromResultSet(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    private Movie extractMovieFromResultSet(ResultSet rs) throws SQLException {
        int duration = 0;
        try {
            duration = rs.getInt("duration");
            if (rs.wasNull()) {
                duration = 0;
            }
        } catch (SQLException ignored) {
            duration = 0;
        }
        return new Movie(
            rs.getInt("id"),
            rs.getString("title"),
            rs.getString("genre"),
            rs.getString("director"),
            rs.getInt("release_year"),
            rs.getString("release_date"),
            rs.getString("poster_url"),
            rs.getString("description"),
            rs.getInt("views"),
            rs.getString("trailer_url"),
            rs.getString("main_actors"),
            duration
        );
    }
    
    private Showtime extractShowtimeFromResultSet(ResultSet rs) throws SQLException {
        return new Showtime(
            rs.getInt("id"),
            rs.getInt("movie_id"),
            rs.getInt("cinema_id"),
            rs.getInt("room_id"),
            rs.getDate("show_date"),
            rs.getTime("show_time"),
            rs.getBigDecimal("price"),
            rs.getInt("available_seats"),
            rs.getString("status")
        );
    }
}

