<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="model.Movie" %>
<%@ page import="model.User" %>
<%
    Movie movie = (Movie) request.getAttribute("movie");
    String errorMessage = (String) request.getAttribute("errorMessage");
    boolean isEdit = movie != null && movie.getId() > 0;
    
    User admin = (User) session.getAttribute("user");
    if (admin == null || !admin.isAdmin()) {
        response.sendRedirect("../home.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= isEdit ? "Sửa phim" : "Thêm phim mới" %> - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .form-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
            margin: 30px auto;
            max-width: 800px;
        }
        .form-header {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
            text-align: center;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark" style="background: rgba(26, 26, 26, 0.95);">
        <div class="container-fluid">
            <a class="navbar-brand" href="<%= request.getContextPath() %>/admin/movie/list">
                <i class="bi bi-arrow-left"></i> Quay lại
            </a>
            <div class="ms-auto">
                <a href="<%= request.getContextPath() %>/logout.jsp" class="btn btn-outline-light">
                    <i class="bi bi-box-arrow-right"></i> Đăng xuất
                </a>
            </div>
        </div>
    </nav>

    <div class="container py-4">
        <div class="form-container">
            <div class="form-header">
                <h2><i class="bi bi-film"></i> <%= isEdit ? "Sửa phim" : "Thêm phim mới" %></h2>
            </div>

            <% if (errorMessage != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-triangle"></i> <%= errorMessage %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } %>

            <form method="post" action="<%= request.getContextPath() %>/admin/movie/save">
                <% if (isEdit) { %>
                    <input type="hidden" name="id" value="<%= movie.getId() %>">
                <% } %>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="title" class="form-label">Tiêu đề <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" id="title" name="title" 
                               value="<%= movie != null ? movie.getTitle() : "" %>" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="genre" class="form-label">Thể loại</label>
                        <input type="text" class="form-control" id="genre" name="genre" 
                               value="<%= movie != null ? movie.getGenre() : "" %>">
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="director" class="form-label">Đạo diễn</label>
                        <input type="text" class="form-control" id="director" name="director" 
                               value="<%= movie != null ? movie.getDirector() : "" %>">
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="releaseYear" class="form-label">Năm phát hành</label>
                        <input type="number" class="form-control" id="releaseYear" name="releaseYear" 
                               value="<%= movie != null ? movie.getReleaseYear() : "" %>"
                               onchange="validateDateYear()">
                    </div>
                </div>

                <div class="mb-3">
                    <label for="releaseDate" class="form-label">Ngày phát hành</label>
                    <input type="date" class="form-control" id="releaseDate" name="releaseDate" 
                           value="<%= movie != null && movie.getReleaseDate() != null ? movie.getReleaseDate() : "" %>"
                           onchange="validateDateYear()">
                    <small class="text-muted" id="dateYearError" style="color: red; display: none;">
                        Năm trong ngày phát hành phải khớp với năm phát hành đã nhập.
                    </small>
                </div>

                <div class="mb-3">
                    <label for="posterUrl" class="form-label">URL Poster</label>
                    <input type="text" class="form-control" id="posterUrl" name="posterUrl" 
                           value="<%= movie != null ? movie.getPosterUrl() : "" %>">
                </div>

                <div class="mb-3">
                    <label for="description" class="form-label">Mô tả</label>
                    <textarea class="form-control" id="description" name="description" rows="3"><%= movie != null ? movie.getDescription() : "" %></textarea>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="views" class="form-label">Lượt xem</label>
                        <input type="number" class="form-control" id="views" name="views" 
                               value="<%= movie != null ? movie.getViews() : "0" %>" min="0">
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="duration" class="form-label">Thời lượng (phút) <span class="text-danger">*</span></label>
                        <input type="number" class="form-control" id="duration" name="duration" 
                               value="<%= movie != null ? movie.getDuration() : "" %>" min="1" required>
                    </div>
                </div>

                <div class="mb-3">
                    <label for="trailerUrl" class="form-label">URL Trailer</label>
                    <input type="text" class="form-control" id="trailerUrl" name="trailerUrl" 
                           value="<%= movie != null ? movie.getTrailerUrl() : "" %>">
                </div>

                <div class="mb-3">
                    <label for="mainActors" class="form-label">Diễn viên chính</label>
                    <input type="text" class="form-control" id="mainActors" name="mainActors" 
                           value="<%= movie != null && movie.getMainActors() != null ? movie.getMainActors() : "" %>">
                </div>

                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-check-circle"></i> <%= isEdit ? "Cập nhật" : "Thêm mới" %>
                    </button>
                    <a href="<%= request.getContextPath() %>/admin/movie/list" class="btn btn-secondary">
                        <i class="bi bi-x-circle"></i> Hủy
                    </a>
                </div>
            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function validateDateYear() {
            const releaseYear = document.getElementById('releaseYear').value;
            const releaseDate = document.getElementById('releaseDate').value;
            const errorMsg = document.getElementById('dateYearError');
            
            if (releaseYear && releaseDate) {
                const dateYear = new Date(releaseDate).getFullYear();
                const year = parseInt(releaseYear);
                
                if (dateYear !== year) {
                    errorMsg.style.display = 'block';
                    return false;
                } else {
                    errorMsg.style.display = 'none';
                }
            } else {
                errorMsg.style.display = 'none';
            }
            return true;
        }
        
        // Validate on form submit
        document.querySelector('form').addEventListener('submit', function(e) {
            if (!validateDateYear()) {
                e.preventDefault();
                alert('Vui lòng đảm bảo năm trong ngày phát hành khớp với năm phát hành đã nhập.');
                return false;
            }
        });
    </script>
</body>
</html>
