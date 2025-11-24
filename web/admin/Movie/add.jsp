<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Thêm phim mới</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body class="p-4">

        <h2>Thêm phim mới</h2>

        <form action="MovieServlet" method="post">
            <input type="hidden" name="action" value="create" />

            <div class="mb-3">
                <label>Tiêu đề</label>
                <input type="text" name="title" class="form-control" required />
            </div>

            <div class="mb-3">
                <label>Thể loại</label>
                <input type="text" name="genre" class="form-control" />
            </div>

            <div class="mb-3">
                <label>Đạo diễn</label>
                <input type="text" name="director" class="form-control" />
            </div>

            <div class="mb-3">
                <label>Năm phát hành</label>
                <input type="number" name="releaseYear" class="form-control" />
            </div>

            <div class="mb-3">
                <label>Ngày phát hành (YYYY-MM-DD)</label>
                <input type="date" name="releaseDate" class="form-control" />
            </div>

            <div class="mb-3">
                <label>URL Poster</label>
                <input type="text" name="posterUrl" class="form-control" />
            </div>

            <div class="mb-3">
                <label>Mô tả</label>
                <textarea id="description" name="description" class="form-control" rows="5"></textarea>
            </div>

            <div class="mb-3">
                <label>Lượt xem</label>
                <input type="number" name="views" class="form-control" value="0" />
            </div>

            <div class="mb-3">
                <label>URL Trailer</label>
                <input type="text" name="trailerUrl" class="form-control" />
            </div>

            <div class="mb-3">
                <label>Diễn viên chính</label>
                <input type="text" name="mainActors" class="form-control" />
            </div>

            <div class="mb-3">
                <label>Giá vé chuẩn (ví dụ: 120000)</label>
                <input type="number" name="priceStandard" class="form-control" step="1000" />
            </div>

            <button type="submit" class="btn btn-success">Thêm phim</button>
            <a href="http://localhost:9999/CinemaLTW/movies?action=list" class="btn btn-secondary">Hủy</a>

        </form>

        <script src="https://cdn.ckeditor.com/4.25.1/standard/ckeditor.js"></script>

        <script>
            CKEDITOR.replace('description', {
            });
        </script>

    </body>
</html>
