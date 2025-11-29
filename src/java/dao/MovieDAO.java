package dao;

import static dao.DBConnect.getConnection;
import java.sql.*;
import java.util.*;
import model.Movie;

public class MovieDAO {
    public boolean addMovie(Movie movie) {
        String sql = "INSERT INTO movies (title, genre, director, release_year, release_date, poster_url, description, views, trailer_url, main_actors, duration) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, movie.getTitle());
            ps.setString(2, movie.getGenre());
            ps.setString(3, movie.getDirector());
            ps.setInt(4, movie.getReleaseYear());
            ps.setString(5, movie.getReleaseDate());
            ps.setString(6, movie.getPosterUrl());
            ps.setString(7, movie.getDescription());
            ps.setInt(8, movie.getViews());
            ps.setString(9, movie.getTrailerUrl());
            ps.setString(10, movie.getMainActors());
            ps.setInt(11, movie.getDuration());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public void incrementViews(int movieId) {
        String sql = "UPDATE movies SET views = views + 1 WHERE id = ?";
        try (Connection conn = getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, movieId);
            stmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public boolean updateMovie(Movie movie) {
        String sql = "UPDATE movies SET title=?, genre=?, director=?, release_year=?, release_date=?, poster_url=?, description=?, views=?, trailer_url=?, main_actors=?, duration=? WHERE id=?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, movie.getTitle());
            ps.setString(2, movie.getGenre());
            ps.setString(3, movie.getDirector());
            ps.setInt(4, movie.getReleaseYear());
            ps.setString(5, movie.getReleaseDate());
            ps.setString(6, movie.getPosterUrl());
            ps.setString(7, movie.getDescription());
            ps.setInt(8, movie.getViews());
            ps.setString(9, movie.getTrailerUrl());
            ps.setString(10, movie.getMainActors());
            ps.setInt(11, movie.getDuration());
            ps.setInt(12, movie.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteMovie(int id) {
        String sql = "DELETE FROM movies WHERE id=?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Movie> getAllMovies() {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM movies";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Movie m = extractMovieFromResultSet(rs);
                list.add(m);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    private Movie extractMovieFromResultSet(ResultSet rs) throws SQLException {
        // Đọc duration - xử lý cả NULL và trường hợp cột không tồn tại
        int duration = 0;
        try {
            // Kiểm tra xem cột có tồn tại không
            try {
                rs.findColumn("duration");
                // Cột tồn tại, đọc giá trị
                int dur = rs.getInt("duration");
                if (!rs.wasNull()) {
                    duration = dur;
                }
            } catch (SQLException e) {
                // Cột không tồn tại, dùng giá trị mặc định 0
                duration = 0;
            }
        } catch (Exception e) {
            // Lỗi khác, dùng giá trị mặc định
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

    public List<Movie> getMoviesByGenre(String genre) {
        if (genre == null || genre.trim().isEmpty()) {
            return getAllMovies(); 
        }

        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM movies WHERE genre = ?";
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, genre);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Movie m = extractMovieFromResultSet(rs);
                    list.add(m);
                }
            }
        } catch (Exception e) {
            System.err.println("Error in getMoviesByGenre: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }


    public Movie getMovieById(int id) {
        Movie movie = null;
        String sql = "SELECT * FROM movies WHERE id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    movie = extractMovieFromResultSet(rs);
                }
            }
        } catch (Exception e) {
            System.err.println("Error in getMovieById: " + e.getMessage());
            e.printStackTrace();
        }
        return movie;
    }

    public List<Movie> getMoviesByGenreExcludeId(String genre, int excludeId) {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM movies WHERE genre = ? AND id <> ? LIMIT 4";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, genre);
            ps.setInt(2, excludeId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Movie movie = extractMovieFromResultSet(rs);
                    list.add(movie);
                }
            }
        } catch (Exception e) {
            System.err.println("Error in getMoviesByGenreExcludeId: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }


    public List<Movie> getFeaturedMovies(int limit) {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM movies ORDER BY views DESC LIMIT ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Movie m = extractMovieFromResultSet(rs);
                    list.add(m);
                }
            }
        } catch (Exception e) {
            System.err.println("Error in getFeaturedMovies: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    public List<Movie> getNewMovies(int limit) {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM movies ORDER BY STR_TO_DATE(release_date, '%Y-%m-%d') DESC LIMIT ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Movie m = extractMovieFromResultSet(rs);
                    list.add(m);
                }
            }
        } catch (Exception e) {
            System.err.println("Error in getNewMovies: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    public List<Movie> searchMovies(String keyword, String genre, String sort) {
        List<Movie> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM movies WHERE 1=1 ");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append("AND (title LIKE ? OR director LIKE ? OR genre LIKE ?) ");
            String kw = "%" + keyword.trim() + "%";
            params.add(kw);
            params.add(kw);
            params.add(kw);
        }

        if (genre != null && !genre.trim().isEmpty()) {
            sql.append("AND genre = ? ");
            params.add(genre.trim());
        }

        switch (sort != null ? sort.toLowerCase() : "") {
            case "latest":
                sql.append("ORDER BY STR_TO_DATE(release_date, '%Y-%m-%d') DESC ");
                break;
            case "views":
                sql.append("ORDER BY views DESC ");
                break;
            case "title":
                sql.append("ORDER BY title ASC ");
                break;
            default:
                sql.append("ORDER BY id DESC ");
        }

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Movie m = extractMovieFromResultSet(rs);
                    list.add(m);
                }
            }
        } catch (Exception e) {
            System.err.println("Error in searchMovies: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    public List<Movie> getLatestMovies(int offset, int limit) {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM movies ORDER BY STR_TO_DATE(release_date, '%Y-%m-%d') DESC LIMIT ? OFFSET ?";
        try (Connection conn = getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ps.setInt(2, offset);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Movie m = extractMovieFromResultSet(rs);
                    list.add(m);
                }
            }
        } catch (Exception e) {
            System.err.println("Error in getLatestMovies: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    public int countAllMovies() {
        String sql = "SELECT COUNT(*) FROM movies";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            System.err.println("Error in countAllMovies: " + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }
}
