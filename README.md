# 🎬 CinemaLTW - Hệ thống Quản lý Rạp Chiếu Phim

[![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=java&logoColor=white)](https://www.java.com/)
[![MySQL](https://img.shields.io/badge/MySQL-005C84?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![JSP](https://img.shields.io/badge/JSP-007396?style=for-the-badge&logo=java&logoColor=white)](https://www.oracle.com/java/technologies/javaserverpages.html)
[![Tomcat](https://img.shields.io/badge/Apache%20Tomcat-F8DC75?style=for-the-badge&logo=apache-tomcat&logoColor=black)](https://tomcat.apache.org/)

## 📋 Mô tả

Hệ thống quản lý rạp chiếu phim được xây dựng bằng **Java Servlet/JSP** và **MySQL**. Hệ thống cho phép khách hàng đặt vé trực tuyến, chọn ghế trực quan, thanh toán qua PayPal/VNPay. Admin có thể quản lý phim, rạp, phòng chiếu, suất chiếu và xem báo cáo doanh thu.

## ✨ Tính năng chính

### 👥 Dành cho khách hàng
- ✅ Xem danh sách phim, chi tiết phim
- ✅ Xem suất chiếu theo rạp và ngày
- ✅ Chọn ghế trực quan với sơ đồ ghế
- ✅ Đặt vé và quản lý giỏ hàng
- ✅ Thanh toán qua PayPal và VNPay
- ✅ Xem lịch sử vé đã đặt
- ✅ Quản lý tài khoản cá nhân

### 🔧 Dành cho Admin
- ✅ Quản lý phim (CRUD)
- ✅ Quản lý rạp chiếu (CRUD)
- ✅ Quản lý phòng chiếu và sơ đồ ghế
- ✅ Quản lý suất chiếu
- ✅ Quản lý đơn đặt vé
- ✅ Quản lý người dùng
- ✅ Báo cáo doanh thu và thống kê

### ⚙️ Tính năng hệ thống
- ✅ Cơ chế tránh xung đột ghế (real-time)
- ✅ Tự động giữ ghế tạm thời (10 phút)
- ✅ BookingScheduler tự động hủy booking quá hạn
- ✅ Quản lý giỏ hàng trong database
- ✅ Session management

## 🚀 Demo

- **Live Demo:** [Đang cập nhật...]
- **Báo cáo chi tiết:** Xem file [`BAO_CAO_DU_AN.MD`](BAO_CAO_DU_AN.MD)
- **Phân tích thiết kế:** Xem file [`PTTK.MD`](PTTK.MD)

## 🛠️ Công nghệ sử dụng

### Backend
- **Java** - Ngôn ngữ lập trình
- **Jakarta Servlet** - Xử lý HTTP requests
- **JSP (JavaServer Pages)** - Server-side rendering
- **JDBC** - Kết nối database

### Frontend
- **HTML5, CSS3, JavaScript**
- **AJAX** - Tương tác không đồng bộ
- **Responsive Design** - Tương thích mobile/tablet

### Database
- **MySQL 8.0+** - Hệ quản trị cơ sở dữ liệu

### Payment Integration
- **PayPal API** - Thanh toán quốc tế
- **VNPay API** - Thanh toán trong nước

### Server
- **Apache Tomcat 10.x** - Application server

### IDE & Tools
- **NetBeans IDE** - Môi trường phát triển
- **MySQL Workbench** - Quản lý database

## 📦 Cài đặt

### Yêu cầu hệ thống
- **JDK 11+**
- **Apache Tomcat 10.x**
- **MySQL 8.0+**
- **NetBeans IDE 12+** (hoặc IDE khác hỗ trợ Java Web)

### Các bước cài đặt

**1. Clone repository:**
```bash
git clone https://github.com/YOUR_USERNAME/CinemaLTW.git
cd CinemaLTW
```

**2. Tạo database:**
```sql
CREATE DATABASE TTCS;
USE TTCS;
SOURCE database/ttcs.sql;
```

**3. Cấu hình kết nối database:**
Mở file `src/java/dao/DBConnect.java` và cập nhật:
```java
private static final String jdbcURL = "jdbc:mysql://localhost:3306/TTCS";
private static final String jdbcUsername = "root";
private static final String jdbcPassword = "your_password";
```

**4. Build project:**
- Mở project trong NetBeans
- Clean and Build project (Shift+F11)
- File WAR sẽ được tạo trong thư mục `dist/`

**5. Deploy lên Tomcat:**
- Copy file `CinemaLTW.war` vào thư mục `webapps` của Tomcat
- Hoặc deploy trực tiếp từ NetBeans

**6. Truy cập ứng dụng:**
```
http://localhost:8080/CinemaLTW
```

## 👤 Tài khoản test

### Admin
- **Username:** `admin`
- **Password:** `admin123`

### User
- Đăng ký tài khoản mới qua giao diện

## 📁 Cấu trúc dự án

```
CinemaLTW/
├── src/
│   ├── java/
│   │   ├── controller/     # 26 Servlets
│   │   ├── dao/            # 11 DAO classes
│   │   ├── model/          # 10 Model classes
│   │   ├── util/           # BookingScheduler, JsonUtil
│   │   └── listener/        # AppContextListener
│   └── conf/
├── web/
│   ├── admin/              # Giao diện quản trị
│   ├── includes/           # Header, Footer
│   ├── css/                # Stylesheet
│   ├── img/                # Hình ảnh
│   ├── *.jsp               # Các trang JSP
│   └── WEB-INF/
│       ├── web.xml         # Cấu hình web app
│       └── lib/            # Thư viện JAR
├── database/
│   └── ttcs.sql            # Script tạo database
├── build/                  # Thư mục build
├── dist/                   # File WAR
├── BAO_CAO_DU_AN.MD        # Báo cáo dự án
├── PTTK.MD                 # Phân tích thiết kế
└── README.md               # File này
```

## 🗄️ Cấu trúc Database

Hệ thống sử dụng 9 bảng chính:
- `users` - Người dùng
- `movies` - Phim
- `cinemas` - Rạp chiếu
- `rooms` - Phòng chiếu
- `seats` - Ghế
- `showtimes` - Suất chiếu
- `showtime_seats` - Trạng thái ghế theo suất
- `bookings` - Đơn đặt vé
- `cart` - Giỏ hàng

Xem chi tiết trong file [`BAO_CAO_DU_AN.MD`](BAO_CAO_DU_AN.MD) - Phần 4.

## 🔐 Bảo mật

- ✅ Session management
- ✅ Phân quyền user/admin
- ✅ PreparedStatement để tránh SQL Injection
- ⚠️ Mật khẩu nên được mã hóa (BCrypt) - cần cải thiện

## 📊 Screenshots

_Thêm screenshots tại đây nếu có_

## 🎯 Luồng sử dụng

1. **Khách hàng:**
   - Xem danh sách phim → Chọn phim → Chọn suất chiếu → Chọn ghế → Thanh toán → Xem vé

2. **Admin:**
   - Đăng nhập → Dashboard → Quản lý (phim/rạp/phòng/suất) → Xem báo cáo

## 🐛 Xử lý lỗi

Nếu gặp lỗi:
1. Kiểm tra MySQL đã khởi động chưa
2. Kiểm tra thông tin kết nối database trong `DBConnect.java`
3. Kiểm tra Tomcat đã chạy chưa
4. Xem log trong console của NetBeans/Tomcat

## 📝 Tài liệu

- **Báo cáo chi tiết:** [`BAO_CAO_DU_AN.MD`](BAO_CAO_DU_AN.MD)
- **Phân tích thiết kế:** [`PTTK.MD`](PTTK.MD)
- **Báo cáo quản lý đơn hàng:** [`REPORT_MANAGE_ORDERS.md`](REPORT_MANAGE_ORDERS.md)

## 🚧 Hướng phát triển

- [ ] Mã hóa mật khẩu bằng BCrypt
- [ ] Email notification
- [ ] In vé PDF
- [ ] Hệ thống đánh giá phim
- [ ] Ứng dụng mobile
- [ ] Tích hợp thêm cổng thanh toán (MoMo, ZaloPay)
- [ ] Real-time updates với WebSocket

Xem chi tiết trong [`BAO_CAO_DU_AN.MD`](BAO_CAO_DU_AN.MD) - Phần 8.

## 👨‍💻 Tác giả

**Sinh viên:** [Tên sinh viên]  
**Lớp:** [Lớp]  
**Môn học:** Phân tích và Thiết kế Hệ thống / Lập trình Web  
**Năm học:** 2024-2025

## 📄 License

MIT License

## 🙏 Lời cảm ơn

- Giảng viên hướng dẫn
- Bạn bè đã hỗ trợ
- Cộng đồng open source

---

⭐ Nếu project này hữu ích, hãy cho một star nhé!

