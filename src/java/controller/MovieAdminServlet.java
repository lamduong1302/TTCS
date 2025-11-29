package controller;

import dao.MovieDAO;
import model.Movie;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/movie/*")
public class MovieAdminServlet extends HttpServlet {

    private MovieDAO movieDAO = new MovieDAO();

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
        
        String action = request.getPathInfo();
        if (action == null) action = "/list";

        switch(action) {
            case "/list":
                listMovies(request, response);
                break;
            case "/form":
                showForm(request, response);
                break;
            case "/delete":
                deleteMovie(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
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
            saveMovie(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void listMovies(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        List<Movie> movies = movieDAO.getAllMovies();
        request.setAttribute("movies", movies);
        request.getRequestDispatcher("/admin/Movie/list.jsp").forward(request, response);
    }

    private void showForm(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                Movie movie = movieDAO.getMovieById(id);
                if (movie != null) {
                    request.setAttribute("movie", movie);
                } else {
                    request.setAttribute("errorMessage", "Phim không tồn tại");
                }
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "ID phim không hợp lệ");
            }
        }
        request.getRequestDispatcher("/admin/Movie/form.jsp").forward(request, response);
    }

    private void deleteMovie(HttpServletRequest request, HttpServletResponse response)
        throws IOException {
        String idStr = request.getParameter("id");
        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                movieDAO.deleteMovie(id);
            } catch (NumberFormatException ignored) {}
        }
        response.sendRedirect(request.getContextPath() + "/admin/movie/list");
    }

    private void saveMovie(HttpServletRequest request, HttpServletResponse response)
        throws IOException, ServletException {
        request.setCharacterEncoding("UTF-8");
        String idStr = request.getParameter("id");
        String title = request.getParameter("title");
        String genre = request.getParameter("genre");
        String director = request.getParameter("director");
        String releaseYearStr = request.getParameter("releaseYear");
        String releaseDate = request.getParameter("releaseDate");
        
        // Parse id first for error handling
        int id = 0;
        if (idStr != null && !idStr.isEmpty()) {
            try {
                id = Integer.parseInt(idStr);
            } catch (NumberFormatException e) {
                // Will be handled later
            }
        }
        
        // Validate release year and release date match
        if (releaseYearStr != null && !releaseYearStr.isEmpty() && 
            releaseDate != null && !releaseDate.isEmpty()) {
            try {
                int releaseYear = Integer.parseInt(releaseYearStr);
                java.time.LocalDate date = java.time.LocalDate.parse(releaseDate);
                if (date.getYear() != releaseYear) {
                    request.setAttribute("errorMessage", "Năm trong ngày phát hành (" + date.getYear() + 
                        ") phải khớp với năm phát hành đã nhập (" + releaseYear + ").");
                    if (id > 0) {
                        Movie existingMovie = movieDAO.getMovieById(id);
                        request.setAttribute("movie", existingMovie);
                    }
                    request.getRequestDispatcher("/admin/Movie/form.jsp").forward(request, response);
                    return;
                }
            } catch (Exception e) {
                // If parsing fails, continue with validation
            }
        }
        String posterUrl = request.getParameter("posterUrl");
        String description = request.getParameter("description");
        String viewsStr = request.getParameter("views");
        String trailerUrl = request.getParameter("trailerUrl");
        String mainActors = request.getParameter("mainActors");
        String durationStr = request.getParameter("duration");

        // Validate or parse params
        int releaseYear = 0;
        int views = 0;
        int duration = 0;
        try {
            if (idStr != null && !idStr.isEmpty())
                id = Integer.parseInt(idStr);
            if (releaseYearStr != null && !releaseYearStr.isEmpty())
                releaseYear = Integer.parseInt(releaseYearStr);
            if (viewsStr != null && !viewsStr.isEmpty())
                views = Integer.parseInt(viewsStr);
            if (durationStr != null && !durationStr.isEmpty())
                duration = Integer.parseInt(durationStr);
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Dữ liệu nhập không hợp lệ: " + e.getMessage());
            if (id > 0) {
                Movie existingMovie = movieDAO.getMovieById(id);
                request.setAttribute("movie", existingMovie);
            }
            request.getRequestDispatcher("/admin/Movie/form.jsp").forward(request, response);
            return;
        }

        Movie movie = new Movie(id, title, genre, director, releaseYear, releaseDate,
            posterUrl, description, views, trailerUrl, mainActors, duration);

        boolean success;
        if (id > 0) {
            success = movieDAO.updateMovie(movie);
        } else {
            success = movieDAO.addMovie(movie);
        }

        if (success) {
            response.sendRedirect(request.getContextPath() + "/admin/movie/list");
        } else {
            request.setAttribute("errorMessage", "Lỗi khi lưu dữ liệu");
            request.setAttribute("movie", movie);
            request.getRequestDispatcher("/admin/Movie/form.jsp").forward(request, response);
        }
    }
}
