<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, model.Movie" %>
<%
    request.setAttribute("headerCurrentPage", "today-movies");
    List<Movie> movies = (List<Movie>) request.getAttribute("movies");
    int currentPageNumber = (request.getAttribute("currentPage") != null) ? (int) request.getAttribute("currentPage") : 1;
    int totalPages = (request.getAttribute("totalPages") != null) ? (int) request.getAttribute("totalPages") : 1;
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Phim có suất chiếu hôm nay - CGG Cinema</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body {
            background: #c2185b;
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            flex-direction: column;
        }
        .navbar {
            background: rgba(26, 26, 26, 0.95) !important;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0,0,0,0.3);
        }
        .navbar-brand {
            font-size: 1.8rem;
            font-weight: bold;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .nav-link {
            transition: all 0.3s;
            position: relative;
        }
        .nav-link:hover {
            transform: translateY(-2px);
        }
        .nav-link.active {
            color: #f093fb !important;
            font-weight: 600;
        }
        .badge-cart {
            position: absolute;
            top: 0;
            right: -10px;
            background: #ff6b6b;
            border-radius: 50%;
            padding: 2px 8px;
            font-size: 0.75rem;
            color: white;
        }
        .main-content { flex: 1; }
        .container-main {
            max-width: 1400px;
            margin: 0 auto;
            padding: 30px 20px;
        }
        .page-title {
            color: white;
            font-size: 2.5rem;
            font-weight: bold;
            text-align: center;
            margin: 40px 0;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }
        .movie-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            transition: all 0.3s;
            height: 100%;
            display: flex;
            flex-direction: column;
        }
        .movie-card img {
            width: 100%;
            height: 400px;
            object-fit: cover;
        }
        .movie-card-body { padding: 20px; flex: 1; display: flex; flex-direction: column; }
        .movie-card-title { font-size: 1.3rem; font-weight: bold; margin-bottom: 15px; min-height: 3em; }
        .movie-card-info { color: #666; font-size: 0.9rem; margin-bottom: 8px; }
        .movie-card-btn {
            margin-top: auto;
            border-radius: 10px;
            padding: 10px 20px;
            font-weight: 600;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            border: none;
            transition: all 0.3s;
        }
        .movie-card-btn:hover { transform: translateY(-2px); color: white; }
        .footer {
            background: rgba(26, 26, 26, 0.95);
            color: white;
            padding: 40px 0;
            margin-top: auto;
            text-align: center;
        }
    </style>
</head>
<body>
    <%@ include file="includes/header.jsp" %>
    <div class="container-main main-content">
        <h1 class="page-title">
            <i class="bi bi-calendar-check"></i> Phim có suất chiếu hôm nay
        </h1>
        <div class="row g-4">
            <% if (movies != null && !movies.isEmpty()) {
                for (Movie m : movies) { %>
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
                            <p class="text-muted"><%= m.getDescription() %></p>
                            <a href="movie-detail?id=<%= m.getId() %>" class="btn movie-card-btn w-100">
                                <i class="bi bi-ticket-perforated"></i> Xem chi tiết & Đặt vé
                            </a>
                        </div>
                    </div>
                </div>
            <% } } else { %>
                <div class="col-12">
                    <div class="text-center text-white py-5">
                        <i class="bi bi-inbox" style="font-size: 4rem; opacity: 0.5;"></i>
                        <p class="mt-3" style="font-size: 1.2rem;">Hôm nay chưa có suất chiếu nào.</p>
                    </div>
                </div>
            <% } %>
        </div>
        <nav aria-label="Phân trang phim hôm nay">
            <ul class="pagination justify-content-center mt-4">
                <% for (int i = 1; i <= totalPages; i++) { %>
                <li class="page-item <%= (i == currentPageNumber) ? "active" : "" %>">
                    <a class="page-link" href="today-movies?page=<%= i %>"><%= i %></a>
                </li>
                <% } %>
            </ul>
        </nav>
    </div>
    <%@ include file="includes/footer.jsp" %>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

