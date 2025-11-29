package controller;

import dao.MovieDAO;
import dao.ShowtimeDAO;
import model.Movie;
import model.Showtime;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;
import model.User;

@WebServlet("/movie-detail")
public class MovieDetailServlet extends HttpServlet {
    private MovieDAO movieDAO;
    private ShowtimeDAO showtimeDAO;

    @Override
    public void init() throws ServletException {
        movieDAO = new MovieDAO();  
        showtimeDAO = new ShowtimeDAO();
    }
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return; 
        }
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Movie movie = movieDAO.getMovieById(id);

            if (movie != null) {
                request.setAttribute("movie", movie);

                List<Movie> related = movieDAO.getMoviesByGenreExcludeId(movie.getGenre(), movie.getId());
                request.setAttribute("relatedMovies", related);
                
                List<Showtime> upcomingShowtimes = showtimeDAO.getUpcomingShowtimesByMovieId(id);
                request.setAttribute("upcomingShowtimes", upcomingShowtimes);

                request.setAttribute("trailerUrl", movie.getTrailerUrl());
                request.setAttribute("mainActors", movie.getMainActors());

                request.getRequestDispatcher("movie-detail.jsp").forward(request, response);
            } else {
                response.sendRedirect("home.jsp");
            }
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("home.jsp");
        }
    }
}
