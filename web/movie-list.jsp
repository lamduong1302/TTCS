<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Movie" %>
<%@ page import="model.User" %>
<%
    request.setAttribute("headerCurrentPage", "");
    String genre = request.getParameter("genre");
    List<Movie> moviesByGenre = (List<Movie>) request.getAttribute("moviesByGenre");
    User user = (User) session.getAttribute("user");
    Integer cartCount = (Integer) session.getAttribute("cartCount");
    if (cartCount == null) cartCount = 0;

    if (genre == null) {
        genre = "Tất cả";
    }
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Phim thể loại: <%= genre %> - CGG Cinema</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        :root {
            --primary-pink: #c2185b;
            --gradient-2: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        
        body {
            background: var(--primary-pink);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            flex-direction: column;
        }
        
        .navbar {
            background: rgba(26, 26, 26, 0.95) !important;
            backdrop-filter: blur(10px);
        }
        
        .navbar-brand {
            font-size: 1.8rem;
            font-weight: bold;
            background: var(--gradient-2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .badge-cart {
            position: absolute;
            top: -5px;
            right: -5px;
            background: #e50914;
            border-radius: 50%;
            width: 20px;
            height: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.7rem;
        }
        
        .main-content {
            flex: 1;
        }
        
        .movies-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
            margin: 30px auto;
            max-width: 1400px;
        }
        
        .section-header {
            background: var(--gradient-2);
            color: white;
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
            text-align: center;
        }
        
        .movie-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: all 0.3s;
            height: 100%;
            display: flex;
            flex-direction: column;
        }
        
        .movie-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }
        
        .movie-card img {
            width: 100%;
            height: 400px;
            object-fit: cover;
            transition: all 0.3s;
        }
        
        .movie-card:hover img {
            transform: scale(1.05);
        }
        
        .movie-card-body {
            padding: 20px;
            flex: 1;
            display: flex;
            flex-direction: column;
        }
        
        .movie-card-title {
            font-size: 1.3rem;
            font-weight: bold;
            margin-bottom: 15px;
            min-height: 3em;
        }
        
        .movie-card-info {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 8px;
        }
        
        .movie-card-info strong {
            color: #333;
        }
        
        .movie-card-description {
            color: #888;
            font-size: 0.85rem;
            line-height: 1.6;
            margin: 15px 0;
            flex: 1;
            display: -webkit-box;
            -webkit-line-clamp: 4;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        
        .movie-card-btn {
            margin-top: auto;
            border-radius: 10px;
            padding: 10px 20px;
            font-weight: 600;
            transition: all 0.3s;
            background: var(--gradient-2);
            color: white;
            border: none;
        }
        
        .movie-card-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            color: white;
        }
        
        .footer {
            background: rgba(26, 26, 26, 0.95);
            color: white;
            padding: 40px 0;
            margin-top: auto;
            text-align: center;
            width: 100%;
        }
    </style>
</head>
<body>
    <%@ include file="includes/header.jsp" %>

    <div class="container py-4 main-content">
        <div class="movies-container">
            <div class="section-header">
                <h2><i class="bi bi-film"></i> Phim thể loại: <%= genre %></h2>
            </div>

            <% if (moviesByGenre != null && !moviesByGenre.isEmpty()) { %>
            <div class="row g-4">
                <% for (Movie m : moviesByGenre) { %>
                <div class="col-lg-3 col-md-4 col-sm-6">
                    <div class="movie-card">
                        <img src="<%= m.getPosterUrl() %>" alt="<%= m.getTitle() %>">
                        <div class="movie-card-body">
                            <h5 class="movie-card-title"><%= m.getTitle() %></h5>
                            <div class="movie-card-info">
                                <strong><i class="bi bi-tag"></i> Thể loại:</strong> <%= m.getGenre() %>
                            </div>
                            <div class="movie-card-info">
                                <strong><i class="bi bi-camera-reels"></i> Đạo diễn:</strong> <%= m.getDirector() %>
                            </div>
                            <div class="movie-card-info">
                                <strong><i class="bi bi-clock"></i> Thời lượng:</strong> <%= m.getFormattedDuration() %>
                            </div>
                            <div class="movie-card-info">
                                <strong><i class="bi bi-calendar"></i> Năm:</strong> <%= m.getReleaseYear() %>
                            </div>
                            <p class="movie-card-description"><%= m.getDescription() %></p>
                            <a href="movie-detail?id=<%= m.getId() %>" class="btn movie-card-btn w-100">
                                <i class="bi bi-eye"></i> Xem chi tiết
                            </a>
                        </div>
                    </div>
                </div>
                <% } %>
            </div>
            <% } else { %>
            <div class="text-center py-5">
                <i class="bi bi-inbox" style="font-size: 4rem; opacity: 0.5;"></i>
                <p class="mt-3" style="font-size: 1.2rem;">Không tìm thấy phim thể loại này.</p>
            </div>
            <% } %>
            
            <div class="mt-4">
                <a href="home" class="btn btn-outline-primary">
                    <i class="bi bi-arrow-left"></i> Quay lại Trang chủ
                </a>
            </div>
        </div>
    </div>

    <%@ include file="includes/footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
