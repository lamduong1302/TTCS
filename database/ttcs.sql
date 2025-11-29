-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th10 29, 2025 lúc 10:02 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `ttcs`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `movie_id` int(11) NOT NULL,
  `movie_title` varchar(255) DEFAULT NULL,
  `showtime_id` int(11) NOT NULL,
  `cinema_id` int(11) NOT NULL,
  `cinema_name` varchar(255) DEFAULT NULL,
  `room_id` int(11) NOT NULL,
  `room_name` varchar(255) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `status` varchar(50) DEFAULT 'Chưa thanh toán',
  `seats` varchar(255) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `booking_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `bookings`
--

INSERT INTO `bookings` (`id`, `user_id`, `username`, `movie_id`, `movie_title`, `showtime_id`, `cinema_id`, `cinema_name`, `room_id`, `room_name`, `quantity`, `total_price`, `status`, `seats`, `payment_method`, `booking_date`) VALUES
(1, 1, 'admin', 1, 'Sample Movie', 1, 1, 'Sample Cinema', 1, 'Room 1', 2, 180000.00, 'Đã hủy', 'A1,A2', 'cash', '2025-11-28 08:44:46'),
(2, 1, NULL, 3, NULL, 79, 3, NULL, 3, NULL, 1, 90000.00, 'Đã thanh toán', 'A1', 'PayPal', '2025-11-28 09:13:19'),
(3, 4, NULL, 3, NULL, 82, 3, NULL, 3, NULL, 1, 90000.00, 'Đã thanh toán', 'A1', 'PayPal', '2025-11-28 09:21:36'),
(4, 4, NULL, 4, NULL, 38, 4, NULL, 4, NULL, 1, 90000.00, 'Đã thanh toán', 'B2', 'PayPal', '2025-11-28 09:21:36'),
(5, 4, NULL, 1, NULL, 15, 1, NULL, 1, NULL, 1, 90000.00, 'Đã thanh toán', 'B2', 'PayPal', '2025-11-28 09:29:56'),
(6, 4, NULL, 2, NULL, 8, 2, NULL, 2, NULL, 1, 90000.00, 'Đã hủy', 'A1', 'VNPAY', '2025-11-28 09:34:49'),
(7, 4, NULL, 3, NULL, 79, 3, NULL, 3, NULL, 1, 90000.00, 'Đã hủy', 'B2', 'VNPAY', '2025-11-28 09:34:49');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `movie_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `showtime_id` int(11) NOT NULL,
  `cinema_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `seats` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `movie_id`, `quantity`, `showtime_id`, `cinema_id`, `room_id`, `seats`, `created_at`) VALUES
(5, 4, 3, 1, 79, 3, 3, 'B2', '2025-11-28 09:34:37'),
(6, 4, 2, 1, 8, 2, 2, 'A1', '2025-11-28 09:34:48'),
(7, 4, 4, 1, 86, 4, 4, 'B2', '2025-11-28 09:35:05');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cinemas`
--

CREATE TABLE `cinemas` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `cinemas`
--

INSERT INTO `cinemas` (`id`, `name`, `address`, `phone`, `email`, `status`) VALUES
(1, 'Galaxy Cinema Nguyễn Du', '116 Nguyễn Du, Quận 1, TP.HCM', '02838234567', 'nguyendu@galaxy.com', 'active'),
(2, 'CGV Vincom Đồng Khởi', '72 Lê Thánh Tôn, Quận 1, TP.HCM', '02839360088', 'dongkhoi@cgv.vn', 'active'),
(3, 'BHD Star Bitexco', '36 Hồ Tùng Mậu, Quận 1, TP.HCM', '02862565959', 'bitexco@bhdstar.vn', 'active'),
(4, 'Lotte Cinema Gò Vấp', '242 Nguyễn Văn Lượng, Gò Vấp, TP.HCM', '02839891234', 'govap@lotte.vn', 'active'),
(5, 'Mega GS Cao Thắng', '19 Cao Thắng, Quận 3, TP.HCM', '02873001234', 'caothang@megags.vn', 'inactive');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `movies`
--

CREATE TABLE `movies` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `genre` varchar(100) DEFAULT NULL,
  `director` varchar(150) DEFAULT NULL,
  `release_year` int(11) DEFAULT NULL,
  `release_date` varchar(20) DEFAULT NULL,
  `poster_url` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `views` int(11) DEFAULT 0,
  `trailer_url` varchar(255) DEFAULT NULL,
  `main_actors` text DEFAULT NULL,
  `duration` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `movies`
--

INSERT INTO `movies` (`id`, `title`, `genre`, `director`, `release_year`, `release_date`, `poster_url`, `description`, `views`, `trailer_url`, `main_actors`, `duration`) VALUES
(1, 'Coco', 'Animation', 'Lee Unkrich', 2017, '2017-11-22', '/CinemaLTW/img/coco.jpg', 'Một cậu bé mê âm nhạc lạc vào thế giới người chết.', 0, 'https://youtu.be/Ga6RYejo6Hk', 'Anthony Gonzalez, Gael García Bernal', 105),
(2, 'Avengers: Endgame', 'Action', 'Anthony Russo, Joe Russo', 2019, '2019-04-26', '/CinemaLTW/img/endgame.jpg', 'Trận chiến cuối cùng chống lại Thanos.', 0, 'https://youtu.be/TcMBFSGVi1c', 'Robert Downey Jr., Chris Evans', 181),
(3, 'Fight Club', 'Drama', 'David Fincher', 1999, '1999-10-15', '/CinemaLTW/img/fight-club.jpg', 'Hai người đàn ông lập câu lạc bộ đánh nhau bí mật.', 0, 'https://youtu.be/SUXWAEX2jlg', 'Brad Pitt, Edward Norton', 139),
(4, 'Forrest Gump', 'Drama', 'Robert Zemeckis', 1994, '1994-07-06', '/CinemaLTW/img/forrest-gump.jpg', 'Cuộc đời phi thường của Forrest Gump.', 0, 'https://youtu.be/bLvqoHBptjg', 'Tom Hanks, Robin Wright', 142),
(5, 'Gladiator', 'Action', 'Ridley Scott', 2000, '2000-05-05', '/CinemaLTW/img/gladiator.jpg', 'Tướng quân La Mã trở thành đấu sĩ để trả thù.', 0, 'https://youtu.be/owK1qxDselE', 'Russell Crowe, Joaquin Phoenix', 155),
(6, 'Inception', 'Sci-Fi', 'Christopher Nolan', 2010, '2010-07-16', '/CinemaLTW/img/inception.jpg', 'Một nhóm xâm nhập giấc mơ để đánh cắp ý tưởng.', 0, 'https://youtu.be/YoHD9XEInc0', 'Leonardo DiCaprio, Tom Hardy', 148),
(7, 'Interstellar', 'Sci-Fi', 'Christopher Nolan', 2014, '2014-11-07', '/CinemaLTW/img/interstellar.jpg', 'Một nhóm phi hành gia vượt không gian để cứu Trái Đất.', 0, 'https://youtu.be/zSWdZVtXT7E', 'Matthew McConaughey, Anne Hathaway', 169),
(8, 'Joker', 'Crime', 'Todd Phillips', 2019, '2019-10-04', '/CinemaLTW/img/joker.jpg', 'Nguồn gốc của gã hề tội phạm Joker.', 0, 'https://youtu.be/t433PEQGErc', 'Joaquin Phoenix', 122),
(9, 'La La Land', 'Romance', 'Damien Chazelle', 2016, '2016-12-09', '/CinemaLTW/img/la-la-land.jpg', 'Tình yêu giữa một nghệ sĩ jazz và một nữ diễn viên.', 0, 'https://youtu.be/0pdqf4P9MB8', 'Ryan Gosling, Emma Stone', 128),
(10, 'Parasite', 'Thriller', 'Bong Joon-ho', 2019, '2019-05-30', '/CinemaLTW/img/parasite.jpg', 'Cuộc xâm nhập của một gia đình nghèo vào nhà giàu.', 0, 'https://youtu.be/5xH0HfJHsaY', 'Song Kang-ho, Choi Woo-shik', 132),
(11, 'Pulp Fiction', 'Crime', 'Quentin Tarantino', 1994, '1994-10-14', '/CinemaLTW/img/pulp-fiction.jpg', 'Những câu chuyện đan xen trong thế giới tội phạm.', 0, 'https://youtu.be/s7EdQ4FqbhY', 'John Travolta, Samuel L. Jackson', 154),
(12, 'The Dark Knight', 'Action', 'Christopher Nolan', 2008, '2008-07-18', '/CinemaLTW/img/the-dark-knight.jpg', 'Batman đối đầu Joker để bảo vệ Gotham.', 0, 'https://youtu.be/EXeTwQWrcwY', 'Christian Bale, Heath Ledger', 152),
(13, 'The Godfather', 'Crime', 'Francis Ford Coppola', 1972, '1972-03-24', '/CinemaLTW/img/the-godfather.jpg', 'Gia đình mafia Corleone trong cuộc chiến quyền lực.', 0, 'https://youtu.be/sY1S34973zA', 'Marlon Brando, Al Pacino', 175),
(14, 'The Lord of the Rings', 'Fantasy', 'Peter Jackson', 2001, '2001-12-19', '/CinemaLTW/img/the-lord-of-the-rings.jpg', 'Hành trình tiêu diệt chiếc nhẫn quyền lực.', 0, 'https://youtu.be/V75dMMIW2B4', 'Elijah Wood, Ian McKellen', 178),
(15, 'The Matrix', 'Sci-Fi', 'Lana Wachowski, Lilly Wachowski', 1999, '1999-03-31', '/CinemaLTW/img/the-matrix.jpg', 'Một hacker phát hiện thế giới là mô phỏng.', 0, 'https://youtu.be/vKQi3bBA1y8', 'Keanu Reeves, Laurence Fishburne', 136),
(16, 'The Shawshank Redemption', 'Drama', 'Frank Darabont', 1994, '1994-09-23', '/CinemaLTW/img/the-shawshank-red.jpg', 'Tình bạn và hi vọng trong nhà tù Shawshank.', 0, 'https://youtu.be/6hB3S9bIaco', 'Tim Robbins, Morgan Freeman', 142),
(17, 'The Social Network', 'Drama', 'David Fincher', 2010, '2010-10-01', '/CinemaLTW/img/the-social-network.jpg', 'Câu chuyện về sự thành lập Facebook.', 0, 'https://youtu.be/lB95KLmpLR4', 'Jesse Eisenberg, Andrew Garfield', 120),
(18, 'Titanic', 'Romance', 'James Cameron', 1997, '1997-12-19', '/CinemaLTW/img/titanic.jpg', 'Bi kịch tình yêu trên con tàu Titanic.', 0, 'https://youtu.be/kVrqfYjkTdQ', 'Leonardo DiCaprio, Kate Winslet', 195),
(19, 'Whiplash', 'Drama', 'Damien Chazelle', 2014, '2014-10-10', '/CinemaLTW/img/whiplash.jpg', 'Hành trình điên cuồng của một tay trống trẻ.', 0, 'https://youtu.be/7d_jQycdQGo', 'Miles Teller, J.K. Simmons', 107);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `movie_id` int(11) NOT NULL,
  `movie_title` varchar(255) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `status` varchar(50) DEFAULT 'pending',
  `seats` varchar(255) DEFAULT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `rooms`
--

CREATE TABLE `rooms` (
  `id` int(11) NOT NULL,
  `cinema_id` int(11) NOT NULL,
  `room_name` varchar(100) NOT NULL,
  `total_seats` int(11) DEFAULT 0,
  `seat_layout` text DEFAULT NULL,
  `status` varchar(20) DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `rooms`
--

INSERT INTO `rooms` (`id`, `cinema_id`, `room_name`, `total_seats`, `seat_layout`, `status`) VALUES
(1, 1, 'Phòng 1 - GD', 120, '12x10', 'active'),
(2, 1, 'Phòng 2 - GD', 150, '15x10', 'active'),
(3, 1, 'Phòng 3 - GD', 100, '10x10', 'active'),
(4, 2, 'Phòng 1 - CGV', 180, '18x10', 'active'),
(5, 2, 'Phòng 2 - CGV', 150, '15x10', 'active'),
(6, 2, 'Phòng 3 - CGV', 120, '12x10', 'active'),
(7, 3, 'Phòng 1 - BHD', 160, '16x10', 'active'),
(8, 3, 'Phòng 2 - BHD', 140, '14x10', 'active'),
(9, 3, 'Phòng 3 - BHD', 100, '10x10', 'active'),
(10, 4, 'Phòng 1 - LOTTE', 120, '12x10', 'active'),
(11, 4, 'Phòng 2 - LOTTE', 180, '18x10', 'active'),
(12, 4, 'Phòng 3 - LOTTE', 200, '20x10', 'active'),
(13, 5, 'Phòng 1 - MGS', 100, '10x10', 'active'),
(14, 5, 'Phòng 2 - MGS', 120, '12x10', 'active'),
(15, 5, 'Phòng 3 - MGS', 140, '14x10', 'inactive');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `seats`
--

CREATE TABLE `seats` (
  `id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `seat_row` varchar(5) NOT NULL,
  `seat_number` int(11) NOT NULL,
  `seat_type` varchar(20) DEFAULT 'standard',
  `status` varchar(20) DEFAULT 'available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `seats`
--

INSERT INTO `seats` (`id`, `room_id`, `seat_row`, `seat_number`, `seat_type`, `status`) VALUES
(1, 1, 'A', 1, 'standard', 'available'),
(2, 1, 'A', 2, 'standard', 'available'),
(3, 1, 'B', 1, 'standard', 'available'),
(4, 1, 'B', 2, 'standard', 'available'),
(5, 2, 'A', 1, 'standard', 'available'),
(6, 2, 'A', 2, 'standard', 'available'),
(7, 2, 'B', 1, 'standard', 'available'),
(8, 2, 'B', 2, 'standard', 'available'),
(9, 3, 'A', 1, 'standard', 'available'),
(10, 3, 'A', 2, 'standard', 'available'),
(11, 3, 'B', 1, 'standard', 'available'),
(12, 3, 'B', 2, 'standard', 'available'),
(13, 4, 'A', 1, 'standard', 'available'),
(14, 4, 'A', 2, 'standard', 'available'),
(15, 4, 'B', 1, 'standard', 'available'),
(16, 4, 'B', 2, 'standard', 'available'),
(17, 5, 'A', 1, 'standard', 'available'),
(18, 5, 'A', 2, 'standard', 'available'),
(19, 5, 'B', 1, 'standard', 'available'),
(20, 5, 'B', 2, 'standard', 'available'),
(21, 6, 'A', 1, 'standard', 'available'),
(22, 6, 'A', 2, 'standard', 'available'),
(23, 6, 'B', 1, 'standard', 'available'),
(24, 6, 'B', 2, 'standard', 'available'),
(25, 7, 'A', 1, 'standard', 'available'),
(26, 7, 'A', 2, 'standard', 'available'),
(27, 7, 'B', 1, 'standard', 'available'),
(28, 7, 'B', 2, 'standard', 'available'),
(29, 8, 'A', 1, 'standard', 'available'),
(30, 8, 'A', 2, 'standard', 'available'),
(31, 8, 'B', 1, 'standard', 'available'),
(32, 8, 'B', 2, 'standard', 'available'),
(33, 9, 'A', 1, 'standard', 'available'),
(34, 9, 'A', 2, 'standard', 'available'),
(35, 9, 'B', 1, 'standard', 'available'),
(36, 9, 'B', 2, 'standard', 'available'),
(37, 10, 'A', 1, 'standard', 'available'),
(38, 10, 'A', 2, 'standard', 'available'),
(39, 10, 'B', 1, 'standard', 'available'),
(40, 10, 'B', 2, 'standard', 'available'),
(41, 11, 'A', 1, 'standard', 'available'),
(42, 11, 'A', 2, 'standard', 'available'),
(43, 11, 'B', 1, 'standard', 'available'),
(44, 11, 'B', 2, 'standard', 'available'),
(45, 12, 'A', 1, 'standard', 'available'),
(46, 12, 'A', 2, 'standard', 'available'),
(47, 12, 'B', 1, 'standard', 'available'),
(48, 12, 'B', 2, 'standard', 'available'),
(49, 13, 'A', 1, 'standard', 'available'),
(50, 13, 'A', 2, 'standard', 'available'),
(51, 13, 'B', 1, 'standard', 'available'),
(52, 13, 'B', 2, 'standard', 'available'),
(53, 14, 'A', 1, 'standard', 'available'),
(54, 14, 'A', 2, 'standard', 'available'),
(55, 14, 'B', 1, 'standard', 'available'),
(56, 14, 'B', 2, 'standard', 'available'),
(57, 15, 'A', 1, 'standard', 'available'),
(58, 15, 'A', 2, 'standard', 'available'),
(59, 15, 'B', 1, 'standard', 'available'),
(60, 15, 'B', 2, 'standard', 'available');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `showtimes`
--

CREATE TABLE `showtimes` (
  `id` int(11) NOT NULL,
  `movie_id` int(11) NOT NULL,
  `cinema_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `show_date` date NOT NULL,
  `show_time` time NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `available_seats` int(11) DEFAULT 0,
  `status` varchar(20) DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `showtimes`
--

INSERT INTO `showtimes` (`id`, `movie_id`, `cinema_id`, `room_id`, `show_date`, `show_time`, `price`, `available_seats`, `status`) VALUES
(1, 1, 1, 1, '2025-11-28', '09:00:00', 90000.00, 4, 'active'),
(2, 1, 1, 1, '2025-11-28', '11:00:00', 90000.00, 4, 'active'),
(3, 1, 1, 1, '2025-11-28', '13:00:00', 90000.00, 4, 'active'),
(4, 1, 1, 1, '2025-11-28', '15:00:00', 90000.00, 4, 'active'),
(5, 1, 1, 1, '2025-11-28', '17:00:00', 90000.00, 4, 'active'),
(6, 1, 1, 1, '2025-11-28', '19:00:00', 90000.00, 4, 'active'),
(7, 1, 1, 1, '2025-11-28', '21:00:00', 90000.00, 4, 'active'),
(8, 2, 2, 2, '2025-11-28', '09:00:00', 90000.00, 4, 'active'),
(9, 2, 2, 2, '2025-11-28', '11:00:00', 90000.00, 4, 'active'),
(10, 2, 2, 2, '2025-11-28', '13:00:00', 90000.00, 4, 'active'),
(11, 2, 2, 2, '2025-11-28', '15:00:00', 90000.00, 4, 'active'),
(12, 2, 2, 2, '2025-11-28', '17:00:00', 90000.00, 4, 'active'),
(13, 2, 2, 2, '2025-11-28', '19:00:00', 90000.00, 4, 'active'),
(14, 2, 2, 2, '2025-11-28', '21:00:00', 90000.00, 4, 'active'),
(15, 1, 1, 1, '2025-11-28', '09:00:00', 90000.00, 4, 'active'),
(16, 1, 1, 1, '2025-11-28', '11:00:00', 90000.00, 4, 'active'),
(17, 1, 1, 1, '2025-11-28', '13:00:00', 90000.00, 4, 'active'),
(18, 1, 1, 1, '2025-11-28', '15:00:00', 90000.00, 4, 'active'),
(19, 1, 1, 1, '2025-11-28', '17:00:00', 90000.00, 4, 'active'),
(20, 1, 1, 1, '2025-11-28', '19:00:00', 90000.00, 4, 'active'),
(21, 1, 1, 1, '2025-11-28', '21:00:00', 90000.00, 4, 'active'),
(22, 2, 2, 2, '2025-11-28', '09:00:00', 90000.00, 4, 'active'),
(23, 2, 2, 2, '2025-11-28', '11:00:00', 90000.00, 4, 'active'),
(24, 2, 2, 2, '2025-11-28', '13:00:00', 90000.00, 4, 'active'),
(25, 2, 2, 2, '2025-11-28', '15:00:00', 90000.00, 4, 'active'),
(26, 2, 2, 2, '2025-11-28', '17:00:00', 90000.00, 4, 'active'),
(27, 2, 2, 2, '2025-11-28', '19:00:00', 90000.00, 4, 'active'),
(28, 2, 2, 2, '2025-11-28', '21:00:00', 90000.00, 4, 'active'),
(29, 3, 3, 3, '2025-11-28', '09:00:00', 90000.00, 4, 'active'),
(30, 3, 3, 3, '2025-11-28', '11:00:00', 90000.00, 4, 'active'),
(31, 3, 3, 3, '2025-11-28', '13:00:00', 90000.00, 4, 'active'),
(32, 3, 3, 3, '2025-11-28', '15:00:00', 90000.00, 4, 'active'),
(33, 3, 3, 3, '2025-11-28', '17:00:00', 90000.00, 4, 'active'),
(34, 3, 3, 3, '2025-11-28', '19:00:00', 90000.00, 4, 'active'),
(35, 3, 3, 3, '2025-11-28', '21:00:00', 90000.00, 4, 'active'),
(36, 4, 4, 4, '2025-11-28', '09:00:00', 90000.00, 4, 'active'),
(37, 4, 4, 4, '2025-11-28', '11:00:00', 90000.00, 4, 'active'),
(38, 4, 4, 4, '2025-11-28', '13:00:00', 90000.00, 4, 'active'),
(39, 4, 4, 4, '2025-11-28', '15:00:00', 90000.00, 4, 'active'),
(40, 4, 4, 4, '2025-11-28', '17:00:00', 90000.00, 4, 'active'),
(41, 4, 4, 4, '2025-11-28', '19:00:00', 90000.00, 4, 'active'),
(42, 4, 4, 4, '2025-11-28', '21:00:00', 90000.00, 4, 'active'),
(43, 5, 5, 5, '2025-11-28', '09:00:00', 90000.00, 4, 'active'),
(44, 5, 5, 5, '2025-11-28', '11:00:00', 90000.00, 4, 'active'),
(45, 5, 5, 5, '2025-11-28', '13:00:00', 90000.00, 4, 'active'),
(46, 5, 5, 5, '2025-11-28', '15:00:00', 90000.00, 4, 'active'),
(47, 5, 5, 5, '2025-11-28', '17:00:00', 90000.00, 4, 'active'),
(48, 5, 5, 5, '2025-11-28', '19:00:00', 90000.00, 4, 'active'),
(49, 5, 5, 5, '2025-11-28', '21:00:00', 90000.00, 4, 'active'),
(65, 1, 1, 1, '2025-11-28', '09:00:00', 90000.00, 4, 'active'),
(66, 1, 1, 1, '2025-11-28', '11:00:00', 90000.00, 4, 'active'),
(67, 1, 1, 1, '2025-11-28', '13:00:00', 90000.00, 4, 'active'),
(68, 1, 1, 1, '2025-11-28', '15:00:00', 90000.00, 4, 'active'),
(69, 1, 1, 1, '2025-11-28', '17:00:00', 90000.00, 4, 'active'),
(70, 1, 1, 1, '2025-11-28', '19:00:00', 90000.00, 4, 'active'),
(71, 1, 1, 1, '2025-11-28', '21:00:00', 90000.00, 4, 'active'),
(72, 2, 2, 2, '2025-11-28', '09:00:00', 90000.00, 4, 'active'),
(73, 2, 2, 2, '2025-11-28', '11:00:00', 90000.00, 4, 'active'),
(74, 2, 2, 2, '2025-11-28', '13:00:00', 90000.00, 4, 'active'),
(75, 2, 2, 2, '2025-11-28', '15:00:00', 90000.00, 4, 'active'),
(76, 2, 2, 2, '2025-11-28', '17:00:00', 90000.00, 4, 'active'),
(77, 2, 2, 2, '2025-11-28', '19:00:00', 90000.00, 4, 'active'),
(78, 2, 2, 2, '2025-11-28', '21:00:00', 90000.00, 4, 'active'),
(79, 3, 3, 3, '2025-11-28', '09:00:00', 90000.00, 4, 'active'),
(80, 3, 3, 3, '2025-11-28', '11:00:00', 90000.00, 4, 'active'),
(81, 3, 3, 3, '2025-11-28', '13:00:00', 90000.00, 4, 'active'),
(82, 3, 3, 3, '2025-11-28', '15:00:00', 90000.00, 4, 'active'),
(83, 3, 3, 3, '2025-11-28', '17:00:00', 90000.00, 4, 'active'),
(84, 3, 3, 3, '2025-11-28', '19:00:00', 90000.00, 4, 'active'),
(85, 3, 3, 3, '2025-11-28', '21:00:00', 90000.00, 4, 'active'),
(86, 4, 4, 4, '2025-11-28', '09:00:00', 90000.00, 4, 'active'),
(87, 4, 4, 4, '2025-11-28', '11:00:00', 90000.00, 4, 'active'),
(88, 4, 4, 4, '2025-11-28', '13:00:00', 90000.00, 4, 'active'),
(89, 4, 4, 4, '2025-11-28', '15:00:00', 90000.00, 4, 'active'),
(90, 4, 4, 4, '2025-11-28', '17:00:00', 90000.00, 4, 'active'),
(91, 4, 4, 4, '2025-11-28', '19:00:00', 90000.00, 4, 'active'),
(92, 4, 4, 4, '2025-11-28', '21:00:00', 90000.00, 4, 'active'),
(93, 5, 5, 5, '2025-11-28', '09:00:00', 90000.00, 4, 'active'),
(94, 5, 5, 5, '2025-11-28', '11:00:00', 90000.00, 4, 'active'),
(95, 5, 5, 5, '2025-11-28', '13:00:00', 90000.00, 4, 'active'),
(96, 5, 5, 5, '2025-11-28', '15:00:00', 90000.00, 4, 'active'),
(97, 5, 5, 5, '2025-11-28', '17:00:00', 90000.00, 4, 'active'),
(98, 5, 5, 5, '2025-11-28', '19:00:00', 90000.00, 4, 'active'),
(99, 5, 5, 5, '2025-11-28', '21:00:00', 90000.00, 4, 'active'),
(130, 6, 2, 6, '2025-11-29', '16:00:00', 90000.00, 4, 'active'),
(131, 6, 2, 6, '2025-11-30', '20:00:00', 90000.00, 4, 'active'),
(132, 7, 3, 7, '2025-11-29', '16:00:00', 90000.00, 4, 'active'),
(133, 7, 3, 7, '2025-11-30', '20:00:00', 90000.00, 4, 'active'),
(134, 8, 3, 8, '2025-11-29', '16:00:00', 90000.00, 4, 'active'),
(135, 8, 3, 8, '2025-11-30', '20:00:00', 90000.00, 4, 'active'),
(136, 9, 3, 9, '2025-11-29', '16:00:00', 90000.00, 4, 'active'),
(137, 9, 3, 9, '2025-11-30', '20:00:00', 90000.00, 4, 'active'),
(138, 10, 4, 10, '2025-11-29', '16:00:00', 90000.00, 4, 'active'),
(139, 10, 4, 10, '2025-11-30', '20:00:00', 90000.00, 4, 'active'),
(140, 11, 4, 11, '2025-11-29', '16:00:00', 90000.00, 4, 'active'),
(141, 11, 4, 11, '2025-11-30', '20:00:00', 90000.00, 4, 'active'),
(142, 12, 4, 12, '2025-11-29', '16:00:00', 90000.00, 4, 'active'),
(143, 12, 4, 12, '2025-11-30', '20:00:00', 90000.00, 4, 'active'),
(144, 13, 5, 13, '2025-11-29', '16:00:00', 90000.00, 4, 'active'),
(145, 13, 5, 13, '2025-11-30', '20:00:00', 90000.00, 4, 'active'),
(146, 14, 5, 14, '2025-11-29', '16:00:00', 90000.00, 4, 'active'),
(147, 14, 5, 14, '2025-11-30', '20:00:00', 90000.00, 4, 'active'),
(148, 15, 5, 15, '2025-11-29', '16:00:00', 90000.00, 4, 'active'),
(149, 15, 5, 15, '2025-11-30', '20:00:00', 90000.00, 4, 'active'),
(150, 16, 1, 1, '2025-11-29', '16:00:00', 90000.00, 4, 'active'),
(151, 16, 1, 1, '2025-11-30', '20:00:00', 90000.00, 4, 'active'),
(152, 17, 1, 2, '2025-11-29', '16:00:00', 90000.00, 4, 'active'),
(153, 17, 1, 2, '2025-11-30', '20:00:00', 90000.00, 4, 'active'),
(154, 18, 1, 3, '2025-11-29', '16:00:00', 90000.00, 4, 'active'),
(155, 18, 1, 3, '2025-11-30', '20:00:00', 90000.00, 4, 'active'),
(156, 19, 2, 4, '2025-11-29', '16:00:00', 90000.00, 4, 'active'),
(157, 19, 2, 4, '2025-11-30', '20:00:00', 90000.00, 4, 'active');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `showtime_seats`
--

CREATE TABLE `showtime_seats` (
  `id` int(11) NOT NULL,
  `showtime_id` int(11) NOT NULL,
  `seat_id` int(11) NOT NULL,
  `booking_id` int(11) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'available',
  `reserved_until` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `showtime_seats`
--

INSERT INTO `showtime_seats` (`id`, `showtime_id`, `seat_id`, `booking_id`, `status`, `reserved_until`, `created_at`) VALUES
(1, 1, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(2, 2, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(3, 3, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(4, 4, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(5, 5, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(6, 6, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(7, 7, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(8, 15, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(9, 16, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(10, 17, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(11, 18, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(12, 19, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(13, 20, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(14, 21, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(15, 65, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(16, 66, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(17, 67, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(18, 68, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(19, 69, 1, NULL, 'reserved', '2025-11-28 09:13:59', '2025-11-28 08:44:52'),
(20, 70, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(21, 71, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(22, 150, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(23, 151, 1, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(24, 1, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(25, 2, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(26, 3, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(27, 4, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(28, 5, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(29, 6, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(30, 7, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(31, 15, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(32, 16, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(33, 17, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(34, 18, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(35, 19, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(36, 20, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(37, 21, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(38, 65, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(39, 66, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(40, 67, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(41, 68, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(42, 69, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(43, 70, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(44, 71, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(45, 150, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(46, 151, 2, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(47, 1, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(48, 2, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(49, 3, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(50, 4, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(51, 5, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(52, 6, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(53, 7, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(54, 15, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(55, 16, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(56, 17, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(57, 18, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(58, 19, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(59, 20, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(60, 21, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(61, 65, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(62, 66, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(63, 67, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(64, 68, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(65, 69, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(66, 70, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(67, 71, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(68, 150, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(69, 151, 3, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(70, 1, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(71, 2, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(72, 3, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(73, 4, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(74, 5, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(75, 6, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(76, 7, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(77, 15, 4, 5, 'booked', NULL, '2025-11-28 08:44:52'),
(78, 16, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(79, 17, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(80, 18, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(81, 19, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(82, 20, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(83, 21, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(84, 65, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(85, 66, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(86, 67, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(87, 68, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(88, 69, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(89, 70, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(90, 71, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(91, 150, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(92, 151, 4, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(93, 8, 5, NULL, 'reserved', '2025-11-28 09:44:48', '2025-11-28 08:44:52'),
(94, 9, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(95, 10, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(96, 11, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(97, 12, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(98, 13, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(99, 14, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(100, 22, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(101, 23, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(102, 24, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(103, 25, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(104, 26, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(105, 27, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(106, 28, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(107, 72, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(108, 73, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(109, 74, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(110, 75, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(111, 76, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(112, 77, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(113, 78, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(114, 152, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(115, 153, 5, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(116, 8, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(117, 9, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(118, 10, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(119, 11, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(120, 12, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(121, 13, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(122, 14, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(123, 22, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(124, 23, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(125, 24, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(126, 25, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(127, 26, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(128, 27, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(129, 28, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(130, 72, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(131, 73, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(132, 74, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(133, 75, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(134, 76, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(135, 77, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(136, 78, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(137, 152, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(138, 153, 6, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(139, 8, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(140, 9, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(141, 10, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(142, 11, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(143, 12, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(144, 13, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(145, 14, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(146, 22, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(147, 23, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(148, 24, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(149, 25, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(150, 26, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(151, 27, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(152, 28, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(153, 72, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(154, 73, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(155, 74, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(156, 75, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(157, 76, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(158, 77, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(159, 78, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(160, 152, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(161, 153, 7, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(162, 8, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(163, 9, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(164, 10, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(165, 11, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(166, 12, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(167, 13, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(168, 14, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(169, 22, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(170, 23, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(171, 24, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(172, 25, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(173, 26, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(174, 27, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(175, 28, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(176, 72, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(177, 73, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(178, 74, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(179, 75, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(180, 76, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(181, 77, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(182, 78, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(183, 152, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(184, 153, 8, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(185, 29, 9, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(186, 30, 9, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(187, 31, 9, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(188, 32, 9, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(189, 33, 9, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(190, 34, 9, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(191, 35, 9, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(192, 79, 9, 2, 'booked', NULL, '2025-11-28 08:44:52'),
(193, 80, 9, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(194, 81, 9, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(195, 82, 9, 3, 'booked', NULL, '2025-11-28 08:44:52'),
(196, 83, 9, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(197, 84, 9, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(198, 85, 9, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(199, 154, 9, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(200, 155, 9, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(201, 29, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(202, 30, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(203, 31, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(204, 32, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(205, 33, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(206, 34, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(207, 35, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(208, 79, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(209, 80, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(210, 81, 10, NULL, 'reserved', '2025-11-28 09:18:40', '2025-11-28 08:44:52'),
(211, 82, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(212, 83, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(213, 84, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(214, 85, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(215, 154, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(216, 155, 10, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(217, 29, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(218, 30, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(219, 31, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(220, 32, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(221, 33, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(222, 34, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(223, 35, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(224, 79, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(225, 80, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(226, 81, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(227, 82, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(228, 83, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(229, 84, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(230, 85, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(231, 154, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(232, 155, 11, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(233, 29, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(234, 30, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(235, 31, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(236, 32, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(237, 33, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(238, 34, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(239, 35, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(240, 79, 12, NULL, 'reserved', '2025-11-28 09:44:37', '2025-11-28 08:44:52'),
(241, 80, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(242, 81, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(243, 82, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(244, 83, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(245, 84, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(246, 85, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(247, 154, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(248, 155, 12, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(249, 36, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(250, 37, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(251, 38, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(252, 39, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(253, 40, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(254, 41, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(255, 42, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(256, 86, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(257, 87, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(258, 88, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(259, 89, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(260, 90, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(261, 91, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(262, 92, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(263, 156, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(264, 157, 13, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(265, 36, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(266, 37, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(267, 38, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(268, 39, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(269, 40, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(270, 41, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(271, 42, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(272, 86, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(273, 87, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(274, 88, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(275, 89, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(276, 90, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(277, 91, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(278, 92, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(279, 156, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(280, 157, 14, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(281, 36, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(282, 37, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(283, 38, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(284, 39, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(285, 40, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(286, 41, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(287, 42, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(288, 86, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(289, 87, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(290, 88, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(291, 89, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(292, 90, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(293, 91, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(294, 92, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(295, 156, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(296, 157, 15, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(297, 36, 16, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(298, 37, 16, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(299, 38, 16, 4, 'booked', NULL, '2025-11-28 08:44:52'),
(300, 39, 16, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(301, 40, 16, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(302, 41, 16, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(303, 42, 16, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(304, 86, 16, NULL, 'reserved', '2025-11-28 09:45:05', '2025-11-28 08:44:52'),
(305, 87, 16, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(306, 88, 16, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(307, 89, 16, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(308, 90, 16, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(309, 91, 16, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(310, 92, 16, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(311, 156, 16, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(312, 157, 16, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(313, 43, 17, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(314, 44, 17, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(315, 45, 17, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(316, 46, 17, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(317, 47, 17, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(318, 48, 17, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(319, 49, 17, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(320, 93, 17, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(321, 94, 17, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(322, 95, 17, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(323, 96, 17, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(324, 97, 17, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(325, 98, 17, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(326, 99, 17, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(327, 43, 18, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(328, 44, 18, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(329, 45, 18, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(330, 46, 18, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(331, 47, 18, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(332, 48, 18, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(333, 49, 18, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(334, 93, 18, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(335, 94, 18, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(336, 95, 18, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(337, 96, 18, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(338, 97, 18, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(339, 98, 18, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(340, 99, 18, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(341, 43, 19, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(342, 44, 19, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(343, 45, 19, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(344, 46, 19, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(345, 47, 19, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(346, 48, 19, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(347, 49, 19, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(348, 93, 19, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(349, 94, 19, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(350, 95, 19, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(351, 96, 19, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(352, 97, 19, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(353, 98, 19, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(354, 99, 19, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(355, 43, 20, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(356, 44, 20, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(357, 45, 20, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(358, 46, 20, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(359, 47, 20, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(360, 48, 20, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(361, 49, 20, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(362, 93, 20, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(363, 94, 20, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(364, 95, 20, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(365, 96, 20, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(366, 97, 20, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(367, 98, 20, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(368, 99, 20, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(369, 130, 21, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(370, 131, 21, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(371, 130, 22, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(372, 131, 22, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(373, 130, 23, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(374, 131, 23, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(375, 130, 24, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(376, 131, 24, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(377, 132, 25, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(378, 133, 25, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(379, 132, 26, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(380, 133, 26, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(381, 132, 27, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(382, 133, 27, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(383, 132, 28, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(384, 133, 28, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(385, 134, 29, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(386, 135, 29, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(387, 134, 30, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(388, 135, 30, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(389, 134, 31, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(390, 135, 31, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(391, 134, 32, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(392, 135, 32, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(393, 136, 33, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(394, 137, 33, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(395, 136, 34, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(396, 137, 34, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(397, 136, 35, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(398, 137, 35, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(399, 136, 36, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(400, 137, 36, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(401, 138, 37, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(402, 139, 37, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(403, 138, 38, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(404, 139, 38, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(405, 138, 39, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(406, 139, 39, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(407, 138, 40, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(408, 139, 40, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(409, 140, 41, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(410, 141, 41, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(411, 140, 42, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(412, 141, 42, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(413, 140, 43, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(414, 141, 43, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(415, 140, 44, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(416, 141, 44, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(417, 142, 45, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(418, 143, 45, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(419, 142, 46, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(420, 143, 46, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(421, 142, 47, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(422, 143, 47, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(423, 142, 48, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(424, 143, 48, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(425, 144, 49, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(426, 145, 49, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(427, 144, 50, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(428, 145, 50, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(429, 144, 51, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(430, 145, 51, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(431, 144, 52, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(432, 145, 52, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(433, 146, 53, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(434, 147, 53, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(435, 146, 54, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(436, 147, 54, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(437, 146, 55, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(438, 147, 55, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(439, 146, 56, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(440, 147, 56, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(441, 148, 57, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(442, 149, 57, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(443, 148, 58, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(444, 149, 58, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(445, 148, 59, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(446, 149, 59, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(447, 148, 60, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(448, 149, 60, NULL, 'available', NULL, '2025-11-28 08:44:52'),
(512, 79, 9, 2, 'booked', NULL, '2025-11-28 09:13:19'),
(513, 82, 9, 3, 'booked', NULL, '2025-11-28 09:21:36'),
(514, 38, 16, 4, 'booked', NULL, '2025-11-28 09:21:36'),
(515, 15, 4, 5, 'booked', NULL, '2025-11-28 09:29:56'),
(516, 8, 5, 6, 'reserved', '2025-11-28 09:44:49', '2025-11-28 09:34:49'),
(517, 79, 12, 7, 'reserved', '2025-11-28 09:44:49', '2025-11-28 09:34:49');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(150) NOT NULL,
  `role` varchar(20) DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `email`, `role`) VALUES
(1, 'admin', 'admin123', 'admin123@ghghghgh', 'user'),
(3, 'admin1', 'admin123', 'admin@example.com', 'admin'),
(4, 'admin2', '111111', 'admin123@gddhghghgh', 'user');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `movie_id` (`movie_id`),
  ADD KEY `showtime_id` (`showtime_id`),
  ADD KEY `cinema_id` (`cinema_id`),
  ADD KEY `room_id` (`room_id`);

--
-- Chỉ mục cho bảng `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `movie_id` (`movie_id`),
  ADD KEY `showtime_id` (`showtime_id`),
  ADD KEY `cinema_id` (`cinema_id`),
  ADD KEY `room_id` (`room_id`);

--
-- Chỉ mục cho bảng `cinemas`
--
ALTER TABLE `cinemas`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `movie_id` (`movie_id`);

--
-- Chỉ mục cho bảng `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cinema_id` (`cinema_id`);

--
-- Chỉ mục cho bảng `seats`
--
ALTER TABLE `seats`
  ADD PRIMARY KEY (`id`),
  ADD KEY `room_id` (`room_id`);

--
-- Chỉ mục cho bảng `showtimes`
--
ALTER TABLE `showtimes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `movie_id` (`movie_id`),
  ADD KEY `cinema_id` (`cinema_id`),
  ADD KEY `room_id` (`room_id`);

--
-- Chỉ mục cho bảng `showtime_seats`
--
ALTER TABLE `showtime_seats`
  ADD PRIMARY KEY (`id`),
  ADD KEY `showtime_id` (`showtime_id`),
  ADD KEY `seat_id` (`seat_id`),
  ADD KEY `booking_id` (`booking_id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `cinemas`
--
ALTER TABLE `cinemas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `movies`
--
ALTER TABLE `movies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT cho bảng `seats`
--
ALTER TABLE `seats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT cho bảng `showtimes`
--
ALTER TABLE `showtimes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=158;

--
-- AUTO_INCREMENT cho bảng `showtime_seats`
--
ALTER TABLE `showtime_seats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=518;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_ibfk_3` FOREIGN KEY (`showtime_id`) REFERENCES `showtimes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_ibfk_4` FOREIGN KEY (`cinema_id`) REFERENCES `cinemas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_ibfk_5` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_3` FOREIGN KEY (`showtime_id`) REFERENCES `showtimes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_4` FOREIGN KEY (`cinema_id`) REFERENCES `cinemas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_5` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `rooms`
--
ALTER TABLE `rooms`
  ADD CONSTRAINT `rooms_ibfk_1` FOREIGN KEY (`cinema_id`) REFERENCES `cinemas` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `seats`
--
ALTER TABLE `seats`
  ADD CONSTRAINT `seats_ibfk_1` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `showtimes`
--
ALTER TABLE `showtimes`
  ADD CONSTRAINT `showtimes_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `showtimes_ibfk_2` FOREIGN KEY (`cinema_id`) REFERENCES `cinemas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `showtimes_ibfk_3` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `showtime_seats`
--
ALTER TABLE `showtime_seats`
  ADD CONSTRAINT `showtime_seats_ibfk_1` FOREIGN KEY (`showtime_id`) REFERENCES `showtimes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `showtime_seats_ibfk_2` FOREIGN KEY (`seat_id`) REFERENCES `seats` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `showtime_seats_ibfk_3` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
