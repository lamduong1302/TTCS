<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, model.Movie" %>
<%
    request.setAttribute("headerCurrentPage", "home");
    List<Movie> featuredMovies = (List<Movie>) request.getAttribute("featuredMovies");
    List<Movie> newMovies = (List<Movie>) request.getAttribute("newMovies");
    List<Movie> todayMovies = (List<Movie>) request.getAttribute("todayMovies");
    List<Movie> searchResults = (List<Movie>) request.getAttribute("movies");
    String username = (String) session.getAttribute("username");
%>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang chủ - CGG Cinema</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <style>
        :root {
            --primary-color: #e50914;
            --secondary-color: #f5f5f5;
            --accent-color: #ff6b6b;
            --dark-color: #1a1a1a;
            --gradient-1: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --gradient-2: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            --gradient-3: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #c2185b;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        .main-content {
            flex: 1;
        }
        
        .navbar {
            background: rgba(26, 26, 26, 0.95) !important;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0,0,0,0.3);
        }
        
        .navbar-brand {
            font-size: 1.8rem;
            font-weight: bold;
            background: var(--gradient-2);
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
        
        .search-section {
            background: white;
            border-radius: 20px;
            padding: 30px;
            margin: 30px auto;
            max-width: 1200px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }
        
        .search-section .form-control,
        .search-section .form-select {
            border-radius: 15px;
            border: 2px solid #e0e0e0;
            padding: 12px 20px;
            transition: all 0.3s;
        }
        
        .search-section .form-control:focus,
        .search-section .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(229, 9, 20, 0.25);
        }
        
        .search-section .btn {
            border-radius: 15px;
            padding: 12px 30px;
            font-weight: 600;
            background: var(--gradient-2);
            border: none;
            transition: all 0.3s;
        }
        
        .search-section .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(245, 87, 108, 0.4);
        }
        
        .movie-section-title {
            color: white;
            font-size: 2rem;
            font-weight: bold;
            margin: 40px 0 30px;
            text-align: center;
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
            color: var(--dark-color);
            margin-bottom: 15px;
            min-height: 3em;
        }
        
        .movie-card-info {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 8px;
        }
        
        .movie-card-info strong {
            color: var(--dark-color);
        }
        
        .movie-card-description {
            color: #888;
            font-size: 0.85rem;
            line-height: 1.6;
            margin: 15px 0;
            flex: 1;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        
        .movie-card-btn {
                margin-top: auto;
            border-radius: 10px;
            padding: 10px 20px;
            font-weight: 600;
            transition: all 0.3s;
            border: none;
        }
        
        .movie-card-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        
        .btn-outline-success {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            color: white;
            border: none;
        }
        
        .btn-outline-danger {
            background: linear-gradient(135deg, #dc3545 0%, #e83e8c 100%);
            color: white;
            border: none;
        }
        
        .btn-outline-primary {
            background: linear-gradient(135deg, #007bff 0%, #6610f2 100%);
            color: white;
            border: none;
        }
        
        .container-main {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 20px;
        }
        
        .footer {
            background: rgba(26, 26, 26, 0.95);
            color: white;
            padding: 40px 0;
            margin-top: 60px;
            text-align: center;
        }
        
        .footer p {
            margin: 5px 0;
        }
        
        .badge-cart {
            position: absolute;
            top: -5px;
            right: -5px;
            background: var(--primary-color);
            border-radius: 50%;
            width: 20px;
            height: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.7rem;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: white;
            font-size: 1.2rem;
        }
        
        .empty-state i {
            font-size: 4rem;
            margin-bottom: 20px;
            opacity: 0.5;
            }
        </style>
    </head>
    <body>
    <%@ include file="includes/header.jsp" %>

    <div class="container-main">
        <!-- Search Section -->
        <div class="search-section">
            <form action="home" method="get" class="row g-3">
                <div class="col-md-7">
                    <input type="text" name="keyword" class="form-control"
                           value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>"
                           placeholder="🔍 Tìm kiếm phim theo tên, đạo diễn...">
                </div>
                <div class="col-md-3">
                    <select name="genre" class="form-select">
                        <option value="">🎭 Tất cả thể loại</option>
                        <option value="Animation" <%= "Animation".equals(request.getParameter("genre")) ? "selected" : "" %>>Animation</option>
                        <option value="Action" <%= "Action".equals(request.getParameter("genre")) ? "selected" : "" %>>Action</option>
                        <option value="Drama" <%= "Drama".equals(request.getParameter("genre")) ? "selected" : "" %>>Drama</option>
                        <option value="Sci-Fi" <%= "Sci-Fi".equals(request.getParameter("genre")) ? "selected" : "" %>>Sci-Fi</option>
                        <option value="Crime" <%= "Crime".equals(request.getParameter("genre")) ? "selected" : "" %>>Crime</option>
                        <option value="Romance" <%= "Romance".equals(request.getParameter("genre")) ? "selected" : "" %>>Romance</option>
                        <option value="Thriller" <%= "Thriller".equals(request.getParameter("genre")) ? "selected" : "" %>>Thriller</option>
                        <option value="Fantasy" <%= "Fantasy".equals(request.getParameter("genre")) ? "selected" : "" %>>Fantasy</option>
                        <option value="Biography" <%= "Biography".equals(request.getParameter("genre")) ? "selected" : "" %>>Biography</option>
                        <option value="Adventure" <%= "Adventure".equals(request.getParameter("genre")) ? "selected" : "" %>>Adventure</option>
                        <option value="War" <%= "War".equals(request.getParameter("genre")) ? "selected" : "" %>>War</option>
                    </select>
                </div>
                <div class="col-md-2">
                    <button class="btn btn-primary w-100" type="submit">
                        <i class="bi bi-search"></i> Tìm kiếm
                    </button>
                </div>
            </form>
        </div>

        <!-- Search Results -->
            <% if (searchResults != null) { %>
            <h2 class="movie-section-title">
                <i class="bi bi-search"></i> Kết quả tìm kiếm
            </h2>
                <% if (searchResults.isEmpty()) { %>
                <div class="empty-state">
                    <i class="bi bi-inbox"></i>
                    <p>Không tìm thấy phim nào phù hợp với từ khóa của bạn.</p>
                </div>
                <% } else { %>
                <div class="row g-4 mb-5">
                        <% for (Movie m : searchResults) { %>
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
                                    <p class="movie-card-description"><%= m.getDescription() %></p>
                                    <a href="movie-detail?id=<%= m.getId() %>" class="btn btn-outline-primary movie-card-btn w-100">
                                        <i class="bi bi-eye"></i> Xem chi tiết
                                    </a>
                                    </div>
                                </div>
                            </div>
                        <% } %>
                    </div>
                <% } %>
            <% } else { %>

        <!-- Phim có suất chiếu hôm nay -->
        <h2 class="movie-section-title">
            <i class="bi bi-calendar-check"></i> Phim có suất chiếu hôm nay
        </h2>
        <div class="row g-4 mb-5">
            <% 
                if (todayMovies != null && !todayMovies.isEmpty()) {
                    int count = 0;
                    for (Movie m : todayMovies) {
                        if (count++ >= 4) break;
            %>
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
                        <p class="movie-card-description"><%= m.getDescription() %></p>
                        <a href="movie-detail?id=<%= m.getId() %>" class="btn btn-outline-success movie-card-btn w-100">
                            <i class="bi bi-ticket-perforated"></i> Xem chi tiết & Đặt vé
                        </a>
                    </div>
                </div>
            </div>
            <% 
                    }
                } else { 
            %>
            <div class="empty-state">
                <i class="bi bi-calendar-x"></i>
                <p>Hôm nay không có suất chiếu nào.</p>
            </div>
            <% } %>
        </div>
        <div class="text-center mb-5">
            <a href="today-movies?page=1" class="btn btn-outline-light btn-lg" style="border-radius: 15px; padding: 12px 32px;">
                <i class="bi bi-arrow-right-circle"></i> Xem thêm suất chiếu hôm nay
            </a>
        </div>

        <!-- Phim nổi bật -->
        <h2 class="movie-section-title">
            <i class="bi bi-fire"></i> Phim nổi bật
        </h2>
        <div class="row g-4 mb-5">
                <% 
                    if (featuredMovies != null) {
                        int count = 0;
                        for (Movie m : featuredMovies) {
                            if (count++ >= 4) break;
                %>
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
                        <p class="movie-card-description"><%= m.getDescription() %></p>
                        <a href="movie-detail?id=<%= m.getId() %>" class="btn btn-outline-danger movie-card-btn w-100">
                            <i class="bi bi-eye"></i> Xem chi tiết
                        </a>
                        </div>
                    </div>
                </div>
                <% 
                        }
                    }
                %>
            </div>

        <!-- Phim mới cập nhật -->
        <h2 class="movie-section-title">
            <i class="bi bi-star"></i> Phim mới cập nhật
        </h2>
        <div class="row g-4 mb-5">
                <% 
                    if (newMovies != null && !newMovies.isEmpty()) {
                        int count = 0;
                        for (Movie m : newMovies) {
                            if (count++ >= 8) break;
                %>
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
                        <p class="movie-card-description"><%= m.getDescription() %></p>
                        <a href="movie-detail?id=<%= m.getId() %>" class="btn btn-outline-primary movie-card-btn w-100">
                            <i class="bi bi-eye"></i> Chi tiết
                        </a>
                        </div>
                    </div>
                </div>
                <% 
                        }
                    } else { 
                %>
            <div class="empty-state">
                <i class="bi bi-inbox"></i>
                <p>Không có phim mới cập nhật.</p>
            </div>
            <% } %>
        </div>

        <div class="text-center mb-5">
            <a href="latest-movie?sort=latest&page=1" class="btn btn-primary btn-lg" style="border-radius: 15px; padding: 15px 40px;">
                <i class="bi bi-arrow-right-circle"></i> Xem thêm phim mới
            </a>
        </div>

        <% } %>
    </div>

    <%@ include file="includes/footer.jsp" %>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
