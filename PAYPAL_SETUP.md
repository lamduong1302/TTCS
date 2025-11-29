# Hướng dẫn cấu hình PayPal Integration

## Bước 1: Tạo PayPal Developer Account

1. Truy cập https://developer.paypal.com/
2. Đăng ký/Đăng nhập với tài khoản PayPal
3. Tạo một ứng dụng mới (App) trong Dashboard

## Bước 2: Lấy PayPal Credentials

1. Sau khi tạo App, bạn sẽ nhận được:
   - **Client ID**
   - **Secret Key**

2. Lưu lại các thông tin này để cấu hình

## Bước 3: Cấu hình trong Code

Mở file `src/java/controller/PayPalPaymentServlet.java` và cập nhật:

```java
private static final String PAYPAL_CLIENT_ID = "YOUR_PAYPAL_CLIENT_ID";
private static final String PAYPAL_SECRET = "YOUR_PAYPAL_SECRET";
private static final String PAYPAL_MODE = "sandbox"; // hoặc "live" cho production
private static final String PAYPAL_RETURN_URL = "http://localhost:8080/CinemaLTW/paypal-callback";
private static final String PAYPAL_CANCEL_URL = "http://localhost:8080/CinemaLTW/cart.jsp";
```

**Lưu ý:** 
- Thay `YOUR_PAYPAL_CLIENT_ID` và `YOUR_PAYPAL_SECRET` bằng credentials thật của bạn
- Thay `http://localhost:8080/CinemaLTW` bằng URL thật của website khi deploy
- Sử dụng `sandbox` cho testing, `live` cho production

## Bước 4: Cập nhật Database Schema

Đảm bảo bảng `cart` có các cột sau:
- `user_id` (INT)
- `movie_id` (INT)
- `quantity` (INT)
- `showtime_id` (INT) - **Cần thêm nếu chưa có**
- `cinema_id` (INT) - **Cần thêm nếu chưa có**
- `room_id` (INT) - **Cần thêm nếu chưa có**
- `seats` (VARCHAR/TEXT) - **Cần thêm nếu chưa có**

Nếu chưa có các cột trên, chạy SQL:

```sql
ALTER TABLE cart 
ADD COLUMN showtime_id INT,
ADD COLUMN cinema_id INT,
ADD COLUMN room_id INT,
ADD COLUMN seats VARCHAR(500);
```

## Bước 5: Cài đặt PayPal SDK (Nếu cần)

Hiện tại code đang sử dụng redirect đơn giản. Để tích hợp đầy đủ PayPal API, bạn có thể:

1. Thêm PayPal Java SDK vào `pom.xml` (nếu dùng Maven):
```xml
<dependency>
    <groupId>com.paypal.sdk</groupId>
    <artifactId>rest-api-sdk</artifactId>
    <version>1.14.0</version>
</dependency>
```

2. Hoặc download JAR từ: https://github.com/paypal/PayPal-Java-SDK

## Bước 6: Test PayPal Integration

1. Sử dụng PayPal Sandbox để test
2. Tạo tài khoản test trong PayPal Developer Dashboard
3. Test flow thanh toán:
   - Thêm vé vào giỏ hàng
   - Click "Thanh toán PayPal"
   - Đăng nhập với tài khoản PayPal test
   - Xác nhận thanh toán
   - Kiểm tra callback và cập nhật booking status

## Lưu ý quan trọng

1. **Security**: Không commit PayPal credentials vào Git
2. **HTTPS**: PayPal yêu cầu HTTPS cho production
3. **Webhook**: Cân nhắc setup PayPal Webhook để xử lý payment notifications
4. **Error Handling**: Cải thiện error handling trong PayPalCallbackServlet

## Troubleshooting

- **Lỗi "Invalid credentials"**: Kiểm tra lại Client ID và Secret
- **Lỗi "Redirect URL mismatch"**: Đảm bảo Return URL khớp với cấu hình trong PayPal App
- **Payment không được xác nhận**: Kiểm tra PayPalCallbackServlet và database logs

