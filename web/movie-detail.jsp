<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.Movie" %>
<%@ page import="java.util.List" %>
<%
    Movie movie = (Movie) request.getAttribute("movie");
    List<Movie> relatedMovies = (List<Movie>) request.getAttribute("relatedMovies");
    String trailerUrl = (String) request.getAttribute("trailerUrl");
    String mainActors = (String) request.getAttribute("mainActors");
    String username = (String) session.getAttribute("username");
    Integer cartCount = (Integer) session.getAttribute("cartCount");
    if (cartCount == null) cartCount = 0;
%>

<%@ page import="model.User" %> 
<%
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
        <title>Chi tiết phim - <%= (movie != null) ? movie.getTitle() : "Không tìm thấy" %></title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    </head>
    <body>

        <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
            <div class="container-fluid">
                <a class="navbar-brand" href="home">🎬 CGG</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                    <ul class="navbar-nav align-items-center">
                        <li class="nav-item"><a class="nav-link active" href="home">Trang chủ</a></li>
                        <li class="nav-item position-relative">
                            <a class="nav-link" href="cart.jsp">
                                🛒 Giỏ hàng
                                <% if (cartCount > 0) { %>
                                <span class="badge bg-danger position-absolute top-0 start-100 translate-middle"><%= cartCount %></span>
                                <% } %>
                            </a>
                        </li>
                        <% if (user != null) { %>
                        <li class="nav-item">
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

        <div class="container py-5">
            <% if (movie != null) { %>
            <div class="row mb-5">
                <div class="col-md-4 text-center">
                    <img id="posterThumb" src="<%= movie.getPosterUrl() %>" alt="Poster <%= movie.getTitle() %>" class="poster-thumb" title="Nhấn để xem trailer" />

                    <% if (trailerUrl != null && !trailerUrl.trim().isEmpty()) { %>
                    <button id="btnTrailer" class="btn btn-outline-primary mt-3 w-100">▶️ Xem Trailer</button>
                    <div id="trailerContainer" class="ratio ratio-16x9 mt-3" style="display: none;">
                        <iframe id="trailerIframe" src="<%= trailerUrl %>" frameborder="0" allowfullscreen></iframe>
                    </div>

                    <script>
                        document.addEventListener('DOMContentLoaded', function () {
                            const btnTrailer = document.getElementById('btnTrailer');
                            const trailerContainer = document.getElementById('trailerContainer');
                            const posterThumb = document.getElementById('posterThumb');
                            const trailerIframe = document.getElementById('trailerIframe');

                            function toggleTrailer() {
                                if (trailerContainer.style.display === 'none' || trailerContainer.style.display === '') {
                                    trailerContainer.style.display = 'block';
                                    btnTrailer.textContent = "⏸️ Ẩn Trailer";
                                } else {
                                    trailerContainer.style.display = 'none';
                                    btnTrailer.textContent = "▶️ Xem Trailer";
                                    trailerIframe.src = trailerIframe.src;
                                }
                            }

                            if (btnTrailer)
                                btnTrailer.addEventListener('click', toggleTrailer);
                            if (posterThumb)
                                posterThumb.addEventListener('click', toggleTrailer);
                        });
                    </script>
                    <% } %>
                </div>

                <div class="col-md-8">
                    <h2><%= movie.getTitle() %></h2>
                    <p><strong>Mã phim (ID):</strong> <%= movie.getId() %></p>
                    <p><strong>Thể loại:</strong> <%= movie.getGenre() %></p>
                    <p><strong>Đạo diễn:</strong> <%= movie.getDirector() %></p>
                    <p><strong>Diễn viên:</strong> <%= (mainActors != null && !mainActors.isEmpty()) ? mainActors : "Đang cập nhật..." %></p>
                    <p><strong>Năm phát hành:</strong> <%= movie.getReleaseYear() %></p>
                    <p><strong>Ngày phát hành:</strong> <%= movie.getReleaseDate() %></p>
                    <p><strong>Lượt xem:</strong> <%= movie.getViews() %></p>
                    <p><strong>Mô tả:</strong> <%= movie.getDescription() %></p>
                    <p><strong>Giá vé:</strong> 
                        <%= (movie.getPriceStandard() != null) ? movie.getPriceStandard() + " VND" : "Chưa cập nhật" %>
                    </p>

                    <form action="booking.jsp" method="get">
                        <input type="hidden" name="movieId" value="<%= movie.getId() %>" />
                        <button type="submit" class="btn btn-primary mt-3">🎟️ Đặt vé ngay</button>
                    </form>

                    <a href="home" class="btn btn-secondary mt-4">← Quay lại</a>
                </div>
            </div>

            <h4>🎬 Phim tương tự</h4>
            <%
                int maxRelated = 4;
                if (relatedMovies != null && !relatedMovies.isEmpty()) {
                    String genre = movie.getGenre();
            %>
            <div class="row row-cols-1 row-cols-md-4 g-4">
                <% for (int i = 0; i < relatedMovies.size() && i < maxRelated; i++) {
                    Movie m = relatedMovies.get(i);
                %>
                <div class="col">
                    <div class="movie-card h-100">
                        <a href="movie-detail?id=<%= m.getId() %>">
                            <img src="<%= m.getPosterUrl() %>" alt="<%= m.getTitle() %>" class="img-fluid mb-2" />
                            <h6 class="text-truncate" title="<%= m.getTitle() %>"><%= m.getTitle() %></h6>
                        </a>
                        <p class="small text-muted"><%= m.getGenre() %> | <%= m.getReleaseYear() %></p>
                    </div>
                </div>
                <% } %>
            </div>

            <div class="mt-3">
                <a href="movie-list?genre=<%= java.net.URLEncoder.encode(genre, "UTF-8") %>" class="btn btn-outline-primary">
                    📺 Xem thêm phim thể loại "<%= genre %>"
                </a>
            </div>

            <% } else { %>
            <p class="text-muted">Không có gợi ý phim tương tự.</p>
            <% } %>

            <% } %>
        </div>



        <footer class="custom-footer">
            <div class="container text-center">
                <p class="mb-1">© 2025 CGG Cinema. All rights reserved.</p>
                <p>Liên hệ: cgg@support.vn | SĐT: 0123 456 789</p>
            </div>
        </footer>

    </body>
</html>
