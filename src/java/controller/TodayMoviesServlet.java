package controller;

import dao.ShowtimeDAO;
import model.Movie;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/today-movies")
public class TodayMoviesServlet extends HttpServlet {

    private ShowtimeDAO showtimeDAO;

    @Override
    public void init() throws ServletException {
        showtimeDAO = new ShowtimeDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int pageSize = 8;
        int currentPage = 1;
        String pageParam = request.getParameter("page");
        if (pageParam != null) {
            try {
                currentPage = Integer.parseInt(pageParam);
            } catch (NumberFormatException ignored) {
            }
        }

        List<Movie> todayMovies = showtimeDAO.getMoviesWithShowtimeToday();
        int totalMovies = todayMovies != null ? todayMovies.size() : 0;
        int totalPages = Math.max(1, (int) Math.ceil(totalMovies / (double) pageSize));

        if (currentPage < 1) currentPage = 1;
        if (currentPage > totalPages) currentPage = totalPages;

        int fromIndex = (currentPage - 1) * pageSize;
        int toIndex = Math.min(fromIndex + pageSize, totalMovies);
        List<Movie> pageMovies = todayMovies != null ? todayMovies.subList(fromIndex, toIndex) : java.util.Collections.emptyList();

        request.setAttribute("movies", pageMovies);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("currentPage", currentPage);
        request.setAttribute("headerCurrentPage", "today-movies");
        request.getRequestDispatcher("today-movies.jsp").forward(request, response);
    }
}

