<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.Movie" %>
<%@ page import="model.Showtime" %>
<%@ page import="model.Cinema" %>
<%@ page import="model.Room" %>
<%@ page import="java.util.List" %>
<%
    request.setAttribute("headerCurrentPage", "");
    Movie movie = (Movie) request.getAttribute("movie");
    List<Movie> relatedMovies = (List<Movie>) request.getAttribute("relatedMovies");
    List<Showtime> upcomingShowtimes = (List<Showtime>) request.getAttribute("upcomingShowtimes");
    String trailerUrl = (String) request.getAttribute("trailerUrl");
    String mainActors = (String) request.getAttribute("mainActors");
    String username = (String) session.getAttribute("username");
    Integer cartCount = (Integer) session.getAttribute("cartCount");
    if (cartCount == null) cartCount = 0;

User user = (User) session.getAttribute("user");
if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<%@ page import="model.User" %>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Chi tiết phim - <%= (movie != null) ? movie.getTitle() : "Không tìm thấy" %></title>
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
        
        .movie-detail-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
            margin: 30px auto;
            max-width: 1400px;
        }
        
        .movie-poster {
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .movie-poster:hover {
            transform: scale(1.02);
        }
        
        .movie-info {
            padding-left: 30px;
        }
        
        .movie-title {
            font-size: 2.5rem;
            font-weight: bold;
            margin-bottom: 20px;
            background: var(--gradient-2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .info-item {
            padding: 10px 0;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .info-item strong {
            color: #333;
            min-width: 150px;
            display: inline-block;
        }
        
        .showtime-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: all 0.3s;
        }
        
        .showtime-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }
        
        .btn-book {
            background: var(--gradient-2);
            color: white;
            border: none;
            border-radius: 10px;
            padding: 10px 20px;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .btn-book:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(245, 87, 108, 0.4);
            color: white;
        }
        
        .related-movie-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: all 0.3s;
        }
        
        .related-movie-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }
        
        .section-title {
            color: white;
            font-size: 2rem;
            font-weight: bold;
            margin: 40px 0 30px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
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

    <div class="container py-4 main-content">
            <% if (movie != null) { %>
        <div class="movie-detail-container">
            <div class="row mb-5">
                <div class="col-md-4">
                    <img id="posterThumb" src="<%= movie.getPosterUrl() %>" alt="<%= movie.getTitle() %>" 
                         class="movie-poster img-fluid" title="Nhấn để xem trailer" />

                    <% if (trailerUrl != null && !trailerUrl.trim().isEmpty()) { %>
                    <button id="btnTrailer" class="btn btn-outline-primary mt-3 w-100">
                        <i class="bi bi-play-circle"></i> Xem Trailer
                    </button>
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
                                    btnTrailer.innerHTML = '<i class="bi bi-pause-circle"></i> Ẩn Trailer';
                                } else {
                                    trailerContainer.style.display = 'none';
                                    btnTrailer.innerHTML = '<i class="bi bi-play-circle"></i> Xem Trailer';
                                    trailerIframe.src = trailerIframe.src;
                                }
                            }

                            if (btnTrailer) btnTrailer.addEventListener('click', toggleTrailer);
                            if (posterThumb) posterThumb.addEventListener('click', toggleTrailer);
                        });
                    </script>
                    <% } %>
                </div>

                <div class="col-md-8 movie-info">
                    <h1 class="movie-title"><%= movie.getTitle() %></h1>
                    
                    <div class="info-item">
                        <strong><i class="bi bi-hash"></i> Mã phim:</strong> <%= movie.getId() %>
                    </div>
                    <div class="info-item">
                        <strong><i class="bi bi-tag"></i> Thể loại:</strong> <%= movie.getGenre() %>
                    </div>
                    <div class="info-item">
                        <strong><i class="bi bi-camera-reels"></i> Đạo diễn:</strong> <%= movie.getDirector() %>
                    </div>
                    <div class="info-item">
                        <strong><i class="bi bi-people"></i> Diễn viên:</strong> 
                        <%= (mainActors != null && !mainActors.isEmpty()) ? mainActors : "Đang cập nhật..." %>
                    </div>
                    <div class="info-item">
                        <strong><i class="bi bi-calendar"></i> Năm phát hành:</strong> <%= movie.getReleaseYear() %>
                    </div>
                    <div class="info-item">
                        <strong><i class="bi bi-calendar-date"></i> Ngày phát hành:</strong> <%= movie.getReleaseDate() %>
                    </div>
                    <div class="info-item">
                        <strong><i class="bi bi-clock"></i> Thời lượng:</strong> <%= movie.getFormattedDuration() %>
                    </div>
                    <div class="info-item">
                        <strong><i class="bi bi-eye"></i> Lượt xem:</strong> <%= String.format("%,d", movie.getViews()) %>
                    </div>
                    <div class="info-item">
                        <strong><i class="bi bi-file-text"></i> Mô tả:</strong>
                    </div>
                    <p class="mt-2" style="line-height: 1.8; color: #666;"><%= movie.getDescription() %></p>

                    <button onclick="history.back()" class="btn btn-outline-secondary mt-4">
                        <i class="bi bi-arrow-left"></i> Quay lại
                    </button>
                </div>
            </div>
        </div>

        <!-- Lịch chiếu sắp tới -->
        <h2 class="section-title text-center">
            <i class="bi bi-calendar-check"></i> Lịch chiếu sắp tới (7 ngày)
        </h2>
        <div class="container">
            <%
                if (upcomingShowtimes != null && !upcomingShowtimes.isEmpty()) {
                    dao.CinemaDAO cinemaDAO = new dao.CinemaDAO();
                    dao.RoomDAO roomDAO = new dao.RoomDAO();
            %>
            <div class="row g-4">
                <% 
                    for (Showtime st : upcomingShowtimes) {
                        Cinema cinema = cinemaDAO.getCinemaById(st.getCinemaId());
                        Room room = roomDAO.getRoomById(st.getRoomId());
                %>
                <div class="col-md-4">
                    <div class="showtime-card">
                        <h6 class="mb-3">
                            <i class="bi bi-building"></i> <%= cinema != null ? cinema.getName() : "N/A" %>
                        </h6>
                        <p class="mb-2">
                            <i class="bi bi-door-open"></i> <strong>Phòng:</strong> <%= room != null ? room.getRoomName() : "N/A" %>
                        </p>
                        <p class="mb-2">
                            <i class="bi bi-calendar"></i> <strong>Ngày:</strong> 
                            <% 
                                if (st.getShowDate() != null) {
                                    java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd/MM/yyyy");
                                    out.print(sdf.format(st.getShowDate()));
                                } else {
                                    out.print("N/A");
                                }
                            %>
                        </p>
                        <p class="mb-2">
                            <i class="bi bi-clock"></i> <strong>Giờ:</strong> 
                            <%= st.getShowTime() != null ? st.getShowTime().toString() : "N/A" %>
                        </p>
                        <p class="mb-2">
                            <i class="bi bi-currency-dollar"></i> <strong>Giá:</strong> 
                            <%= String.format("%,.0f đ", st.getPrice()) %>
                        </p>
                        <p class="mb-3">
                            <i class="bi bi-ticket"></i> <strong>Ghế còn lại:</strong> 
                            <span class="badge bg-<%= st.getAvailableSeats() > 0 ? "success" : "danger" %>">
                                <%= st.getAvailableSeats() %>
                            </span>
                        </p>
                        <a href="booking.jsp?movieId=<%= movie.getId() %>&showtimeId=<%= st.getId() %>" 
                           class="btn btn-book w-100">
                            <i class="bi bi-ticket-perforated"></i> Đặt vé ngay
                        </a>
                    </div>
                </div>
                <% } %>
            </div>
            <% } else { %>
            <div class="text-center text-white py-5">
                <i class="bi bi-calendar-x" style="font-size: 4rem; opacity: 0.5;"></i>
                <p class="mt-3" style="font-size: 1.2rem;">Hiện chưa có lịch chiếu sắp tới cho phim này.</p>
            </div>
            <% } %>
            </div>

        <!-- Phim tương tự -->
        <h2 class="section-title text-center">
            <i class="bi bi-film"></i> Phim tương tự
        </h2>
        <div class="container">
            <%
                int maxRelated = 4;
                if (relatedMovies != null && !relatedMovies.isEmpty()) {
                    String genre = movie.getGenre();
            %>
            <div class="row g-4">
                <% for (int i = 0; i < relatedMovies.size() && i < maxRelated; i++) {
                    Movie m = relatedMovies.get(i);
                %>
                <div class="col-md-3">
                    <div class="related-movie-card">
                        <a href="movie-detail?id=<%= m.getId() %>" style="text-decoration: none; color: inherit;">
                            <img src="<%= m.getPosterUrl() %>" alt="<%= m.getTitle() %>" class="img-fluid w-100" style="height: 300px; object-fit: cover;">
                            <div class="p-3">
                            <h6 class="text-truncate" title="<%= m.getTitle() %>"><%= m.getTitle() %></h6>
                                <p class="small text-muted mb-0"><%= m.getGenre() %> | <%= m.getReleaseYear() %></p>
                            </div>
                        </a>
                    </div>
                </div>
                <% } %>
            </div>

            <div class="text-center mt-4">
                <a href="movie-list?genre=<%= java.net.URLEncoder.encode(genre, "UTF-8") %>" class="btn btn-outline-light">
                    <i class="bi bi-arrow-right-circle"></i> Xem thêm phim thể loại "<%= genre %>"
                </a>
            </div>

            <% } else { %>
            <div class="text-center text-white py-5">
                <i class="bi bi-inbox" style="font-size: 4rem; opacity: 0.5;"></i>
                <p class="mt-3" style="font-size: 1.2rem;">Không có gợi ý phim tương tự.</p>
            </div>
            <% } %>
        </div>

        <% } else { %>
        <div class="alert alert-danger text-center">
            <i class="bi bi-exclamation-triangle"></i> Không tìm thấy thông tin phim.
        </div>
        <% } %>
    </div>

    <%@ include file="includes/footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
