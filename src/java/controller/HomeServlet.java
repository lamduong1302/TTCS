package controller;

import dao.MovieDAO;
import model.Movie;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    private MovieDAO dao;

    @Override
    public void init() throws ServletException {
        dao = new MovieDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");
        String genre = request.getParameter("genre");
        String sort = request.getParameter("sort");

        if ((keyword != null && !keyword.trim().isEmpty()) || (genre != null && !genre.trim().isEmpty())) {
            List<Movie> searchResults = dao.searchMovies(keyword, genre, sort);
            request.setAttribute("movies", searchResults);
            request.setAttribute("keyword", keyword);
            request.setAttribute("genre", genre);
            request.getRequestDispatcher("home.jsp").forward(request, response);
        } else if ("latest".equalsIgnoreCase(sort)) {
            List<Movie> movies = dao.getNewMovies(100);
            request.setAttribute("movies", movies);
            request.getRequestDispatcher("latest-movies.jsp").forward(request, response);
        } else {
            List<Movie> featuredMovies = dao.getFeaturedMovies(4);
            List<Movie> newMovies = dao.getNewMovies(8);
            request.setAttribute("featuredMovies", featuredMovies);
            request.setAttribute("newMovies", newMovies);
            request.getRequestDispatcher("home.jsp").forward(request, response);
        }
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
