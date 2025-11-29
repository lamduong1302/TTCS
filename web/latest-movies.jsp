<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, model.Movie" %>
<%@ page import="model.User" %>
<%
    request.setAttribute("headerCurrentPage", "latest");
    List<Movie> movies = (List<Movie>) request.getAttribute("movies");
    String username = (String) session.getAttribute("username");
    int currentPageNumber = (request.getAttribute("currentPage") != null) ? (int) request.getAttribute("currentPage") : 1;
    int totalPages = (request.getAttribute("totalPages") != null) ? (int) request.getAttribute("totalPages") : 1;
    String sort = (request.getAttribute("sort") != null) ? (String) request.getAttribute("sort") : "latest";
    
User user = (User) session.getAttribute("user");
if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Phim mới cập nhật - CGG Cinema</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        :root {
            --gradient-1: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --gradient-2: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        
        body {
            background: #c2185b;
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            flex-direction: column;
        }
        
        .main-content {
            flex: 1;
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
            background: var(--gradient-2);
            color: white;
            border: none;
        }
        
        .movie-card-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            color: white;
        }
        
        .pagination {
            margin-top: 40px;
        }
        
        .page-link {
            border-radius: 10px;
            margin: 0 5px;
            border: none;
            color: white;
            background: rgba(255,255,255,0.2);
        }
        
        .page-item.active .page-link {
            background: var(--gradient-2);
            border: none;
        }
        
        .footer {
            background: rgba(26, 26, 26, 0.95);
            color: white;
            padding: 40px 0;
            margin-top: 60px;
            text-align: center;
            }
    </style>
</head>
<body>
    <%@ include file="includes/header.jsp" %>

    <div class="container-main main-content">
        <h1 class="page-title">
            <i class="bi bi-star-fill"></i> Danh sách phim mới cập nhật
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
                            <p class="movie-card-description"><%= m.getDescription() %></p>
                            <a href="movie-detail?id=<%= m.getId() %>" class="btn movie-card-btn w-100">
                                <i class="bi bi-eye"></i> Chi tiết
                            </a>
                        </div>
                    </div>
                </div>
            <% } } else { %>
                <div class="col-12">
                    <div class="text-center text-white py-5">
                        <i class="bi bi-inbox" style="font-size: 4rem; opacity: 0.5;"></i>
                        <p class="mt-3" style="font-size: 1.2rem;">Không có phim mới cập nhật.</p>
                    </div>
                </div>
            <% } %>
        </div>

            <nav aria-label="Phân trang phim mới cập nhật">
                <ul class="pagination justify-content-center">
                    <% for (int i = 1; i <= totalPages; i++) { %>
                    <li class="page-item <%= (i == currentPageNumber) ? "active" : "" %>">
                        <a class="page-link" href="latest-movie?sort=<%= sort %>&page=<%= i %>"><%= i %></a>
                    </li>
                    <% } %>
                </ul>
            </nav>
    </div>

    <%@ include file="includes/footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
