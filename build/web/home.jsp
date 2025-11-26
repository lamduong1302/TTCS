<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, model.Movie" %>
<%@ page import="model.User" %>
<%
    User user = (User) session.getAttribute("user");
    Integer cartCount = (Integer) session.getAttribute("cartCount");
    if (cartCount == null) cartCount = 0;
    List<Movie> featuredMovies = (List<Movie>) request.getAttribute("featuredMovies");
    List<Movie> newMovies = (List<Movie>) request.getAttribute("newMovies");
    List<Movie> searchResults = (List<Movie>) request.getAttribute("movies");
    String username = (String) session.getAttribute("username");
%>

<html>
    <head>
        <meta charset="UTF-8">
        <title>Trang chủ CGG</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="css/style.css" rel="stylesheet">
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
        </style>
    </head>

    <body>
        <div class="wrapper">
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
            <div class="container-fluid">
                <a class="navbar-brand" href="home">🎬 CGG</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                    <ul class="navbar-nav">
                        <li class="nav-item"><a class="nav-link active" href="home">Trang chủ</a></li>
                        <li class="nav-item">
                            <a class="nav-link position-relative" href="<%= (user != null) ? "cart.jsp" : "login.jsp" %>">
                                <i class="bi bi-cart3"></i> Giỏ hàng
                                <% if (cartCount > 0) { %>
                                <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                                    <%= cartCount %>
                                </span>
                                <% } %>
                            </a>

                        </li>
                        
                        <% if (user != null) { %>
                            <li class="nav-item">
                                <a class="nav-link text-warning">👋 Xin chào, <strong><%= user.getUsername() %></strong></a>
                            </li>
                            <li class="nav-item"><a class="nav-link" href="logout.jsp">Đăng xuất</a></li>
                        <% } else { %>
                            <li class="nav-item"><a class="nav-link" href="login.jsp">Đăng nhập</a></li>
                            <li class="nav-item"><a class="nav-link" href="register.jsp">Đăng ký</a></li>
                        <% } %>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container my-4">
            <form action="home" method="get" class="row g-2">
                <div class="col-md-7">
                    <input type="text" name="keyword" class="form-control"
                           value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>"
                           placeholder="🔍 Tìm tên phim">           
                </div>
                <div class="col-md-3">
                    <select name="genre" class="form-select">
                        <option value="">🎭 Thể loại</option>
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
                    <button class="btn btn-primary w-100" type="submit">Tìm kiếm</button>
                </div>
            </form>
        </div>

        <div class="container-fluid">
            <% if (searchResults != null) { %>
                <h2 class="movie-section-title">🔎 Kết quả tìm kiếm</h2>
                <% if (searchResults.isEmpty()) { %>
                    <p class="text-muted">Không tìm thấy phim nào.</p>
                <% } else { %>
                    <div class="row">
                        <% for (Movie m : searchResults) { %>
                            <div class="col-md-3 mb-4">
                                <div class="card h-100">
                                    <img src="<%= m.getPosterUrl() %>" class="card-img-top" alt="Poster">
                                    <div class="card-body">
                                        <h5 class="card-title"><%= m.getTitle() %></h5>
                                        <p><strong>🎭 Thể loại:</strong> <%= m.getGenre() %></p>
                                        <p><strong>🎬 Đạo diễn:</strong> <%= m.getDirector() %></p>
                                        <p><%= m.getDescription().length() > 80 ? m.getDescription().substring(0, 80) + "..." : m.getDescription() %></p>
                                        <a href="movie-detail?id=<%= m.getId() %>" class="btn btn-outline-primary w-100">Xem chi tiết</a>
                                    </div>
                                </div>
                            </div>
                        <% } %>
                    </div>
                <% } %>
            <% } else { %>

            <h2 class="movie-section-title">🔥 Phim nổi bật</h2>
            <div class="row">
                <% 
                    if (featuredMovies != null) {
                        int count = 0;
                        for (Movie m : featuredMovies) {
                            if (count++ >= 4) break;
                %>
                <div class="col-md-3 mb-4">
                    <div class="card h-100">
                        <img src="<%= m.getPosterUrl() %>" class="card-img-top" alt="Poster">
                        <div class="card-body">
                            <h5 class="card-title"><%= m.getTitle() %></h5>
                            <p><strong>🎭 Thể loại:</strong> <%= m.getGenre() %></p>
                            <p><strong>🎬 Đạo diễn:</strong> <%= m.getDirector() %></p>
                            <p class="card-text-truncate"><%= m.getDescription() %></p>
                            <a href="movie-detail?id=<%= m.getId() %>" class="btn btn-outline-danger w-100">Xem chi tiết</a>
                        </div>
                    </div>
                </div>
                <% 
                        }
                    }
                %>
            </div>

            <h2 class="movie-section-title">🆕 Phim mới cập nhật</h2>
            <div class="row">
                <% 
                    if (newMovies != null && !newMovies.isEmpty()) {
                        int count = 0;
                        for (Movie m : newMovies) {
                            if (count++ >= 8) break;
                %>
                <div class="col-md-3 mb-4">
                    <div class="card h-100">
                        <img src="<%= m.getPosterUrl() %>" class="card-img-top" alt="Poster">
                        <div class="card-body">
                            <h5 class="card-title"><%= m.getTitle() %></h5>
                            <p><strong>🎭 Thể loại:</strong> <%= m.getGenre() %></p>
                            <p><strong>🎬 Đạo diễn:</strong> <%= m.getDirector() %></p>
                            <p class="card-text-truncate"><%= m.getDescription() %></p>
                            <a href="movie-detail?id=<%= m.getId() %>" class="btn btn-outline-primary w-100">Chi tiết</a>
                        </div>
                    </div>
                </div>
                <% 
                        }
                    } else { 
                %>
                <p class="text-muted">Không có phim mới cập nhật.</p>
                <% } %>
            </div>
            <div class="text-end mb-5">
                <a href="latest-movie?sort=latest&page=1" class="btn btn-primary">Xem thêm</a>
            </div>

            <% } %>
        </div>

        <footer class="custom-footer">
            <div class="container text-center">
                <p class="mb-1">© 2025 CGG Cinema. All rights reserved.</p>
                <p>Liên hệ: cgg@support.vn | SĐT: 0123 456 789</p>
            </div>
        </footer>



         </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
