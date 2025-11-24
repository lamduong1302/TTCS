<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Movie" %>
<%
    String genre = request.getParameter("genre");
    List<Movie> moviesByGenre = (List<Movie>) request.getAttribute("moviesByGenre");

    if (genre == null) {
        genre = "Tất cả";
    }
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <title>Phim thể loại: <%= genre %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        .card-text-truncate {
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
            text-overflow: ellipsis;
            height: 4.5em;
        }

        .card.h-100 {
            display: flex;
            flex-direction: column;
        }

        .card-body {
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .card-body a.btn {
            margin-top: auto;
        }
        .movie-card {
            border: 1px solid #ddd;
            border-radius: 8px;
            overflow: hidden;
            padding: 10px;
            transition: transform 0.2s ease-in-out;
            display: flex;
            flex-direction: column;
        }
        .movie-card:hover {
            transform: scale(1.02);
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .movie-card img {
            height: 300px;
            object-fit: cover;
            border-radius: 6px;
        }
        .movie-title {
            font-weight: 600;
            margin-top: 10px;
        }
        .movie-description {
            flex-grow: 1;
            display: -webkit-box;
            -webkit-line-clamp: 4; 
            -webkit-box-orient: vertical;
            overflow: hidden;
            text-overflow: ellipsis;
            font-size: 0.9rem;
            margin-top: 5px;
            color: #444;
            min-height: 5.5em; 
        }
    </style>
</head>
<body>
    <div class="container-fluid">
        
        <h2>Phim thể loại: <%= genre %></h2>
        <% if (moviesByGenre != null && !moviesByGenre.isEmpty()) { %>
            <div class="row row-cols-1 row-cols-md-4 g-4">
                <% for (Movie m : moviesByGenre) { %>
                    <div class="col">
                        <div class="movie-card h-100">
                            <a href="movie-detail?id=<%= m.getId() %>">
                                <img src="<%= m.getPosterUrl() %>" alt="<%= m.getTitle() %>" class="img-fluid" />
                                <h6 class="movie-title text-truncate" title="<%= m.getTitle() %>"><%= m.getTitle() %></h6>
                            </a>
                            <p class="small text-muted"><%= m.getGenre() %> | <%= m.getReleaseYear() %></p>
                            <p class="movie-description"><%= m.getDescription() %></p>
                        </div>
                    </div>
                <% } %>
            </div>
        <% } else { %>
            <p>Không tìm thấy phim thể loại này.</p>
        <% } %>
        <a href="home" class="btn btn-secondary mt-4">← Quay lại Trang chủ</a>
    </div>
</body>
</html>
