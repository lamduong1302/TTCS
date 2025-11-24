<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, model.Movie" %>
<%
    List<Movie> movies = (List<Movie>) request.getAttribute("movies");
    String username = (String) session.getAttribute("username");
    int currentPage = (request.getAttribute("currentPage") != null) ? (int) request.getAttribute("currentPage") : 1;
    int totalPages = (request.getAttribute("totalPages") != null) ? (int) request.getAttribute("totalPages") : 1;
    String sort = (request.getAttribute("sort") != null) ? (String) request.getAttribute("sort") : "latest";
%>
<%@ page import="model.User" %> 
<%
User user = (User) session.getAttribute("user");
if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>


<html>
    
<head>
    
    <title>Phim mới cập nhật - CGG Cinema</title>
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

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
        <div class="container-fluid">
            <a class="navbar-brand" href="home">🎬 CGG</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item"><a class="nav-link" href="home">Trang chủ</a></li>
                    <li class="nav-item"><a class="nav-link active" href="home?sort=latest">Phim mới</a></li>
                        <% if (user != null) { %>
                    <li class="nav-item">
                        <%-- Gọi hàm lấy tên từ đối tượng user --%>
                        <a class="nav-link text-warning">👋 Xin chào, <strong><%= user.getUsername() %></strong></a>
                    </li>
                    <li class="nav-item"><a class="nav-link" href="logout">Đăng xuất</a></li>
                        <% } else { %>
                    <li class="nav-item"><a class="nav-link" href="login.jsp">Đăng nhập</a></li>
                    <li class="nav-item"><a class="nav-link" href="register.jsp">Đăng ký</a></li>
                    <% } %>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container-fluid">
        <h2 class="movie-section-title">🆕 Danh sách phim mới cập nhật</h2>

        <div class="row">
            <% if (movies != null && !movies.isEmpty()) {
                for (Movie m : movies) { %>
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
            <% } } else { %>
                <p class="text-muted">Không có phim mới cập nhật.</p>
            <% } %>
        </div>

            <nav aria-label="Phân trang phim mới cập nhật">
                <ul class="pagination justify-content-center">
                    <% for (int i = 1; i <= totalPages; i++) { %>
                    <li class="page-item <%= (i == currentPage) ? "active" : "" %>">
                        <a class="page-link" href="latest-movie?sort=<%= sort %>&page=<%= i %>"><%= i %></a>
                    </li>
                    <% } %>
                </ul>
            </nav>

    </div>

    <footer>
        <div class="container">
            <p>© 2025 CGG Cinema. All rights reserved.</p>
            <p>Liên hệ: cgg@support.vn | SĐT: 0123 456 789</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
