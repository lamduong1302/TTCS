<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Movie" %>
<%@ page import="dao.MovieDAO" %>
<%
    String movieIdStr = request.getParameter("movieId");
    Movie movie = null;
    if (movieIdStr != null) {
        int movieId = Integer.parseInt(movieIdStr);
        MovieDAO dao = new MovieDAO(); 
        movie = dao.getMovieById(movieId); 
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đặt vé - <%= (movie != null) ? movie.getTitle() : "Phim không tồn tại" %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
<div class="container py-5">
    <% if (movie != null) { %>
    <h2>Đặt vé cho phim: <%= movie.getTitle() %></h2>
    <p><strong>Rạp chiếu:</strong> CGG Nguyễn Trãi, Quận 5, TP.HCM</p>
    <form action="ConfirmBookingServlet" method="post">
        <input type="hidden" name="movieId" value="<%= movie.getId() %>" />

        <div class="mb-3">
            <label for="showtime" class="form-label">Chọn suất chiếu</label>
            <select name="showtime" id="showtime" class="form-select" required>
                <option value="2025-06-01 18:00">01/06/2025 - 18:00</option>
                <option value="2025-06-01 20:30">01/06/2025 - 20:30</option>
                <option value="2025-06-02 17:00">02/06/2025 - 17:00</option>
            </select>
        </div>

        <div class="mb-3">
            <label for="quantity" class="form-label">Số lượng vé</label>
            <input type="number" name="quantity" id="quantity" class="form-control" min="1" max="10" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Chọn vị trí ghế (tối đa <span id="maxSeats"><%= 10 %></span> ghế):</label>
            <div id="seat-selection" class="d-flex flex-wrap" style="max-width: 400px;">
                <% 
                    String[] rows = {"A", "B", "C", "D", "E"};
                    int seatsPerRow = 8;
                    for (String row : rows) {
                        for (int seatNum = 1; seatNum <= seatsPerRow; seatNum++) {
                            String seatId = row + seatNum;
                %>
                <div class="form-check me-3 mb-2">
                    <input class="form-check-input seat-checkbox" type="checkbox" 
                           name="selectedSeats" value="<%= seatId %>" id="<%= seatId %>">
                    <label class="form-check-label" for="<%= seatId %>"><%= seatId %></label>
                </div>
                <% 
                        }
                    }
                %>
            </div>
            <small class="text-muted">Vui lòng chọn đúng số ghế tương ứng với số lượng vé.</small>
            <div class="text-danger" id="seat-error" style="display:none;">Bạn phải chọn số ghế đúng với số lượng vé.</div>
        </div>

        <button type="submit" class="btn btn-success">Xác nhận đặt vé</button>
    </form>

    <% } else { %>
        <p class="text-danger">Không tìm thấy thông tin phim để đặt vé.</p>
    <% } %>
    </div>
    <script>
    const quantityInput = document.getElementById('quantity');
    const seatCheckboxes = document.querySelectorAll('.seat-checkbox');
    const seatError = document.getElementById('seat-error');

    function validateSeatSelection() {
        const quantity = parseInt(quantityInput.value) || 0;
        const selectedSeats = Array.from(seatCheckboxes).filter(cb => cb.checked);
        
        if (selectedSeats.length !== quantity) {
            seatError.style.display = 'block';
            return false;
        } else {
            seatError.style.display = 'none';
            return true;
        }
    }

    document.querySelector('form').addEventListener('submit', function(e) {
        if (!validateSeatSelection()) {
            e.preventDefault();
            alert("Vui lòng chọn đúng số lượng ghế tương ứng với số vé!");
        }
    });

    quantityInput.addEventListener('change', validateSeatSelection);
    seatCheckboxes.forEach(cb => cb.addEventListener('change', validateSeatSelection));
    </script>

</body>
</html>
