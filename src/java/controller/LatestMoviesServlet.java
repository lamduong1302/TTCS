package controller;

import dao.MovieDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import model.Movie;
import model.User;

@WebServlet("/latest-movie")
public class LatestMoviesServlet extends HttpServlet {
    private static final int MOVIES_PER_PAGE = 12;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return; 
        }
        String sort = request.getParameter("sort");
        if (sort == null || !sort.equals("latest")) {
            sort = "latest";
        }

        String pageParam = request.getParameter("page");
        int page = 1;
        if (pageParam != null) {
            try {
                page = Integer.parseInt(pageParam);
                if (page < 1) {
                    page = 1;
                }
            } catch (NumberFormatException ignored) {}
        }

        MovieDAO movieDAO = new MovieDAO();
        List<Movie> movies = new ArrayList<>();
        int totalMovies = 0;

        if ("latest".equals(sort)) {
            totalMovies = movieDAO.countAllMovies();
            movies = movieDAO.getLatestMovies((page - 1) * MOVIES_PER_PAGE, MOVIES_PER_PAGE);
        }

        int totalPages = (int) Math.ceil((double) totalMovies / MOVIES_PER_PAGE);

        request.setAttribute("movies", movies);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("sort", sort);

        request.getRequestDispatcher("latest-movies.jsp").forward(request, response);
    }
}
