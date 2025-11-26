# BÁO CÁO PHÂN TÍCH PHẦN MANAGE-ORDERS

## 📋 TỔNG QUAN

Phần **manage-orders** là module quản lý đơn hàng/vé trong hệ thống Cinema LTW. Module này cho phép admin xem danh sách đơn hàng, cập nhật trạng thái và xóa đơn hàng.

**URL**: `http://localhost:9999/CinemaLTW/manage-orders`

---

## 🔗 LIÊN KẾT VỚI CÁC PHẦN KHÁC

### 1. **Frontend (JSP)**
- **File**: `web/admin/manage-orders.jsp`
- **Chức năng**: Hiển thị giao diện quản lý đơn hàng
- **Liên kết với**:
  - `web/admin/dashboard.jsp` - Dashboard admin (nút quay lại)
  - `css/admin.css` - Stylesheet cho admin

### 2. **Backend (Servlet)**
- **File**: `src/java/controller/OrderAdminServlet.java`
- **URL Patterns**: 
  - `/manage-orders` - Hiển thị danh sách
  - `/admin/order/update-status` - Cập nhật trạng thái
  - `/admin/order/delete` - Xóa đơn hàng
- **Liên kết với**:
  - `OrderDAO` - Truy xuất dữ liệu
  - `manage-orders.jsp` - View

### 3. **Data Access Layer (DAO)**
- **File**: `src/java/dao/OrderDAO.java`
- **Phương thức chính**:
  - `getAllOrders()` - Lấy tất cả đơn hàng
  - `updateOrderStatus()` - Cập nhật trạng thái
  - `deleteOrder()` - Xóa đơn hàng
- **Liên kết với**:
  - `DBConnect.java` - Kết nối database
  - Bảng `orders` hoặc `Cart` trong database

### 4. **Model**
- **File**: `src/java/model/Order.java`
- **Thuộc tính**:
  - id, userId, username, movieId, movieTitle
  - quantity, totalPrice, status, seats, orderDate

### 5. **Database**
- **Database**: TTCS (MySQL)
- **Bảng chính**: 
  - `orders` (bảng đơn hàng chính - CHƯA CÓ)
  - `Cart` (bảng giỏ hàng - đang dùng tạm)
  - `users` (JOIN để lấy username)
  - `movies` (JOIN để lấy thông tin phim)

### 6. **Liên kết với User Module**
- **Cart**: `web/cart.jsp`, `CartActionServlet.java`
- **Booking**: `ConfirmBookingServlet.java`
- Khi user đặt vé → thêm vào Cart → checkout → tạo Order

---

## ⚠️ VẤN ĐỀ HIỆN TẠI

### 1. **Thiếu bảng `orders` trong database**
- Hiện tại đang query từ bảng `Cart`
- Bảng `Cart` chỉ lưu tạm, không phù hợp cho quản lý đơn hàng lâu dài
- **Giải pháp**: Tạo bảng `orders` mới

### 2. **Thiếu chức năng chuyển Cart → Order**
- Chưa có servlet/logic chuyển đổi từ Cart sang Orders
- User checkout xong vẫn lưu trong Cart
- **Giải pháp**: Tạo CheckoutServlet

### 3. **Thiếu thông tin quan trọng**
- Chưa có: suất chiếu (showtime), phòng chiếu, mã vé
- Chưa có: phương thức thanh toán
- **Giải pháp**: Bổ sung fields vào bảng orders

### 4. **Thiếu tính năng**
- Chưa có phân trang (pagination) cho danh sách đơn hàng
- Chưa có lọc theo trạng thái, ngày tháng
- Chưa có tìm kiếm đơn hàng
- Chưa có xuất báo cáo/in vé

---

## 🔧 HƯỚNG DẪN HOÀN THIỆN

### **BƯỚC 1: Tạo bảng Orders trong Database**

```sql
-- File: database/orders_table.sql (ĐÃ TẠO)
-- Chạy script SQL để tạo bảng orders
```

**Chạy trong MySQL**:
1. Mở MySQL Workbench hoặc phpMyAdmin
2. Chọn database `TTCS`
3. Import file `database/orders_table.sql`

### **BƯỚC 2: Tạo CheckoutServlet**

Tạo servlet mới để xử lý checkout từ Cart → Orders:

```java
// src/java/controller/CheckoutServlet.java
@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    // Di chuyển items từ Cart sang Orders
    // Xóa Cart sau khi checkout thành công
}
```

### **BƯỚC 3: Cải tiến OrderDAO**

Cập nhật các phương thức:
- Thêm phân trang: `getAllOrders(int page, int pageSize)`
- Thêm lọc: `getOrdersByStatus(String status)`
- Thêm tìm kiếm: `searchOrders(String keyword)`
- Thêm thống kê: `getOrderStats()`

### **BƯỚC 4: Cải thiện UI manage-orders.jsp**

Thêm các tính năng:
- ✅ Filter theo trạng thái
- ✅ Tìm kiếm theo tên user/phim
- ✅ Phân trang
- ✅ Xuất Excel/PDF
- ✅ Xem chi tiết đơn hàng

### **BƯỚC 5: Tích hợp thanh toán**

- Tích hợp cổng thanh toán (VNPay, MoMo, PayPal)
- Cập nhật trạng thái tự động khi thanh toán thành công

### **BƯỚC 6: Thêm Email notification**

- Gửi email xác nhận khi đặt vé
- Gửi email khi đơn hàng được xác nhận/hủy

---

## 📊 SƠ ĐỒ LUỒNG DỮ LIỆU

```
User → Chọn phim → Chọn ghế → Thêm vào Cart
                                    ↓
                            ConfirmBookingServlet
                                    ↓
                            Session Cart (tạm thời)
                                    ↓
                            User Checkout
                                    ↓
                            CheckoutServlet (CẦN TẠO)
                                    ↓
                        Tạo record trong Orders table
                                    ↓
                        Xóa Cart, cập nhật session
                                    ↓
                        Admin xem trong /manage-orders
                                    ↓
                            OrderAdminServlet
                                    ↓
                            OrderDAO.getAllOrders()
                                    ↓
                        Query từ orders table (JOIN users, movies)
                                    ↓
                        Hiển thị trong manage-orders.jsp
```

---

## 📁 CẤU TRÚC FILE HIỆN TẠI

```
CinemaLTW/
├── web/
│   ├── admin/
│   │   ├── dashboard.jsp (menu chính admin)
│   │   ├── manage-orders.jsp (giao diện quản lý orders) ✅
│   │   └── ...
│   ├── cart.jsp (giỏ hàng user)
│   └── ...
├── src/java/
│   ├── controller/
│   │   ├── OrderAdminServlet.java ✅
│   │   ├── ConfirmBookingServlet.java
│   │   ├── CartActionServlet.java
│   │   └── CheckoutServlet.java ❌ (CẦN TẠO)
│   ├── dao/
│   │   ├── OrderDAO.java ✅
│   │   ├── CartDAO.java
│   │   └── DBConnect.java ✅
│   └── model/
│       ├── Order.java ✅
│       └── CartItem.java
└── database/
    └── orders_table.sql ✅ (MỚI TẠO)
```

---

## ✅ CHECKLIST HOÀN THIỆN

### Database
- [ ] Chạy script tạo bảng `orders`
- [ ] Thêm dữ liệu mẫu để test
- [ ] Tạo indexes cho tối ưu query

### Backend
- [ ] Tạo CheckoutServlet
- [ ] Cập nhật OrderDAO với phân trang, filter
- [ ] Thêm validation cho dữ liệu
- [ ] Xử lý exceptions đúng cách

### Frontend
- [ ] Thêm filter/search UI
- [ ] Thêm phân trang
- [ ] Thêm modal xem chi tiết đơn hàng
- [ ] Thêm nút export Excel/PDF
- [ ] Responsive design

### Tính năng nâng cao
- [ ] Tích hợp thanh toán online
- [ ] Email notification
- [ ] SMS notification
- [ ] In vé PDF
- [ ] QR Code cho vé
- [ ] Real-time notifications (WebSocket)

---

## 🚀 ƯU TIÊN THỰC HIỆN

### **MỨC ĐỘ CAO** (Cần làm ngay)
1. ✅ Tạo bảng `orders` trong database
2. ❌ Tạo CheckoutServlet để chuyển Cart → Orders
3. ❌ Cập nhật OrderDAO để query từ bảng orders

### **MỨC ĐỘ TRUNG BÌNH**
4. Thêm filter và search trong manage-orders
5. Thêm phân trang
6. Thêm xem chi tiết đơn hàng

### **MỨC ĐỘ THẤP** (Có thể làm sau)
7. Tích hợp thanh toán
8. Email notification
9. Export Excel/PDF

---

## 💡 GỢI Ý CẢI TIẾN

### 1. **Dashboard Statistics**
Thêm trong dashboard.jsp:
- Tổng số đơn hàng hôm nay
- Doanh thu hôm nay
- Số đơn chưa xác nhận
- Biểu đồ doanh thu theo ngày/tháng

### 2. **Order Details Modal**
Khi click vào đơn hàng → hiện popup với:
- Thông tin chi tiết user
- Thông tin chi tiết phim & suất chiếu
- Lịch sử thay đổi trạng thái
- Ghi chú admin

### 3. **Bulk Actions**
- Chọn nhiều đơn hàng cùng lúc
- Cập nhật trạng thái hàng loạt
- Export Excel hàng loạt

### 4. **Auto-cancel Orders**
- Tự động hủy đơn hàng chưa thanh toán sau X phút
- Giải phóng ghế đã giữ

---

## 📞 HỖ TRỢ

Nếu cần hỗ trợ thêm, hãy hỏi về:
1. Cách tạo CheckoutServlet
2. Cách implement phân trang
3. Cách tích hợp thanh toán
4. Cách tối ưu database queries

---

**Tạo bởi**: AI Assistant
**Ngày**: 2024
**Phiên bản**: 1.0
