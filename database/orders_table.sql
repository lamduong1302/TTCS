-- Tạo bảng orders để quản lý đơn hàng
-- Database: TTCS

USE TTCS;

-- Tạo bảng orders nếu chưa có
CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    userId INT NOT NULL,
    movieId INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    seats VARCHAR(500) DEFAULT NULL,
    totalPrice DECIMAL(10,2) NOT NULL,
    status VARCHAR(50) DEFAULT 'Chưa thanh toán',
    orderDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    paymentMethod VARCHAR(50) DEFAULT 'Chưa thanh toán',
    showtime DATETIME DEFAULT NULL,
    cinemaRoom VARCHAR(50) DEFAULT NULL,
    ticketCode VARCHAR(100) DEFAULT NULL,
    FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (movieId) REFERENCES movies(id) ON DELETE CASCADE,
    INDEX idx_userId (userId),
    INDEX idx_movieId (movieId),
    INDEX idx_status (status),
    INDEX idx_orderDate (orderDate)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Thêm dữ liệu mẫu (tuỳ chọn)
-- INSERT INTO orders (userId, movieId, quantity, seats, totalPrice, status, orderDate) VALUES
-- (1, 1, 2, 'A1,A2', 160000, 'Đã thanh toán', NOW()),
-- (2, 2, 1, 'B5', 80000, 'Chưa thanh toán', NOW()),
-- (1, 3, 3, 'C1,C2,C3', 240000, 'Đã thanh toán', NOW());

-- Xem cấu trúc bảng
DESCRIBE orders;

-- Kiểm tra dữ liệu
SELECT * FROM orders;
