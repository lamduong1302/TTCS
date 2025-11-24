package controller;

import dao.MovieDAO;
import model.Movie;
import model.User;  
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.List;

@WebServlet("/movies")
public class MovieServlet extends HttpServlet {

    private MovieDAO movieDAO;

    @Override
    public void init() {
        movieDAO = new MovieDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        if (user == null || !user.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/home.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "list":
                listMovies(request, response);
                break;

            case "add":
                request.getRequestDispatcher("/admin/Movie/form.jsp").forward(request, response);
                break;

            case "edit":
                showEditForm(request, response);
                break;

            case "delete":
                deleteMovie(request, response);
                break;

            default:
                listMovies(request, response);
                break;
        }
    }

    private void listMovies(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Movie> movies = movieDAO.getAllMovies();
        request.setAttribute("movies", movies);
        request.getRequestDispatcher("/admin/Movie/list.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Movie movie = movieDAO.getMovieById(id);
        request.setAttribute("movie", movie);
        request.getRequestDispatcher("/admin/Movie/form.jsp").forward(request, response);
    }

    private void deleteMovie(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        movieDAO.deleteMovie(id);
        response.sendRedirect("movies?action=list");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        if (user == null || !user.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/home.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("create".equals(action)) {
            Movie movie = new Movie();
            movie.setTitle(request.getParameter("title"));
            movie.setGenre(request.getParameter("genre"));
            movie.setDirector(request.getParameter("director"));
            movie.setReleaseYear(Integer.parseInt(request.getParameter("releaseYear")));
            movie.setReleaseDate(request.getParameter("releaseDate"));  // nhớ set releaseDate nếu có trường này
            movie.setDescription(request.getParameter("description"));
            movie.setPosterUrl(request.getParameter("posterUrl"));
            movie.setViews(0); 
            movie.setTrailerUrl(request.getParameter("trailerUrl"));
            movie.setMainActors(request.getParameter("mainActors"));
            try {
                movie.setPriceStandard(new java.math.BigDecimal(request.getParameter("priceStandard")));
            } catch (Exception e) {
                movie.setPriceStandard(java.math.BigDecimal.ZERO);
            }

            movieDAO.addMovie(movie);
            response.sendRedirect("movies?action=list");

        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Movie movie = new Movie();
            movie.setId(id);
            movie.setTitle(request.getParameter("title"));
            movie.setGenre(request.getParameter("genre"));
            movie.setDirector(request.getParameter("director"));
            movie.setReleaseYear(Integer.parseInt(request.getParameter("releaseYear")));
            movie.setReleaseDate(request.getParameter("releaseDate"));
            movie.setDescription(request.getParameter("description"));
            movie.setPosterUrl(request.getParameter("posterUrl"));
            try {
                movie.setViews(Integer.parseInt(request.getParameter("views")));
            } catch (Exception e) {
                movie.setViews(0);
            }
            movie.setTrailerUrl(request.getParameter("trailerUrl"));
            movie.setMainActors(request.getParameter("mainActors"));
            try {
                movie.setPriceStandard(new java.math.BigDecimal(request.getParameter("priceStandard")));
            } catch (Exception e) {
                movie.setPriceStandard(java.math.BigDecimal.ZERO);
            }

            movieDAO.updateMovie(movie);
            response.sendRedirect("movies?action=list");
        }
    }
}
