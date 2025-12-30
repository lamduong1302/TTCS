PHẦN I. GIỚI THIỆU HỆ THỐNG QUẢN LÝ RẠP CHIẾU PHIM
1.1. Các chức năng chính của hệ thống quản lý rạp chiếu phim
Hệ thống quản lý rạp chiếu phim được xây dựng nhằm tự động hóa toàn bộ quy trình vận hành của một rạp, từ việc giới thiệu phim, quản lý phòng chiếu, suất chiếu cho đến đặt vé, thanh toán và quản trị dữ liệu. Các chức năng chính của hệ thống bao gồm:
1.1.1. Chức năng dành cho khách hàng
• Xem danh sách phim: hiển thị phim đang chiếu, sắp chiếu, phim nổi bật và phim mới cập nhật theo thời gian thực.
• Xem chi tiết phim: mô tả nội dung, thời lượng, thể loại, diễn viên, đạo diễn, poster và trailer.
• Xem suất chiếu của từng phim theo rạp, ngày và phòng chiếu.
• Chọn ghế: hiển thị sơ đồ ghế trực quan, phân biệt ghế thường, VIP, đôi và trạng thái ghế (trống, đã đặt, đang được giữ).
• Đặt vé: thêm ghế vào giỏ vé, kiểm tra tổng tiền và xác nhận đặt vé.
• Thanh toán: hỗ trợ thanh toán trực tuyến qua PayPal, VNPay, hoặc thanh toán tại rạp tùy cấu hình.
• Giỏ hàng: lưu trữ tạm thời các ghế đã chọn trước khi thanh toán.
• Xem vé đã đặt: khách hàng có thể theo dõi lịch sử vé và thông tin suất chiếu đã mua.
• Quản lý tài khoản: đăng ký, đăng nhập, lưu trữ thông tin cá nhân và lịch sử giao dịch.
1.1.2. Chức năng dành cho quản trị viên (Admin)
• Quản lý phim: thêm phim mới, chỉnh sửa thông tin, cập nhật poster, thay đổi trạng thái và xóa phim.
• Quản lý rạp: tạo rạp mới, chỉnh sửa thông tin rạp, địa chỉ và liên hệ.
• Quản lý phòng chiếu: thêm phòng chiếu, thiết lập số lượng ghế, loại ghế và cấu trúc ghế từng phòng.
• Quản lý suất chiếu: tạo suất chiếu mới, điều chỉnh thời gian suất chiếu và gán phim vào phòng chiếu.
• Quản lý đơn đặt vé: xem các đơn đã đặt, lọc theo ngày, phim hoặc rạp, duyệt đơn, hủy đơn nếu cần.
• Quản lý thanh toán: xem trạng thái thanh toán của từng đơn, theo dõi giao dịch PayPal.
• Báo cáo và thống kê: doanh thu theo ngày, theo phim, theo suất chiếu hoặc theo từng rạp.
1.1.3. Chức năng hệ thống
• Kiểm tra trùng ghế theo thời gian thực bằng cách khóa ghế tạm thời khi người dùng đang chọn.
• Lưu toàn bộ thao tác đặt vé trong session để tránh mất dữ liệu khi tải lại trang.
• Ghi nhận thanh toán và tự động cập nhật trạng thái đơn hàng.
• Bảo mật dữ liệu đăng nhập bằng mã hóa mật khẩu.
• Tích hợp PayPal API và VNPay API để xử lý giao dịch quốc tế và trong nước an toàn.
• Quản lý giỏ hàng: lưu trữ các ghế đã chọn vào database để đảm bảo không mất dữ liệu khi người dùng đăng nhập lại.
1.2. Lợi ích của hệ thống quản lý rạp chiếu phim
Hệ thống mang lại nhiều lợi ích thiết thực cho khách hàng, nhân viên và ban quản lý rạp.
1. Lợi ích đối với khách hàng
• Tiện lợi khi đặt vé mọi lúc, mọi nơi mà không cần đến trực tiếp rạp.
• Giảm thời gian chờ đợi, hạn chế tình trạng xếp hàng dài tại quầy vé.
• Chọn ghế trực quan, đảm bảo chính xác và minh bạch.
• Thanh toán online nhanh chóng và an toàn.
• Lịch sử vé được lưu trữ đầy đủ giúp khách dễ dàng kiểm tra lại.
2. Lợi ích đối với nhân viên vận hành
• Giảm tải khối lượng công việc tại quầy bán vé.
• Tránh sai sót khi bán vé thủ công.
• Dễ dàng tra cứu thông tin suất chiếu, phòng chiếu và tình trạng ghế.
• Hỗ trợ xử lý đơn đặt vé nhanh chóng.
3. Lợi ích đối với quản lý rạp
• Quản lý tập trung toàn bộ hoạt động của rạp: phim – phòng – suất chiếu – doanh thu.
• Theo dõi doanh thu theo từng phim, từng ngày hoặc từng suất chiếu.
• Hỗ trợ đưa ra quyết định điều chỉnh lịch chiếu phù hợp theo nhu cầu.
• Hạn chế thất thoát doanh thu nhờ dữ liệu rõ ràng và minh bạch.
• Có thể mở rộng hệ thống khi rạp tăng thêm chi nhánh mới.
4. Lợi ích đối với toàn hệ thống
• Đồng bộ dữ liệu liên tục, giảm xung đột ghế trống – ghế bán.
• Mở rộng linh hoạt mà không ảnh hưởng đến cấu trúc hệ thống.
• Tự động hóa 70% quy trình vận hành rạp phim.
• Đảm bảo tính chính xác và an toàn trong quá trình thanh toán.
PHẦN II: PHÂN TÍCH YÊU CẦU
2.1. Quản lý khách hàng
Hệ thống quản lý rạp chiếu phim cho phép quản lý toàn bộ thông tin người dùng bao gồm tài khoản, thông tin cá nhân và lịch sử đặt vé. Các yêu cầu chính:
• Người dùng có thể đăng ký tài khoản bằng email, tên đăng nhập và mật khẩu.
• Hệ thống lưu trữ thông tin khách hàng: họ tên, email, số điện thoại, lịch sử giao dịch.
• Người dùng có thể đăng nhập, đăng xuất và cập nhật thông tin cá nhân.
• Hệ thống phân quyền khách hàng và quản trị viên để đảm bảo bảo mật.
• Lưu lại lịch sử vé đã đặt để khách hàng có thể xem lại bất cứ lúc nào.
2.2. Quản lý sản phẩm
Trong hệ thống rạp chiếu phim, “sản phẩm” tương đương với phim và các nội dung liên quan như suất chiếu và phòng chiếu.
Hệ thống cần đáp ứng:
• Quản lý danh sách phim: phim đang chiếu, sắp chiếu.
• Lưu trữ thông tin chi tiết của từng phim (tên phim, thể loại, thời lượng, mô tả, diễn viên, đạo diễn, poster).
• Quản lý phòng chiếu: số ghế, loại ghế, sơ đồ ghế.
• Quản lý suất chiếu: giờ chiếu, phòng chiếu, giá vé.
• Tìm kiếm phim theo tên, thể loại hoặc thời gian chiếu.
2.3. Quản lý đơn hàng và giao dịch
Trong bối cảnh rạp chiếu phim, đơn hàng tương ứng với đơn đặt vé.
Yêu cầu hệ thống:
• Khi khách chọn ghế, hệ thống kiểm tra trạng thái ghế theo thời gian thực.
• Mỗi đơn hàng bao gồm thông tin suất chiếu, danh sách ghế, thời gian đặt và tổng tiền.
• Hệ thống lưu lại đơn hàng ở trạng thái "pending" trước khi thanh toán.
• Sau khi thanh toán, đơn hàng được chuyển sang trạng thái "paid".
• Admin có thể xem danh sách đơn hàng và lọc theo thời gian, phim hoặc người dùng.
• Hỗ trợ hủy đơn trong trường hợp khách không hoàn tất thanh toán.
2.4. Báo cáo doanh thu
Hệ thống quản lý rạp chiếu phim phải cung cấp các báo cáo sau:
• Doanh thu theo ngày, tuần hoặc tháng.
• Doanh thu theo từng phim.
• Doanh thu theo từng suất chiếu hoặc từng phòng.
• Số lượng vé bán ra theo từng khoảng thời gian.
• Danh sách phim được đặt nhiều nhất.
Báo cáo giúp ban quản lý đánh giá hiệu quả kinh doanh và đưa ra quyết định phù hợp.
2.5. Hiệu suất hệ thống
Để đảm bảo hoạt động ổn định, hệ thống cần:
• Xử lý số lượng lớn người dùng truy cập đồng thời trong giờ cao điểm.
• Hiển thị tình trạng ghế theo thời gian thực mà không bị trễ hoặc bị trùng ghế.
• Tối ưu truy vấn để hệ thống phản hồi nhanh trong các thao tác xem phim, chọn ghế, đặt vé.
• Đảm bảo thanh toán diễn ra nhanh chóng và an toàn.
2.6. Tính bảo mật
Hệ thống phải tuân thủ các yêu cầu bảo mật sau:
• Mật khẩu người dùng phải được mã hóa khi lưu trong cơ sở dữ liệu.
• Hệ thống phân quyền rõ ràng giữa người dùng và quản trị viên.
• Dữ liệu giao dịch phải được bảo vệ bởi giao thức bảo mật của PayPal.
• Ngăn chặn các hành vi truy cập trái phép vào trang admin.
• Kiểm soát session để tránh bị chiếm quyền truy cập.
2.7. Khả năng mở rộng
Hệ thống cần được thiết kế linh hoạt để dễ dàng mở rộng trong tương lai:
• Cho phép thêm nhiều rạp chiếu mới, nhiều phòng chiếu hoặc loại ghế mới mà không ảnh hưởng đến hệ thống.
• Đã tích hợp PayPal và VNPay, có thể mở rộng thêm MOMO, ZaloPay trong tương lai.
• Hỗ trợ phát triển ứng dụng di động dựa trên API sẵn có.
• Có thể mở rộng thành hệ thống quản lý chuỗi rạp phim lớn.

PHẦN III: MÔ HÌNH HÓA HỆ THỐNG
3.1. Các hồ sơ thu thập được
Đối với hệ thống quản lý rạp chiếu phim, các hồ sơ thu thập được tương ứng với các chứng từ, tài liệu và thông tin phát sinh trong hoạt động đặt vé và thanh toán. Dưới đây là hai loại hồ sơ chính được sử dụng để phân tích nghiệp vụ.
3.1.1. Vé xem phim 
Đây là chứng từ được sinh ra khi khách hàng hoàn thành đặt vé. Vé xem phim bao gồm:
• Mã đơn đặt vé
• Tên phim
• Giờ chiếu – ngày chiếu
• Số ghế – vị trí ghế
• Tên phòng chiếu
• Tên rạp
• Giá vé
• Hình thức thanh toán
• Thời gian đặt vé
• Mã giao dịch PayPal (nếu có)
Vé xem phim giữ vai trò như “hóa đơn bán hàng” trong hệ thống rạp chiếu phim.
3.1.2. Chứng từ thanh toán 
Đây là hồ sơ thể hiện giao dịch tài chính giữa khách hàng và hệ thống rạp chiếu phim.
Thông tin bao gồm:
• Mã thanh toán
• Mã đơn hàng
• Số tiền thanh toán
• Thời gian thanh toán
• Phương thức thanh toán (PayPal, VNPay hoặc tại rạp)
• Mã giao dịch PayPal trả về (transaction_code)
• Trạng thái giao dịch (thành công/thất bại)
Hồ sơ này được lưu trong bảng bookings (các trường payment_method, transaction_code, status).
3.2. Bảng phân tích xác định chức năng, tác nhân và hồ sơ
Bảng này mô tả vai trò của từng tác nhân, chức năng tương ứng và hồ sơ được sử dụng.
Tác nhân	Chức năng	Hồ sơ liên quan
Khách hàng	Xem phim, chọn ghế, đặt vé, thanh toán	Vé xem phim, chứng từ thanh toán
Admin hệ thống	Quản lý phim	Thông tin phim
Admin rạp	Quản lý rạp, phòng chiếu, suất chiếu	Phòng chiếu, suất chiếu
Admin đơn hàng	Kiểm tra đơn đặt vé	Vé xem phim
Hệ thống PayPal/VNPay	Xác thực thanh toán	Chứng từ thanh toán
Bảng này giúp xác định rõ đối tượng, nhiệm vụ và dữ liệu mà mỗi chức năng cần hoặc tạo ra.
3.3. Biểu đồ phân cấp chức năng
Biểu đồ phân cấp chức năng nhằm mô tả hệ thống từ tổng thể đến chi tiết, chia tách thành các nhóm chức năng chính phục vụ phân tích.
3.3.1. Biểu đồ phân cấp chức năng gộp (FHD tổng quát)
Hệ thống quản lý rạp chiếu phim được chia thành ba nhóm chức năng chính:
• Quản lý khách hàng
• Quản lý nội dung rạp (phim – phòng – suất chiếu)
• Quản lý đặt vé và thanh toán
Từ đó phân rã thành các chức năng nhỏ hơn như xem phim, chọn ghế, đặt vé, xử lý giao dịch, quản lý phim, quản lý phòng,…
3.3.2. Biểu đồ phân cấp chức năng chi tiết
Phân rã các chức năng con đến mức chức năng lá:
1.	Quản lý khách hàng
– Đăng ký
– Đăng nhập
– Cập nhật thông tin
– Xem vé
2.	Quản lý phim
– Thêm phim
– Sửa phim
– Xóa phim
– Hiển thị danh sách phim
3.	Quản lý phòng chiếu
– Thêm phòng
– Quản lý sơ đồ ghế
– Xóa hoặc sửa phòng
4.	Quản lý suất chiếu
– Tạo suất chiếu
– Cập nhật thời gian chiếu
– Gán phim vào phòng
5.	Đặt vé
– Xem lịch chiếu
– Chọn ghế
– Xác nhận đơn đặt
– Giữ ghế tạm thời
6.	Thanh toán
– Xử lý PayPal
– Xử lý VNPay
– Nhận mã giao dịch
– Cập nhật trạng thái vé
7.	Quản lý giỏ hàng
– Thêm ghế vào giỏ
– Xem giỏ hàng
– Xóa ghế khỏi giỏ
– Lưu giỏ hàng vào database
3.4. Mô tả chi tiết chức năng lá
Một số chức năng lá chính (luồng dữ liệu cụ thể xem mục 5.3):
•	Xem danh sách phim: HomeServlet/MovieListServlet nhận “Yêu cầu phim”, đọc bảng movies và trả danh sách kèm thông tin thể loại, thời lượng, poster.
•	Chọn ghế: booking.jsp gửi “Yêu cầu sơ đồ ghế”, SeatSelectionServlet đọc rooms, seats, showtime_seats để dựng sơ đồ; CartActionServlet ghi cart và cập nhật showtime_seats khi người dùng giữ ghế.
•	Thanh toán: payment.jsp tổng hợp cart, PayPalPaymentServlet hoặc ProcessPaymentServlet tạo giao dịch với PayPal/VNPay; callback cập nhật bookings, showtime_seats và trả kết quả trên my-tickets.jsp.
•	Quản lý phim (Admin): admin/Movie/*.jsp gửi yêu cầu CRUD tới MovieAdminServlet; dữ liệu được ghi vào movies và phản ánh lên giao diện khách.
3.5. Liệt kê hồ sơ sử dụng
Danh sách hồ sơ được tạo hoặc sử dụng trong hệ thống:
• Hồ sơ phim (Movie Profile)
• Hồ sơ phòng chiếu
• Hồ sơ suất chiếu
• Vé xem phim
• Chứng từ thanh toán
• Hồ sơ người dùng
• Hồ sơ đơn đặt vé (bookings)
• Hồ sơ giỏ hàng (cart)
PHẦN IV: PHÁT TRIỂN CÁC MÔ HÌNH PHÂN TÍCH
4.1. Biểu đồ luồng dữ liệu mức 0 (DFD Level 0)
DFD mức 0 mô tả tổng quan các tác nhân, tiến trình trung tâm và kho dữ liệu:
•	Tác nhân bên ngoài: (1) Khách hàng gửi yêu cầu đăng ký/đăng nhập/đặt vé và nhận vé điện tử. (2) Cổng thanh toán PayPal/VNPay nhận yêu cầu thanh toán và trả kết quả giao dịch. (3) Admin gửi yêu cầu quản trị danh mục và xem báo cáo.
•	Tiến trình trung tâm:
	0.0 Quản lý người dùng: xử lý đăng ký/đăng nhập, đọc/ghi bảng users, cung cấp session cho các tiến trình còn lại.
	1.0 Đặt vé: nhận yêu cầu của khách hàng, đọc dữ liệu phim/phòng/suất, ghi thông tin giữ ghế.
	2.0 Thanh toán: gửi/nhận dữ liệu tới cổng thanh toán, cập nhật booking và trạng thái ghế.
	3.0 Quản lý danh mục: cho phép admin CRUD phim, rạp, phòng, suất chiếu.
	4.0 Báo cáo: tổng hợp số liệu bookings/showtime_seats để hiển thị doanh thu, tỷ lệ lấp đầy.
	5.0 BookingScheduler: tiến trình nền mỗi phút giải phóng ghế quá hạn trong showtime_seats.
•	Các kho dữ liệu: users, movies, showtimes, rooms, seats, showtime_seats, bookings, cart, cinemas.
•	Luồng dữ liệu tiêu biểu:
	– Khách hàng đăng ký/đăng nhập → 0.0 Quản lý người dùng → ghi/đọc users → trả “Phiên làm việc”.
	– Khách hàng gửi “Yêu cầu danh sách phim/suất” → 1.0 Đặt vé → đọc movies/showtimes → trả “Danh sách phim/suất”.
	– Khách hàng gửi “Yêu cầu sơ đồ ghế” → 1.0 Đặt vé → đọc rooms/seats/showtime_seats → trả “Trạng thái ghế”.
	– 1.0 Đặt vé ghi “Giỏ hàng” vào cart và “Ghế giữ tạm” vào showtime_seats.
	– 2.0 Thanh toán gửi “Thông tin giao dịch” cho PayPal/VNPay, nhận “Kết quả thanh toán”, rồi ghi bookings và cập nhật showtime_seats.
	– Admin gửi “Yêu cầu cập nhật danh mục” → 3.0 Quản lý danh mục → ghi movies, cinemas, rooms, showtimes; gửi “Yêu cầu báo cáo” → 4.0 Báo cáo → đọc bookings, showtime_seats, movies và trả “Báo cáo doanh thu”.
	– 5.0 BookingScheduler định kỳ đọc showtime_seats, ghi lại các ghế hết hạn giữ (status = available, cleared reserved_by/booking_id).
4.2. Biểu đồ luồng dữ liệu mức 1
Mức 1 phân rã DFD mức 0 thành ba tiến trình chi tiết, tương ứng với từng nhóm nghiệp vụ.
4.2.1. Biểu đồ luồng dữ liệu mức 1 tiến trình “0.0 Quản lý người dùng”
•	Khách hàng gửi “Đăng ký/Đăng nhập” → tiến trình đọc/ghi users → trả “Thông tin xác thực/Session”.
•	Session hợp lệ được chuyển tiếp cho các tiến trình 1.0 và 2.0 để gắn user_id vào cart/booking.

4.2.2. Biểu đồ luồng dữ liệu mức 1 tiến trình “1.0 Đặt vé”
•	“Yêu cầu thông tin phim/suất” → đọc movies, showtimes → trả “Danh sách phim/suất”.
•	“Yêu cầu sơ đồ ghế” → đọc rooms, seats, showtime_seats → trả “Trạng thái ghế”.
•	Khi chốt ghế: ghi “Giỏ hàng” vào cart (movie_id, showtime_id, seats, quantity) và ghi “Ghế giữ tạm” vào showtime_seats (status = reserved, reserved_until, reserved_by). Đồng thời tạo/ cập nhật bản ghi bookings với status = PENDING.

4.2.3. Biểu đồ luồng dữ liệu mức 1 tiến trình “2.0 Thanh toán”
•	Nhận “Yêu cầu thanh toán” → đọc cart + bookings để xác định tổng tiền.
•	Gửi “Thông tin giao dịch” cho PayPal/VNPay, nhận “Kết quả thanh toán”.
•	Cập nhật bookings (status, payment_method, total_price, transaction_code) và showtime_seats (status = booked, booking_id, cleared reserved_by).
•	Xoá dữ liệu tương ứng trong cart hoặc đặt lại trạng thái PENDING nếu thanh toán thất bại/cancel.

4.2.4. Biểu đồ luồng dữ liệu mức 1 tiến trình “3.0 Quản lý danh mục”
•	Admin gửi yêu cầu CRUD phim/rạp/phòng/suất → tiến trình đọc/ghi movies, cinemas, rooms, showtimes.
•	Thông tin cập nhật phản hồi lại cho admin và đồng thời phục vụ tiến trình 1.0.

4.2.5. Biểu đồ luồng dữ liệu mức 1 tiến trình “4.0 Báo cáo”
•	Admin gửi “Yêu cầu báo cáo” → tiến trình đọc bookings (lọc trạng thái PAID), showtime_seats, showtimes → trả “Báo cáo doanh thu, tỷ lệ lấp đầy, top phim”.

4.2.6. Biểu đồ luồng dữ liệu mức 1 tiến trình “5.0 BookingScheduler”
•	Cron job nội bộ, không nhận input từ người dùng, chạy mỗi phút.
•	Đọc showtime_seats để tìm ghế status = 'reserved' nhưng reserved_until < NOW().
•	Ghi ngược lại showtime_seats với status = 'available', xoá booking_id/reserved_by/reserved_until; đồng thời ghi log phục vụ giám sát.

4.3. Mô hình E–R (Entity Relationship Model)
Mô hình E–R mô tả các thực thể chính của hệ thống quản lý rạp chiếu phim và quan hệ giữa chúng.
Các thực thể:
• Người dùng (USER)
• Phim (MOVIE)
• Rạp chiếu (CINEMA)
• Phòng chiếu (ROOM)
• Ghế (SEAT)
• Suất chiếu (SHOWTIME)
• Đơn đặt vé (BOOKING)
• Giỏ hàng (CART)
• Trạng thái ghế theo suất chiếu (SHOWTIME_SEATS)
• Thanh toán (thông tin lưu trong BOOKING)
4.3.1. Xác định thực thể và thuộc tính
1.	USER: id, username, password, email, role
2.	MOVIE: id, title, genre, director, release_year, release_date, poster_url, description, views, trailer_url, main_actors, duration
3.	CINEMA: id, name, address, phone, email, status
4.	ROOM: id, cinema_id, room_name, total_seats, seat_layout, status
5.	SEAT: id, room_id, seat_row, seat_number, seat_type, status
6.	SHOWTIME: id, movie_id, cinema_id, room_id, show_date, show_time, price, status
7.	SHOWTIME_SEATS: id, showtime_id, seat_id, booking_id, reserved_by, seat_price, status, reserved_until, created_at
8.	BOOKING: id, user_id, username, movie_id, movie_title, showtime_id, cinema_id, cinema_name, room_id, room_name, total_price, status, seats, payment_method, transaction_code, booking_date
9.	CART: id, user_id, movie_id, showtime_id, cinema_id, room_id, seats, created_at
4.3.2. Xác định mối quan hệ và thuộc tính
• Một CINEMA có nhiều ROOM.
• Một ROOM có nhiều SEAT.
• Một MOVIE có nhiều SHOWTIME.
• Một CINEMA có nhiều SHOWTIME.
• Một ROOM có nhiều SHOWTIME.
• Một SHOWTIME có nhiều SHOWTIME_SEATS (mỗi ghế trong suất chiếu).
• Một SEAT có nhiều SHOWTIME_SEATS (ghế có thể thuộc nhiều suất chiếu).
• Một SHOWTIME có nhiều BOOKING.
• Một USER có nhiều BOOKING.
• Một USER có nhiều CART (giỏ hàng).
• Một BOOKING liên kết với nhiều SHOWTIME_SEATS qua booking_id.
Mối quan hệ:
• CINEMA – ROOM: 1 – N
• ROOM – SEAT: 1 – N
• MOVIE – SHOWTIME: 1 – N
• CINEMA – SHOWTIME: 1 – N
• ROOM – SHOWTIME: 1 – N
• SHOWTIME – SHOWTIME_SEATS: 1 – N
• SEAT – SHOWTIME_SEATS: 1 – N
• SHOWTIME – BOOKING: 1 – N
• USER – BOOKING: 1 – N
• USER – CART: 1 – N
• BOOKING – SHOWTIME_SEATS: 1 – N (qua booking_id)

PHẦN V: THIẾT KẾ HỆ THỐNG
5.1 Chuyển mô hình E–R sang mô hình quan hệ
Từ mô hình E–R đã mô tả ở PHẦN 4, ta chuyển thành các quan hệ (bảng) chính: users, movies, cinemas, rooms, seats, showtimes, showtime_seats, bookings, cart. Mỗi thực thể trở thành một bảng; các quan hệ 1–N được biểu diễn bằng khóa ngoại.
5.1.1 Biểu hiện các thực thể
Mô tả ngắn mỗi bảng (attributes chính):
1.	Bảng users
o	id (PK)
o	username (UNIQUE)
o	password (lưu trữ mật khẩu, nên mã hóa trong tương lai)
o	email (UNIQUE)
o	role (user / admin)
2.	Bảng movies
o	id (PK)
o	title
o	genre
o	director
o	release_year
o	release_date
o	poster_url
o	description
o	views
o	trailer_url
o	main_actors
o	duration (phút)
3.	Bảng cinemas
o	id (PK)
o	name
o	address
o	phone
o	email
o	status (active / inactive)
4.	Bảng rooms
o	id (PK)
o	cinema_id (FK → cinemas.id)
o	room_name
o	total_seats
o	seat_layout (text mô tả sơ đồ ghế, ví dụ "12x10")
o	status (active / inactive)
5.	Bảng seats
o	id (PK)
o	room_id (FK → rooms.id)
o	seat_row (ví dụ 'A', 'B')
o	seat_number (ví dụ 1, 2, 3)
o	seat_type (standard / vip / couple)
o	status (available / maintenance) – chỉ phản ánh trạng thái vật lý của ghế, không nói đến việc giữ chỗ trong từng suất chiếu
6.	Bảng showtimes
o	id (PK)
o	movie_id (FK → movies.id)
o	cinema_id (FK → cinemas.id)
o	room_id (FK → rooms.id)
o	show_date (DATE)
o	show_time (TIME)
o	price
o	available_seats
o	status (active / cancelled / full)
Ghi chú: available_seats được tính động từ bảng showtime_seats (đếm ghế có status = 'available'); không giảm khi ghế ở trạng thái 'reserved' để phản ánh đúng số ghế thật sự còn mở bán.
7.	Bảng showtime_seats
o	id (PK)
o	showtime_id (FK → showtimes.id)
o	seat_id (FK → seats.id)
o	booking_id (FK → bookings.id, có thể NULL)
o	reserved_by (user_id hoặc session token để phân biệt nhiều tab)
o	seat_price (giá cuối cùng của ghế tại suất chiếu, cho phép phân biệt ghế VIP/thường)
o	status (available / reserved / booked)
o	reserved_until (TIMESTAMP, NULL nếu không được giữ)
o	created_at (TIMESTAMP)
Hệ thống có tác vụ nền (BookingScheduler) chạy định kỳ mỗi phút để giải phóng các bản ghi status = 'reserved' nhưng reserved_until < NOW(), đặt lại status = 'available', xoá booking_id/reserved_by nhằm tránh ghế bị “treo”.
Ghi chú: quantity luôn được đồng bộ = số phần tử trong danh sách seats nhằm tránh sai lệch giữa hai trường này.
8.	Bảng bookings
o	id (PK)
o	user_id (FK → users.id)
o	username
o	movie_id (FK → movies.id)
o	movie_title
o	showtime_id (FK → showtimes.id)
o	cinema_id (FK → cinemas.id)
o	cinema_name
o	room_id (FK → rooms.id)
o	room_name
o	quantity
o	total_price
o	status (Chưa thanh toán / Đã thanh toán / Đã hủy / Đang xử lý)
o	seats (VARCHAR lưu danh sách ghế, ví dụ "A1,A2,B3")
o	payment_method (PayPal / VNPay / cash)
o	booking_date (TIMESTAMP)
9.	Bảng cart
o	id (PK)
o	user_id (FK → users.id)
o	movie_id (FK → movies.id)
o	quantity (tự động = số ghế trong trường seats)
o	showtime_id (FK → showtimes.id)
o	cinema_id (FK → cinemas.id)
o	room_id (FK → rooms.id)
o	seats (VARCHAR lưu danh sách ghế)
o	created_at (TIMESTAMP)
Ghi chú: Trạng thái ghế theo suất chiếu được quản lý trong bảng showtime_seats, cho phép theo dõi trạng thái từng ghế trong từng suất chiếu cụ thể. Khi người dùng chọn ghế, hệ thống cập nhật status = 'reserved' và set reserved_until. Khi thanh toán thành công, status = 'booked' và booking_id được gán.
Ngoài ra, bảng bookings cố ý lưu sẵn movie_title, cinema_name và room_name tại thời điểm phát sinh giao dịch. Đây là dạng denormalize có kiểm soát nhằm đảm bảo các hoá đơn lịch sử không bị thay đổi khi admin chỉnh sửa tên phim hoặc rạp về sau. Trường seats (chuỗi “A1,A2”) chỉ phục vụ hiển thị nhanh khi render hóa đơn/vé; mọi xử lý kiểm tra trùng ghế đều dựa vào showtime_seats.
5.1.2 Biểu hiện các quan hệ
Các ràng buộc quan hệ chính:
•	rooms.cinema_id → cinemas.id (ON DELETE CASCADE)
•	seats.room_id → rooms.id (ON DELETE CASCADE)
•	showtimes.movie_id → movies.id (ON DELETE CASCADE)
•	showtimes.cinema_id → cinemas.id (ON DELETE CASCADE)
•	showtimes.room_id → rooms.id (ON DELETE CASCADE)
•	showtime_seats.showtime_id → showtimes.id (ON DELETE CASCADE)
•	showtime_seats.seat_id → seats.id (ON DELETE CASCADE)
•	showtime_seats.booking_id → bookings.id (ON DELETE SET NULL)
•	bookings.user_id → users.id (ON DELETE CASCADE)
•	bookings.movie_id → movies.id (ON DELETE CASCADE)
•	bookings.showtime_id → showtimes.id (ON DELETE CASCADE)
•	bookings.cinema_id → cinemas.id (ON DELETE CASCADE)
•	bookings.room_id → rooms.id (ON DELETE CASCADE)
•	cart.user_id → users.id (ON DELETE CASCADE)
•	cart.movie_id → movies.id (ON DELETE CASCADE)
•	cart.showtime_id → showtimes.id (ON DELETE CASCADE)
•	cart.cinema_id → cinemas.id (ON DELETE CASCADE)
•	cart.room_id → rooms.id (ON DELETE CASCADE)
Chú ý: Để tránh xung đột ghế, khi người dùng chọn ghế, hệ thống cập nhật showtime_seats với status = 'reserved' và set reserved_until. Khi thanh toán thành công, status = 'booked' và booking_id được gán. Nếu hết thời gian reserved_until mà chưa thanh toán, hệ thống tự động giải phóng ghế (status = 'available').
5.1.3 Chuẩn hóa
Áp dụng 1NF, 2NF, 3NF:
•	1NF: Mỗi bảng có khóa nguyên thủy, thuộc tính nguyên nhân không chứa tập giá trị lồng nhau. Ví dụ SEAT không chứa nhiều mã ghế trong một trường.
•	2NF: Tất cả thuộc tính không khóa phụ thuộc hoàn toàn vào khóa chính. Ví dụ ORDER_ITEM price phụ thuộc vào (order_item_id) hay (order_id, seat_id) nếu dùng composite key.
•	3NF: Loại bỏ phụ thuộc bắc cầu. Ví dụ SHOWTIME lưu movie_id, không lưu title hay genre; thông tin phim lấy từ MOVIE.
Kết luận: mô hình quan hệ như trên đảm bảo 3NF, giảm dư thừa và dễ duy trì.
5.2 Thiết kế cơ sở dữ liệu vật lý
Dưới đây là DDL mẫu cho MySQL (phù hợp với cấu trúc thực tế của dự án). Thứ tự tạo bảng tuân theo chuỗi phụ thuộc khóa ngoại: users → cinemas → rooms → seats → movies → showtimes → bookings → showtime_seats → cart.

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  role VARCHAR(20) DEFAULT 'user',
  INDEX (username),
  INDEX (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE cinemas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  address VARCHAR(255),
  phone VARCHAR(20),
  email VARCHAR(150),
  status VARCHAR(20) DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE rooms (
  id INT AUTO_INCREMENT PRIMARY KEY,
  cinema_id INT NOT NULL,
  room_name VARCHAR(100) NOT NULL,
  total_seats INT DEFAULT 0,
  seat_layout TEXT,
  status VARCHAR(20) DEFAULT 'active',
  FOREIGN KEY (cinema_id) REFERENCES cinemas(id) ON DELETE CASCADE,
  INDEX (cinema_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE seats (
  id INT AUTO_INCREMENT PRIMARY KEY,
  room_id INT NOT NULL,
  seat_row VARCHAR(5) NOT NULL,
  seat_number INT NOT NULL,
  seat_type VARCHAR(20) DEFAULT 'standard',
  status ENUM('available','maintenance') DEFAULT 'available', -- chỉ phản ánh trạng thái vật lý của ghế
  FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE,
  INDEX (room_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE movies (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  genre VARCHAR(100),
  director VARCHAR(150),
  release_year INT,
  release_date DATE,
  poster_url VARCHAR(255),
  description TEXT,
  views INT DEFAULT 0,
  trailer_url VARCHAR(255),
  main_actors TEXT,
  duration INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE showtimes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  movie_id INT NOT NULL,
  cinema_id INT NOT NULL,
  room_id INT NOT NULL,
  show_date DATE NOT NULL,
  show_time TIME NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  status VARCHAR(20) DEFAULT 'active',
  FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE CASCADE,
  FOREIGN KEY (cinema_id) REFERENCES cinemas(id) ON DELETE CASCADE,
  FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE,
  INDEX (movie_id),
  INDEX (cinema_id),
  INDEX (room_id),
  INDEX (show_date, show_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE bookings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  username VARCHAR(100),
  movie_id INT NOT NULL,
  movie_title VARCHAR(255) NOT NULL,
  showtime_id INT NOT NULL,
  cinema_id INT NOT NULL,
  cinema_name VARCHAR(255) NOT NULL,
  room_id INT NOT NULL,
  room_name VARCHAR(255) NOT NULL,
  total_price DECIMAL(10,2) NOT NULL,
  status ENUM('PENDING','UNPAID','PAID','CANCELLED') DEFAULT 'PENDING',
  seats VARCHAR(255) NOT NULL,
  payment_method VARCHAR(50),
  transaction_code VARCHAR(200),
  booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE CASCADE,
  FOREIGN KEY (showtime_id) REFERENCES showtimes(id) ON DELETE CASCADE,
  FOREIGN KEY (cinema_id) REFERENCES cinemas(id) ON DELETE CASCADE,
  FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE,
  INDEX (user_id),
  INDEX (movie_id),
  INDEX (showtime_id),
  INDEX (cinema_id),
  INDEX (room_id),
  INDEX (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE showtime_seats (
  id INT AUTO_INCREMENT PRIMARY KEY,
  showtime_id INT NOT NULL,
  seat_id INT NOT NULL,
  booking_id INT DEFAULT NULL,
  reserved_by VARCHAR(64), -- lưu session_token; khi user đăng nhập, token gồm user_id
  seat_price DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  status ENUM('available','reserved','booked') DEFAULT 'available',
  reserved_until TIMESTAMP NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (showtime_id) REFERENCES showtimes(id) ON DELETE CASCADE,
  FOREIGN KEY (seat_id) REFERENCES seats(id) ON DELETE CASCADE,
  FOREIGN KEY (booking_id) REFERENCES bookings(id) ON DELETE SET NULL,
  INDEX (showtime_id),
  INDEX (seat_id),
  INDEX (booking_id),
  INDEX (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE cart (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  movie_id INT NOT NULL,
  showtime_id INT NOT NULL,
  cinema_id INT NOT NULL,
  room_id INT NOT NULL,
  seats VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE CASCADE,
  FOREIGN KEY (showtime_id) REFERENCES showtimes(id) ON DELETE CASCADE,
  FOREIGN KEY (cinema_id) REFERENCES cinemas(id) ON DELETE CASCADE,
  FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE,
  INDEX (user_id),
  INDEX (movie_id),
  INDEX (showtime_id),
  INDEX (cinema_id),
  INDEX (room_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

Quy ước trạng thái:
• bookings.status: PENDING (đang xử lý/giữ ghế), UNPAID (chờ thanh toán ngoại tuyến), PAID, CANCELLED. Tài liệu và code chỉ sử dụng 4 giá trị này nhằm tránh nhầm lẫn giữa “Đang xử lý” và “Chưa thanh toán”.
• showtime_seats.status: available / reserved / booked – tương ứng ghế còn mở, đang giữ tạm, đã bán.
• seats.status: available / maintenance – chỉ phản ánh ghế vật lý có khả dụng hay đang bảo trì.

Ghi chú DDL:
1.	Bảng showtimes tách show_date và show_time riêng để dễ truy vấn và lọc theo ngày.
2.	Bảng showtime_seats quản lý trạng thái từng ghế trong từng suất chiếu, cho phép lock ghế tạm thời (reserved) và đặt ghế (booked).
3.	Bảng bookings lưu thông tin đặt vé, bao gồm cả thông tin thanh toán (payment_method) trong cùng bảng.
4.	Bảng cart lưu giỏ hàng tạm thời của người dùng, đảm bảo không mất dữ liệu khi đăng nhập lại.
5.	Trạng thái ghế được quản lý qua showtime_seats với các giá trị: 'available', 'reserved', 'booked'.
6.	Trạng thái booking: PENDING (Đang xử lý - đã giữ ghế, chờ thanh toán/callback), UNPAID (Chưa thanh toán - khách chọn trả tại quầy), PAID (Đã thanh toán), CANCELLED (Đã hủy).
5.2.1 Table: users
Bảng lưu thông tin người dùng: id, username, password, email, role. Lưu ý: password hiện tại chưa được mã hóa, nên cải thiện trong tương lai bằng cách sử dụng password_hash.

5.2.2 Table: movies
Bảng lưu thông tin phim: id, title, genre, director, release_year (giữ để lọc nhanh theo năm phát hành), release_date, poster_url, description, views, trailer_url, main_actors, duration.

5.2.3 Table: cinemas
Bảng lưu thông tin rạp chiếu: id, name, address, phone, email, status.

5.2.4 Table: rooms
Bảng lưu thông tin phòng chiếu: id, cinema_id, room_name, total_seats, seat_layout, status.

5.2.5 Table: seats
Bảng lưu thông tin ghế vật lý: id, room_id, seat_row, seat_number, seat_type, status (ENUM available/maintenance).

5.2.6 Table: showtimes
Bảng lưu thông tin suất chiếu: id, movie_id, cinema_id, room_id, show_date, show_time, price, status. Số ghế còn trống được tính động từ showtime_seats (COUNT trạng thái available).

5.2.7 Table: showtime_seats
Bảng quản lý trạng thái ghế theo từng suất chiếu: id, showtime_id, seat_id, booking_id, reserved_by (session_token), seat_price, status, reserved_until, created_at. Đây là bảng quan trọng để tránh xung đột khi nhiều người cùng đặt ghế.

5.2.8 Table: bookings
Bảng lưu thông tin đặt vé: id, user_id, username, movie_id, movie_title, showtime_id, cinema_id, cinema_name, room_id, room_name, total_price, status, seats (chuỗi ghép mã ghế để hiển thị), payment_method, transaction_code, booking_date. Thông tin thanh toán được lưu trực tiếp trong bảng này.

5.2.9 Table: cart
Bảng lưu giỏ hàng tạm thời: id, user_id, movie_id, showtime_id, cinema_id, room_id, seats, created_at. Số lượng ghế trong giỏ được suy ra từ danh sách seats nên không lưu cột riêng.
5.3 Xác định luồng hệ thống
Mô tả luồng nghiệp vụ và các servlet/endpoint tiêu biểu.
5.3.1 Luồng tiến trình 1.0: Đặt vé
Input: yêu cầu phim, suất chiếu, chọn ghế.
Các bước chính:
1.	Client gọi MovieListServlet / MovieDetailServlet để lấy phim.
2.	Client gọi ShowtimeServlet để lấy suất chiếu.
3.	Client gọi SeatSelectionServlet để lấy sơ đồ ghế từ showtime_seats.
4.	Khi chọn ghế, CartActionServlet thêm vào cart và cập nhật showtime_seats với status = 'reserved', set reserved_until.
   - seat_price được gán theo loại ghế (standard/vip/đôi) và có thể nhân thêm surcharge theo suất.
5.	Nếu user rời trang hoặc hết thời gian reserved_until, BookingScheduler (chạy mỗi phút) tự giải phóng ghế (status = 'available', xoá reserved_by/booking_id).
Output: ghế được thêm vào cart, showtime_seats có status = 'reserved'.
5.3.2 Luồng tiến trình 2.0: Thanh toán
Input: giỏ hàng (cart) với các ghế đã chọn.
Các bước chính:
1.	User vào CheckoutServlet / PaymentPageServlet để xem giỏ hàng.
2.	Chọn phương thức thanh toán:
   - PayPal → PayPalPaymentServlet tạo payment request và redirect đến PayPal.
   - VNPay → ProcessPaymentServlet xử lý thanh toán VNPay.
3.	Callback xử lý:
   - PayPalCallbackServlet xử lý callback từ PayPal.
   - VNPayCallbackServlet xử lý callback từ VNPay.
4.	Nếu thanh toán thành công:
   - Tạo booking với status = PAID (hiển thị “Đã thanh toán” trên UI).
   - Cập nhật showtime_seats: status = 'booked', booking_id được gán.
   - Xóa các item trong cart.
5.	Nếu thanh toán thất bại/hủy:
   - Ghi log lý do trả về từ PayPal/VNPay.
   - Cập nhật booking về trạng thái PENDING (lỗi tạm thời sẽ thử lại) hoặc CANCELLED (user hủy), đồng thời giải phóng ghế (set showtime_seats.status = 'available', xoá reserved_by).
6.	Hiển thị kết quả (my-tickets.jsp hoặc confirm-booking.jsp).
Output: booking với status = 'Đã thanh toán', ghế có status = 'booked' trong showtime_seats, cart được xóa.
5.3.3 Luồng tiến trình 3.0: Báo cáo
Input: yêu cầu báo cáo từ admin.
Các bước chính:
1.	Admin truy cập revenue-report.jsp hoặc admin/dashboard.jsp.
2.	Server truy vấn bookings (với status = 'Đã thanh toán') + showtimes để tổng hợp doanh thu, tỉ lệ lấp đầy.
3.	Lọc theo thời gian, phim, rạp hoặc suất chiếu.
4.	Trả kết quả cho admin với các thống kê: doanh thu, số vé bán, phim phổ biến.
Output: báo cáo doanh thu, thống kê hiển thị trên giao diện admin.
5.4 Xác định các giao diện
Chia theo nhóm: giao diện cập nhật (update), giao diện xử lý (process), giao diện tích hợp và các giao diện còn lại.
5.4.1 Các giao diện cập nhật
Giao diện quản trị để cập nhật dữ liệu:
•	admin/Movie/form.jsp, admin/Movie/list.jsp: thêm/sửa/xoá phim.
•	admin/room/form.jsp, admin/room/list.jsp: thêm/sửa phòng, quản lý sơ đồ ghế.
•	admin/cinema/form.jsp, admin/cinema/list.jsp: thêm/sửa rạp.
•	admin/showtime/form.jsp, admin/showtime/list.jsp: tạo/điều chỉnh suất chiếu.
•	admin/manage-orders.jsp: quản lý đơn đặt vé.
•	admin/revenue-report.jsp: báo cáo doanh thu.
5.4.2 Các giao diện xử lý
Giao diện phục vụ các nghiệp vụ xử lý:
•	cart.jsp: hiển thị giỏ vé, sửa/xoá ghế.
•	payment.jsp: xử lý thanh toán (PayPal, VNPay).
•	my-tickets.jsp: hiển thị vé đã đặt của người dùng.
•	admin/manage-orders.jsp: xử lý duyệt/hủy đơn của admin.
5.4.3 Tích hợp các giao diện
Các trang frontend gọi API backend (Servlets) và hiển thị dữ liệu qua JSP. Ví dụ MovieDetailServlet trả dữ liệu cho movie-detail.jsp; CartActionServlet trả JSON để cập nhật cart.jsp bằng AJAX.
5.4.4 Các giao diện còn lại
Các trang thông dụng:
•	home.jsp: hiển thị phim nổi bật, trailer.
•	login.jsp / register.jsp: xác thực người dùng.
•	movie-detail.jsp: chi tiết phim, suất chiếu.
•	booking.jsp: chọn ghế.
•	admin/dashboard.jsp: tổng quan doanh thu, vé bán.
5.5 Hệ thống giao diện tương tác của hệ thống
Mô tả điều hướng chính:
1.	Người dùng truy cập home.jsp → chọn phim → movie-detail.jsp → chọn suất → booking.jsp (chọn ghế) → cart.jsp → payment.jsp → my-tickets.jsp.
2.	Admin truy cập /admin/dashboard.jsp → chọn module (phim/room/showtime/manage-orders/revenue-report) → thực hiện CRUD → lưu thay đổi.
Hệ thống nên dùng AJAX cho cập nhật trạng thái ghế và các thao tác giỏ để tránh reload trang nhiều.
5.6 Giao diện đăng nhập
Thiết kế đơn giản, bao gồm:
•	Trường username/email.
•	Trường password.
•	Nút đăng nhập, liên kết đăng ký, quên mật khẩu.
•	Xác thực phía client: kiểm tra rỗng, định dạng email.
•	Xác thực phía server: so khớp password (hiện tại chưa hash, nên cải thiện trong tương lai), kiểm tra role để redirect (user → home; admin → /admin/dashboard.jsp).
•	Khi đăng nhập thành công lưu session (user object, role) và load giỏ hàng từ database vào session.
•	Thêm CSRF token cho form nếu cần.
•	Hệ thống hỗ trợ thanh toán qua PayPal và VNPay, có thể mở rộng thêm các phương thức khác.
