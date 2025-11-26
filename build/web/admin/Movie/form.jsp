<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Movie" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sửa phim</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">

<%
    Movie movie = (Movie) request.getAttribute("movie");
    if (movie == null) {
        out.println("<p class='text-danger'>Không tìm thấy phim để sửa.</p>");
        return;
    }
%>

<h2>Sửa phim</h2>

<form action="<%= request.getContextPath() %>/movies" method="post">

    <input type="hidden" name="action" value="update" />
    <input type="hidden" name="id" value="<%= movie.getId() %>" />

    <div class="mb-3">
        <label>Tiêu đề</label>
        <input type="text" name="title" class="form-control" value="<%= movie.getTitle() %>" required />
    </div>

    <div class="mb-3">
        <label>Thể loại</label>
        <input type="text" name="genre" class="form-control" value="<%= movie.getGenre() %>" />
    </div>

    <div class="mb-3">
        <label>Đạo diễn</label>
        <input type="text" name="director" class="form-control" value="<%= movie.getDirector() %>" />
    </div>

    <div class="mb-3">
        <label>Năm phát hành</label>
        <input type="number" name="releaseYear" class="form-control" value="<%= movie.getReleaseYear() %>" />
    </div>

    <div class="mb-3">
        <label>Ngày phát hành (YYYY-MM-DD)</label>
        <input type="date" name="releaseDate" class="form-control" value="<%= movie.getReleaseDate() != null ? movie.getReleaseDate().toString() : "" %>" />
    </div>

    <div class="mb-3">
        <label>URL Poster</label>
        <input type="text" name="posterUrl" class="form-control" value="<%= movie.getPosterUrl() %>" />
    </div>

    <div class="mb-3">
        <label>Mô tả</label>
        <textarea name="description" class="form-control" rows="3"><%= movie.getDescription() %></textarea>
    </div>

    <div class="mb-3">
        <label>Lượt xem</label>
        <input type="number" name="views" class="form-control" value="<%= movie.getViews() %>" />
    </div>

    <div class="mb-3">
        <label>URL Trailer</label>
        <input type="text" name="trailerUrl" class="form-control" value="<%= movie.getTrailerUrl() %>" />
    </div>

    <div class="mb-3">
        <label>Diễn viên chính</label>
        <input type="text" name="mainActors" class="form-control" value="<%= movie.getMainActors() != null ? movie.getMainActors() : "" %>" />
    </div>

    <div class="mb-3">
        <label>Giá vé chuẩn (ví dụ: 120000)</label>
        <input type="number" name="priceStandard" class="form-control" step="1000" value="<%= movie.getPriceStandard() %>" />
    </div>

    <button type="submit" class="btn btn-primary">Cập nhật</button>
<a href="<%= request.getContextPath() %>/movies?action=list" class="btn btn-secondary">Hủy</a>
</form>

</body>
</html>
