<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="model.*, dao.*, java.util.*, java.text.SimpleDateFormat" %>
<%
    String movieIdStr = request.getParameter("movieId");
    String showtimeIdStr = request.getParameter("showtimeId");
    
    Movie movie = null;
    Showtime showtime = null;
    Cinema cinema = null;
    Room room = null;
    List<Seat> seats = new ArrayList<>();
    Map<String, String> seatStatusMap = new HashMap<>(); // seatCode -> status (available, reserved, booked)
    
    // --- PHẦN JAVA LOGIC: LẤY DỮ LIỆU TỪ DB ---
    if (movieIdStr != null && !movieIdStr.isEmpty()) {
        try {
            int movieId = Integer.parseInt(movieIdStr);
            movie = new MovieDAO().getMovieById(movieId);
            
            // Lấy thông tin suất chiếu
            if (showtimeIdStr != null && !showtimeIdStr.isEmpty()) {
                int showtimeId = Integer.parseInt(showtimeIdStr);
                showtime = new ShowtimeDAO().getShowtimeById(showtimeId);
                
                if (showtime != null) {
                    cinema = new CinemaDAO().getCinemaById(showtime.getCinemaId());
                    room = new RoomDAO().getRoomById(showtime.getRoomId());
                    
                    // Lấy danh sách tất cả ghế trong phòng
                    seats = new SeatDAO().getSeatsByRoomId(showtime.getRoomId());
                    
                    // Lấy trạng thái ghế đã đặt trong suất chiếu này
                    List<ShowtimeSeat> showtimeSeats = new ShowtimeSeatDAO().getShowtimeSeatsByShowtimeId(showtimeId);
                    
                    // Map ID ghế -> Trạng thái
                    Map<Integer, String> seatIdStatusMap = new HashMap<>();
                    for (ShowtimeSeat ss : showtimeSeats) {
                        seatIdStatusMap.put(ss.getSeatId(), ss.getStatus());
                    }
                    
                    // Map Mã ghế (A1) -> Trạng thái (để render giao diện ban đầu)
                    for (Seat seat : seats) {
                        String seatCode = seat.getSeatRow() + seat.getSeatNumber();
                        String status = seatIdStatusMap.getOrDefault(seat.getId(), "available");
                        seatStatusMap.put(seatCode, status);
                    }
                }
            }
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }
    }
    
    // Validate cơ bản
    if (movie == null) {
        response.sendRedirect("home.jsp");
        return;
    }
    
    if (showtimeIdStr != null && showtime == null) {
        session.setAttribute("errorMessage", "Suất chiếu không tồn tại hoặc đã bị hủy.");
        response.sendRedirect("movie-detail?id=" + movie.getId());
        return;
    }
    
    User user = (User) session.getAttribute("user");
    if (user == null) {
        String currentUrl = request.getRequestURI() + "?" + request.getQueryString();
        session.setAttribute("redirectUrl", currentUrl);
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đặt vé - <%= movie.getTitle() %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; padding: 20px 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .booking-container { max-width: 900px; margin: 0 auto; background: white; border-radius: 15px; padding: 30px; box-shadow: 0 10px 40px rgba(0,0,0,0.2); }
        .movie-info { background: linear-gradient(135deg, #2c3e50 0%, #3498db 100%); color: white; padding: 20px; border-radius: 10px; margin-bottom: 30px; }
        .seat-map { background: #f8f9fa; padding: 20px; border-radius: 10px; margin: 20px 0; border: 1px solid #e9ecef; }
        .screen { background: #2c3e50; color: white; text-align: center; padding: 10px; margin-bottom: 40px; border-radius: 5px 5px 50% 50%; font-weight: bold; letter-spacing: 5px; text-transform: uppercase; box-shadow: 0 10px 15px -3px rgba(0,0,0,0.3); width: 80%; margin-left: auto; margin-right: auto; }
        .seat-row { display: flex; justify-content: center; align-items: center; gap: 8px; margin-bottom: 8px; }
        .row-label { width: 30px; font-weight: bold; text-align: center; color: #555; }
        .seat { width: 38px; height: 38px; border: 1px solid #ccc; border-radius: 6px; display: flex; align-items: center; justify-content: center; cursor: pointer; font-size: 0.8rem; font-weight: 600; user-select: none; transition: all 0.2s ease; background: white; }
        
        /* Trạng thái ghế */
        .seat.available { color: #333; }
        .seat.available:hover { background: #d4edda; border-color: #28a745; transform: scale(1.1); }
        .seat.selected { background: #28a745; color: white; border-color: #28a745; transform: scale(1.1); box-shadow: 0 0 8px rgba(40, 167, 69, 0.5); }
        .seat.booked { background: #dc3545; color: white; border-color: #dc3545; cursor: not-allowed; opacity: 0.7; }
        .seat.reserved { background: #ffc107; color: #333; border-color: #ffc107; cursor: not-allowed; opacity: 0.7; }
        
        .legend { display: flex; justify-content: center; gap: 20px; margin-top: 20px; padding-top: 20px; border-top: 1px solid #eee; }
        .legend-item { display: flex; align-items: center; gap: 8px; font-size: 0.9rem; }
        .legend-seat { width: 20px; height: 20px; border-radius: 4px; border: 1px solid #ccc; }
    </style>
</head>
<body>
    <div class="container">
        <div class="booking-container">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="m-0 fw-bold text-dark">Đặt vé xem phim</h2>
                <a href="movie-detail?id=<%= movie.getId() %>" class="btn btn-outline-secondary btn-sm"><i class="bi bi-arrow-left"></i> Quay lại</a>
            </div>

            <div class="movie-info">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <h3 class="fw-bold mb-1"><%= movie.getTitle() %></h3>
                        <small class="opacity-75"><%= movie.getGenre() %> | <%= movie.getReleaseYear() %></small>
                    </div>
                    <div class="col-md-4 text-md-end mt-3 mt-md-0">
                        <span class="badge bg-light text-dark fs-6"><%= movie.getDuration() %> phút</span>
                    </div>
                </div>
            </div>

            <% if (showtime != null) { %>
            <div class="card bg-light border-0 mb-4">
                <div class="card-body">
                    <div class="row text-center text-md-start">
                        <div class="col-md-4 mb-2 mb-md-0">
                            <small class="text-muted d-block">Rạp & Phòng chiếu</small>
                            <strong><%= cinema != null ? cinema.getName() : "N/A" %></strong> - <%= room != null ? room.getRoomName() : "N/A" %>
                        </div>
                        <div class="col-md-4 mb-2 mb-md-0">
                            <small class="text-muted d-block">Thời gian</small>
                            <strong>
                                <% 
                                    if (showtime.getShowDate() != null) {
                                        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
                                        out.print(sdf.format(showtime.getShowDate()));
                                    }
                                %>
                            </strong> 
                            lúc <span class="text-primary fw-bold"><%= showtime.getShowTime().toString().substring(0, 5) %></span>
                        </div>
                        <div class="col-md-4">
                            <small class="text-muted d-block">Giá vé đơn</small>
                            <strong class="text-danger fs-5"><%= String.format("%,.0f", showtime.getPrice()) %> đ</strong>
                        </div>
                    </div>
                </div>
            </div>
            <% } else { %>
            <div class="alert alert-warning">
                <i class="bi bi-exclamation-triangle"></i> Vui lòng chọn suất chiếu từ trang chi tiết phim.
            </div>
            <% } %>

            <form action="ConfirmBookingServlet" method="post" id="bookingForm">
                <input type="hidden" name="movieId" value="<%= movie.getId() %>">
                <% if (showtime != null) { %>
                <input type="hidden" name="showtimeId" value="<%= showtime.getId() %>">
                <input type="hidden" name="cinemaId" value="<%= showtime.getCinemaId() %>">
                <input type="hidden" name="roomId" value="<%= showtime.getRoomId() %>">
                <% } %>
                
                <div class="row mb-4 align-items-end">
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Số lượng vé muốn mua:</label>
                        <select name="quantity" id="quantity" class="form-select border-primary" required>
                            <% for(int i=1; i<=8; i++) { %>
                                <option value="<%= i %>"><%= i %> vé</option>
                            <% } %>
                        </select>
                    </div>
                    <div class="col-md-8 text-md-end mt-3 mt-md-0">
                        <h4 class="m-0">Tạm tính: <span id="totalPrice" class="text-primary fw-bold">0 đ</span></h4>
                    </div>
                </div>

                <div class="screen">MÀN HÌNH</div>
                
                <div class="seat-map">
                    <div id="seatMap" class="text-center" style="min-height: 200px; display: flex; flex-direction: column; justify-content: center;">
                        <div class="spinner-border text-primary mx-auto" role="status"></div>
                    </div>
                </div>

                <div class="legend">
                    <div class="legend-item"><div class="legend-seat seat available"></div> Trống</div>
                    <div class="legend-item"><div class="legend-seat seat selected"></div> Đang chọn</div>
                    <div class="legend-item"><div class="legend-seat seat booked"></div> Đã bán</div>
                    <div class="legend-item"><div class="legend-seat seat reserved"></div> Bảo trì</div>
                </div>

                <div id="selectedSeatsInfo" class="alert alert-success mt-4 d-flex justify-content-between align-items-center" style="display: none !important;">
                    <span>Ghế đang chọn: <strong id="seatsList" class="fs-5"></strong></span>
                </div>

                <div class="d-grid gap-2 mt-4">
                    <% if (showtime != null) { %>
                    <button type="submit" class="btn btn-success btn-lg fw-bold py-3" id="submitBtn" disabled>
                        THANH TOÁN & XÁC NHẬN
                    </button>
                    <% } %>
                </div>
            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // --- 1. CHUẨN BỊ DỮ LIỆU TỪ SERVER (JSP to JS) ---
        const quantitySelect = document.getElementById('quantity');
        const seatMap = document.getElementById('seatMap');
        const submitBtn = document.getElementById('submitBtn');
        const seatsListLabel = document.getElementById('seatsList');
        const selectedSeatsInfo = document.getElementById('selectedSeatsInfo');
        const totalPriceLabel = document.getElementById('totalPrice');
        const bookingForm = document.getElementById('bookingForm');
        
        // Mảng chứa ID ghế để gửi về server (Quan trọng)
        let selectedSeatIds = [];
        // Mảng chứa Mã ghế để hiển thị (A1, A2)
        let selectedSeatCodes = [];
        
        const pricePerTicket = <%= (showtime != null && showtime.getPrice() != null) ? showtime.getPrice().doubleValue() : 0 %>;
        
        // Parse dữ liệu ghế từ Java Object sang JSON Object
        const seatsData = [
            <% if (showtime != null && seats != null && !seats.isEmpty()) { 
                boolean first = true;
                for (Seat seat : seats) {
                    if (seat != null) {
                        if (!first) out.print(",");
                        // Tạo mã ghế (A + 1 = A1)
                        String seatCode = seat.getSeatRow() + seat.getSeatNumber();
                        // Lấy trạng thái từ map
                        String status = seatStatusMap.getOrDefault(seatCode, "available");
                        
                        out.print("{");
                        out.print("\"id\":" + seat.getId() + ","); // ID ghế (QUAN TRỌNG)
                        out.print("\"row\":\"" + seat.getSeatRow() + "\",");
                        out.print("\"number\":" + seat.getSeatNumber() + ",");
                        out.print("\"code\":\"" + seatCode + "\",");
                        out.print("\"status\":\"" + status + "\"");
                        out.print("}");
                        first = false;
                    }
                }
            } %>
        ];

        // --- 2. HÀM RENDER SƠ ĐỒ GHẾ ---
        function renderSeats() {
            if (seatsData.length === 0) {
                seatMap.innerHTML = '<p class="text-muted">Chưa có thông tin ghế hoặc vui lòng chọn suất chiếu.</p>';
                return;
            }
            
            // Nhóm ghế theo hàng (Row A, Row B...)
            const rows = {};
            seatsData.forEach(seat => {
                if (!rows[seat.row]) rows[seat.row] = [];
                rows[seat.row].push(seat);
            });
            
            // Sắp xếp hàng theo thứ tự alphabet (A, B, C...)
            const sortedRows = Object.keys(rows).sort();
            
            let html = '';
            sortedRows.forEach(rowName => {
                html += '<div class="seat-row">';
                html += '<div class="row-label">' + rowName + '</div>';
                
                // Sắp xếp ghế trong hàng theo số (1, 2, 3...)
                rows[rowName].sort((a, b) => a.number - b.number).forEach(seat => {
                    // Logic CSS class
                    let cssClass = 'available';
                    if(seat.status === 'booked') cssClass = 'booked';
                    if(seat.status === 'reserved') cssClass = 'reserved';
                    
                    // Render từng ô ghế (Tránh dùng backtick ở đây để an toàn)
                    // Sử dụng đóng chuỗi và cộng chuỗi truyền thống
                    html += '<div class="seat ' + cssClass + '" ' +
                            'title="Ghế ' + seat.code + '" ' +
                            'onclick="toggleSeat(' + seat.id + ', \'' + seat.code + '\', \'' + seat.status + '\', this)">' +
                            seat.number +
                            '</div>';
                });
                html += '</div>';
            });
            
            seatMap.innerHTML = html;
        }

        // --- 3. HÀM XỬ LÝ CHỌN GHẾ (Logic cốt lõi) ---
        function toggleSeat(seatId, seatCode, currentStatus, element) {
            // Chặn click nếu ghế không trống
            if (currentStatus !== 'available') {
                alert('Ghế này đã được đặt hoặc không khả dụng.');
                return;
            }

            const maxQty = parseInt(quantitySelect.value);
            const index = selectedSeatIds.indexOf(seatId);

            if (index > -1) {
                // TRƯỜNG HỢP: Bỏ chọn (Deselect)
                selectedSeatIds.splice(index, 1);
                selectedSeatCodes.splice(index, 1);
                element.classList.remove('selected');
            } else {
                // TRƯỜNG HỢP: Chọn mới (Select)
                if (selectedSeatIds.length >= maxQty) {
                    alert('Bạn chỉ được chọn tối đa ' + maxQty + ' vé. Hãy bỏ chọn ghế cũ trước.');
                    return;
                }
                selectedSeatIds.push(seatId);
                selectedSeatCodes.push(seatCode);
                element.classList.add('selected');
            }

            updateUI();
        }

        // --- 4. CẬP NHẬT UI & FORM ---
        function updateUI() {
            // A. Cập nhật Text hiển thị
            if (selectedSeatCodes.length > 0) {
                seatsListLabel.textContent = selectedSeatCodes.join(', ');
                selectedSeatsInfo.style.setProperty('display', 'flex', 'important');
            } else {
                selectedSeatsInfo.style.setProperty('display', 'none', 'important');
            }

            // B. Tính tiền hiển thị
            const total = selectedSeatIds.length * pricePerTicket;
            totalPriceLabel.textContent = new Intl.NumberFormat('vi-VN').format(total) + ' đ';

            // C. Tạo Input Hidden để gửi về Servlet (QUAN TRỌNG NHẤT)
            // Xóa các input cũ
            const oldInputs = document.querySelectorAll('input[name="selectedSeats"]');
            oldInputs.forEach(input => input.remove());

            // Tạo input mới từ mảng IDs
            selectedSeatIds.forEach(id => {
                const input = document.createElement('input');
                input.type = 'hidden';
                input.name = 'selectedSeats'; // Servlet: request.getParameterValues("selectedSeats")
                input.value = id;             // Giá trị gửi đi là ID (VD: 105), không phải Code (VD: A1)
                bookingForm.appendChild(input);
            });

            // D. Bật/Tắt nút Submit
            const requiredQty = parseInt(quantitySelect.value);
            const isValid = (selectedSeatIds.length === requiredQty) && (requiredQty > 0);
            submitBtn.disabled = !isValid;
            
            // --- SỬA LỖI HTTP 500 Ở ĐÂY: DÙNG CỘNG CHUỖI THAY VÌ TEMPLATE LITERAL ---
            if(isValid) {
                submitBtn.innerHTML = 'THANH TOÁN ' + new Intl.NumberFormat('vi-VN').format(total) + ' đ';
            } else {
                submitBtn.innerHTML = 'Vui lòng chọn đủ ' + requiredQty + ' ghế';
            }
        }

        // --- 5. SỰ KIỆN KHI ĐỔI SỐ LƯỢNG VÉ ---
        quantitySelect.addEventListener('change', function() {
            const newQty = parseInt(this.value);
            
            // Nếu số lượng mới nhỏ hơn số ghế đã chọn -> Reset lại toàn bộ
            if (selectedSeatIds.length > newQty) {
                selectedSeatIds = [];
                selectedSeatCodes = [];
                // Xóa class 'selected' trên giao diện
                document.querySelectorAll('.seat.selected').forEach(el => el.classList.remove('selected'));
                alert('Số lượng thay đổi, vui lòng chọn lại ghế.');
            }
            updateUI();
        });

        // --- INIT ---
        renderSeats();
        updateUI();

    </script>
</body>
</html>