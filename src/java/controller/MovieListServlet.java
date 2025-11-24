package controller;

import dao.MovieDAO;
import model.Movie;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;
import model.User;

@WebServlet("/movie-list")
public class MovieListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String genre = request.getParameter("genre");
        if (genre == null || genre.trim().isEmpty()) {
            genre = ""; 
        }
        MovieDAO movieDAO = new MovieDAO();
        List<Movie> movies = movieDAO.getMoviesByGenre(genre);
        request.setAttribute("moviesByGenre", movies);
        request.setAttribute("genre", genre);

        request.getRequestDispatcher("/movie-list.jsp").forward(request, response);
    }
}
