-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th10 28, 2024 lúc 05:25 AM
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
-- Cơ sở dữ liệu: `food-oder`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tbl_admin`
--

CREATE TABLE `tbl_admin` (
  `id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tbl_admin`
--

INSERT INTO `tbl_admin` (`id`, `full_name`, `username`, `password`) VALUES
(10, 'Đức Duy', 'Duy111', '11111111'),
(12, 'Đức Thịnh', 'ThinhLe', '121212');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tbl_category`
--

CREATE TABLE `tbl_category` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(100) NOT NULL,
  `featured` varchar(10) NOT NULL,
  `active` varchar(10) NOT NULL,
  `image_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tbl_category`
--

INSERT INTO `tbl_category` (`id`, `title`, `featured`, `active`, `image_name`) VALUES
(29, 'Pizza', 'Yes', 'Yes', 'Food_Category_735.jpg'),
(30, 'Buger', 'Yes', 'Yes', 'Food_Category_381.jpg'),
(31, 'Momo', 'Yes', 'Yes', 'Food_Category_438.jpg'),
(33, 'Chicken ', 'Yes', 'Yes', 'Food_Category_631.jpg');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tbl_food`
--

CREATE TABLE `tbl_food` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_name` varchar(255) NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `featured` varchar(10) NOT NULL,
  `active` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tbl_food`
--

INSERT INTO `tbl_food` (`id`, `title`, `description`, `price`, `image_name`, `category_id`, `featured`, `active`) VALUES
(50, 'Pizaa', 'Pizaa là một trong những thực phẩm phổ biến nhất trên thế giới. Pizza được bán tại nhiều nhà hàng', 12.00, 'Food-name-1319.jpg', 29, 'Yes', 'Yes'),
(52, 'Burger ', 'Các loại bánh kẹp có thịt xay, thịt gà, cá, hay cả các món chay ở giữa, nhưng vẫn có lát mì hình tròn.', 10.00, 'Food-name-4266.jpg', 30, 'Yes', 'Yes'),
(54, 'Momo', 'nguồn gốc xuất xứ từ nepal ', 11.00, 'Food-name-6706.jpg', 31, 'Yes', 'Yes'),
(55, 'Chicken ', 'đồ chiên  ', 7.00, 'Food-name-1844.jpg', 33, 'Yes', 'Yes');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tbl_order`
--

CREATE TABLE `tbl_order` (
  `id` int(10) UNSIGNED NOT NULL,
  `food` varchar(150) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `qty` int(11) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `order_date` datetime NOT NULL,
  `status` varchar(50) NOT NULL,
  `customer_name` varchar(150) NOT NULL,
  `customer_contact` varchar(20) NOT NULL,
  `customer_email` varchar(150) NOT NULL,
  `customer_address` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tbl_order`
--

INSERT INTO `tbl_order` (`id`, `food`, `price`, `qty`, `total`, `order_date`, `status`, `customer_name`, `customer_contact`, `customer_email`, `customer_address`) VALUES
(5, ' Pizaa', 12.00, 5, 60.00, '2024-11-27 06:13:24', 'Delivered', 'Bùi Đức Duy ', '0983224809', 'buiducduy095@gmail.com', 'Phố Viên - Bắc Từ Liêm - Hà Nội '),
(15, ' Momo', 11.00, 2, 22.00, '2024-11-27 06:42:07', 'Delivered', 'Bùi Đức Duy ', '0983224809', 'buiducduy095@gmail.com', 'Nam Định'),
(16, ' Momo', 11.00, 8, 88.00, '2024-11-27 12:33:25', 'Delivered', 'Bùi Đức Duy ', '0983224809', 'buiducduy095@gmail.com', 'Ý Yên - Nam Định'),
(17, ' Chicken ', 15.00, 5, 75.00, '2024-11-27 01:41:24', 'Delivered', 'Bùi Đức Duy ', '0983224809', 'buiducduy095@gmail.com', 'Xuân Đỉnh - Bắc Từ Liêm - Hà Nội'),
(18, ' Momo', 11.00, 1, 11.00, '2024-11-27 02:20:41', 'Delivered', 'Bùi Đức Duy ', '0983224809', 'buiducduy095@gmail.com', 'Phố Viên - Hà Nội '),
(19, ' Burger ', 10.00, 4, 40.00, '2024-11-27 02:23:57', 'Delivered', 'Lê Đức Thịnh', '0983224809', 'buiducduy095@gmail.com', 'Đức Thắng - Btl - Hà Nội ');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `tbl_admin`
--
ALTER TABLE `tbl_admin`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `tbl_category`
--
ALTER TABLE `tbl_category`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `tbl_food`
--
ALTER TABLE `tbl_food`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `tbl_order`
--
ALTER TABLE `tbl_order`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `tbl_admin`
--
ALTER TABLE `tbl_admin`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT cho bảng `tbl_category`
--
ALTER TABLE `tbl_category`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT cho bảng `tbl_food`
--
ALTER TABLE `tbl_food`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT cho bảng `tbl_order`
--
ALTER TABLE `tbl_order`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
