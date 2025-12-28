-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 12, 2024 at 09:27 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `website-modavie`
--

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `title`, `image`, `link`, `description`, `user_id`, `is_active`, `created_at`, `updated_at`) VALUES
(4, 'Năng Động Ngày Hè', 'banners/sB1L9t4XpfTlwTtaJKxPB7cjIDGyqEKt8jIv8H2s.png', 'https://www.youtube.com/', 'Bứt phá cùng trang phục hè thoải mái, thấm hút tốt, cho bạn tự tin và sành điệu trong những ngày nắng nóng', 1, 1, '2024-11-07 05:59:09', '2024-11-11 10:37:06'),
(5, 'Rực Rỡ Sắc Xuân', 'banners/QYD15j7Jimgq2RLVXwijndo0crwhwqXXbaWln3dY.png', 'https://www.youtube.com/', 'Khám phá bộ sưu tập mới với màu sắc nhẹ nhàng, tươi sáng và chất liệu thoáng mát. Hoàn hảo cho ngày xuân tràn đầy năng lượng!', 1, 1, '2024-11-07 05:59:09', '2024-11-11 10:37:29');

-- --------------------------------------------------------

--
-- Table structure for table `bills`
--

CREATE TABLE `bills` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `is_guest` tinyint(1) NOT NULL DEFAULT '1',
  `user_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `payment_method` enum('cod','online') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cod',
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `note` text COLLATE utf8mb4_unicode_ci,
  `voucher_id` bigint UNSIGNED DEFAULT NULL,
  `order_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bills`
--

INSERT INTO `bills` (`id`, `user_id`, `is_guest`, `user_name`, `user_email`, `user_phone`, `user_address`, `total`, `payment_method`, `status`, `note`, `voucher_id`, `order_code`, `created_at`, `updated_at`) VALUES
(11, NULL, 1, 'Dawson Predovic', 'thalia.auer@example.org', '(385) 465-4469', '218 West Corner Suite 386\nHackettberg, WV 31520', 205319.00, 'online', '4', NULL, NULL, 'ORD-OEXXPSII', '2024-11-07 06:04:32', '2024-11-07 13:12:00'),
(12, 7, 1, 'Ebony Kemmer V', 'cameron.reichel@example.com', '+1 (680) 225-0649', '25361 Koss Loop Apt. 952\nNorth Kayla, AK 13332-1807', 378417.00, 'cod', '4', NULL, NULL, 'ORD-SM4SBNUN', '2024-11-07 06:04:32', '2024-11-12 06:40:43'),
(13, 10, 1, 'Clemmie Bayer', 'brianne07@example.net', '805.835.7823', '20635 Bayer Stream Apt. 481\nLedaburgh, CO 90016-4955', 285963.00, 'cod', '2', 'Delectus doloribus et sed atque architecto qui.', 7, 'ORD-G1JFUQ8S', '2024-11-07 06:04:32', '2024-11-07 13:11:26'),
(14, 9, 1, 'Miss Lacey Johns', 'cortiz@example.org', '+16408568603', '46635 Fisher Stream\nLake Ezekielbury, TN 24485-4625', 149656.00, 'cod', '4', 'Libero voluptas est dolor ea laudantium totam.', NULL, 'ORD-ETSGMG9I', '2024-11-07 06:04:32', '2024-11-07 13:30:55'),
(15, 6, 1, 'Jake Hudson', 'xmertz@example.net', '(952) 548-4949', '62460 Cartwright Forks Apt. 770\nRodolfofort, MA 14786', 203021.00, 'cod', '4', 'Quo vitae est sapiente ratione illo.', NULL, 'ORD-NAKHI5JV', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(16, 3, 1, 'Miss Verdie Senger DDS', 'clemens.frami@example.org', '351.281.7221', '7167 Johns Dale Apt. 424\nNorth Kavonview, AL 13564-7245', 221263.00, 'online', '6', 'Sit soluta nobis facilis voluptate nihil.', NULL, 'ORD-VIVID26R', '2024-11-07 06:04:32', '2024-11-07 13:12:46'),
(17, 5, 1, 'Prof. Irving Buckridge IV', 'ariane74@example.org', '+1 (862) 280-1225', '5249 Ezekiel Shoals\nSouth Madonnaton, ME 08279-0051', 176263.00, 'cod', '2', 'Omnis praesentium unde asperiores unde unde.', 7, 'ORD-QCYIEKTH', '2024-11-07 06:04:32', '2024-11-12 06:40:31'),
(18, 7, 1, 'Mrs. Ruthe Bergstrom PhD', 'walter.vallie@example.com', '1-210-810-8228', '3945 Emery Ranch\nManteborough, MS 46140', 165431.00, 'online', '4', 'Qui dolores quo non.', NULL, 'ORD-HIJPFL91', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(19, 8, 1, 'Mrs. Jeanie Mante', 'dejon59@example.com', '+1 (936) 750-1099', '998 Nolan Junctions\nKuhnbury, WY 01047', 243766.00, 'online', '2', NULL, NULL, 'ORD-14THF9NY', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(20, 2, 1, 'Jamar Grant', 'lowe.milton@example.com', '734.977.8234', '720 Marie Motorway\nHarrisfurt, VA 82733', 300839.00, 'online', '6', 'Cupiditate officia eos voluptate.', NULL, 'ORD-9SUM46TB', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(28, NULL, 0, 'Dương Thảo', 'duongthao0167@gmail.com', '0986116701', 'Tòa nhà FPT Polytechnic - P. Trịnh Văn Bô - Xuân Phương - Nam Từ Liêm', 600000.00, 'cod', '1', NULL, NULL, 'MODAVIEODTWFHVPTC', '2024-11-12 07:38:55', '2024-11-12 07:38:55'),
(29, 14, 1, 'Dương Thảo', 'hoanganhgialai859@gmail.com', '0986116701', 'Tòa nhà FPT Polytechnic - P. Trịnh Văn Bô - Xuân Phương - Nam Từ Liêm', 510000.00, 'cod', '4', NULL, 1, 'MODAVIE8BLC3JQEEP', '2024-11-12 07:43:30', '2024-11-12 07:45:18');

-- --------------------------------------------------------

--
-- Table structure for table `bill_details`
--

CREATE TABLE `bill_details` (
  `id` bigint UNSIGNED NOT NULL,
  `bill_id` bigint UNSIGNED NOT NULL,
  `product_variant_id` bigint UNSIGNED DEFAULT NULL,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `size` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bill_details`
--

INSERT INTO `bill_details` (`id`, `bill_id`, `product_variant_id`, `product_name`, `quantity`, `price`, `size`, `color`, `created_at`, `updated_at`) VALUES
(1, 11, NULL, 'quia', 4, 257.38, 'M', 'Blue', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(2, 12, 5, 'sunt', 7, 477.84, 'L', 'Blue', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(3, 12, 7, 'aliquid', 1, 133.65, 'S', 'Green', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(4, 12, 17, 'perspiciatis', 5, 302.65, 'M', 'Green', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(5, 13, 14, 'reprehenderit', 3, 103.59, 'L', 'Red', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(6, 14, 10, 'aspernatur', 2, 253.21, 'L', 'Green', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(7, 14, 10, 'facilis', 4, 413.94, 'L', 'Green', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(8, 15, 15, 'provident', 2, 481.24, 'XL', 'Green', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(9, 16, 8, 'porro', 1, 209.40, 'XL', 'Blue', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(10, 16, 17, 'minus', 6, 117.10, 'S', 'Green', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(11, 16, 15, 'ut', 7, 446.35, 'S', 'Blue', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(12, 17, 17, 'sint', 5, 394.07, 'S', 'Red', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(13, 17, 4, 'vitae', 1, 208.18, 'XL', 'Blue', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(14, 17, 15, 'ut', 3, 103.04, 'M', 'Red', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(15, 18, 17, 'id', 4, 279.06, 'M', 'Blue', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(16, 19, 13, 'repellendus', 1, 397.86, 'S', 'Green', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(17, 19, 3, 'reprehenderit', 2, 73.70, 'S', 'Red', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(18, 20, 18, 'voluptatem', 3, 389.43, 'L', 'Blue', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(19, 20, 20, 'qui', 8, 184.06, 'L', 'Green', '2024-11-07 06:04:32', '2024-11-07 06:04:32'),
(27, 28, 21, 'Đầm suông thanh lịch', 2, 300000.00, 'XXL', 'Nâu Đất', '2024-11-12 07:38:55', '2024-11-12 07:38:55'),
(28, 29, 5, 'Áo tank top nữ mát mẻ', 1, 600000.00, 'XXL', 'Nâu Đất', '2024-11-12 07:43:30', '2024-11-12 07:43:30');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `img_avt` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `view` bigint NOT NULL DEFAULT '0',
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `title`, `img_avt`, `content`, `is_active`, `view`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Người tiêu dùng Việt Nam quan tâm hơn đến cách chi tiêu 4', 'blogs/ir7qF6cZWzYp9uLnq7b3ydRa7pYbovAzG2eMUfoz.jpg', '<h1>Người ti&ecirc;u d&ugrave;ng Việt Nam quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u</h1>\r\n\r\n<h2>Ng&agrave;y 11-11, C&ocirc;ng ty kiểm to&aacute;n PricewaterhouseCoopers (PwC) Việt Nam ch&iacute;nh thức ra mắt Khảo s&aacute;t Người ti&ecirc;u d&ugrave;ng 2024 - B&aacute;o c&aacute;o tại Việt Nam, trong đ&oacute; cho biết, người ti&ecirc;u d&ugrave;ng Việt Nam quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u trong thời kỳ kinh tế biến động.</h2>\r\n\r\n<p>Trong khi nền kinh tế khu vực ch&acirc;u &Aacute;-Th&aacute;i B&igrave;nh Dương cho thấy dấu hiệu phục hồi th&igrave; lạm ph&aacute;t dai dẳng vẫn l&agrave; mối lo ngại lớn khiến&nbsp;<a href=\"https://www.qdnd.vn/tag/nguoi-tieu-dung-1237.html\">người ti&ecirc;u d&ugrave;ng</a>&nbsp;trở n&ecirc;n quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u của m&igrave;nh.</p>\r\n\r\n<p>Cuộc khảo s&aacute;t thăm d&ograve; &yacute; kiến của hơn 7.000 người ti&ecirc;u d&ugrave;ng trong khu vực, trong đ&oacute; c&oacute; 515 người đến từ Việt Nam, cho thấy lạm ph&aacute;t l&agrave; rủi ro h&agrave;ng đầu đối với đại đa số người ti&ecirc;u d&ugrave;ng Việt trong 12 th&aacute;ng tới. Do đ&oacute;, 63% người ti&ecirc;u d&ugrave;ng Việt Nam dự kiến sẽ gia tăng chi ti&ecirc;u cho mặt h&agrave;ng nhu yếu phẩm, tiếp theo l&agrave; quần &aacute;o (52%) v&agrave; c&aacute;c sản phẩm chăm s&oacute;c sức khỏe (48%). Người ti&ecirc;u d&ugrave;ng chỉ sẵn s&agrave;ng gắn b&oacute; với những thương hiệu m&agrave; họ thực sự tin tưởng. &ldquo;Do đ&oacute;, c&aacute;c doanh nghiệp cần biết c&aacute;ch x&acirc;y dựng niềm tin tr&ecirc;n mọi phương diện v&agrave; h&igrave;nh th&agrave;nh c&aacute;c mối li&ecirc;n kết bền vững với người ti&ecirc;u d&ugrave;ng&rdquo;, khảo s&aacute;t nhấn mạnh.</p>\r\n\r\n<table align=\"center\" border=\"0\" id=\"08a351c5-51fb-4565-b52d-887cbd842af8\">\r\n	<tbody>\r\n		<tr>\r\n			<td><img alt=\"Người tiêu dùng Việt Nam quan tâm hơn đến cách chi tiêu\" src=\"https://file3.qdnd.vn/data/images/0/2024/11/11/upload_2201/sieu%20thi%201.jpg?dpi=150&amp;quality=100&amp;w=870\" /></td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<h2>Người ti&ecirc;u d&ugrave;ng Việt Nam ng&agrave;y c&agrave;ng quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u của m&igrave;nh. Ảnh: kinhtedothi.vn</h2>\r\n			</td>\r\n		</tr>\r\n	</tbody>\r\n</table>\r\n\r\n<p>B&ecirc;n cạnh đ&oacute;, người ti&ecirc;u d&ugrave;ng Việt Nam cũng t&iacute;ch cực đ&oacute;n nhận v&agrave; sử dụng c&aacute;c nền tảng mạng x&atilde; hội, với mục đ&iacute;ch tiếp cận c&aacute;c thương hiệu mới v&agrave; tham khảo đ&aacute;nh gi&aacute; trước khi mua h&agrave;ng. 71% số người Việt Nam được hỏi cho biết đ&atilde; từng mua sắm th&ocirc;ng qua nền tảng mạng x&atilde; hội, cao hơn đ&aacute;ng kể so với mức trung b&igrave;nh của khu vực l&agrave; 56%.</p>\r\n\r\n<p>Khảo s&aacute;t chỉ r&otilde;, c&ugrave;ng với sự phổ biến của c&aacute;c nền tảng&nbsp;<a href=\"https://www.qdnd.vn/tag/thuong-mai-dien-tu-118.html\">thương mại điện tử</a>, Việt Nam đang c&oacute; tỷ lệ mua sắm trực tuyến cao nhất trong khu vực (67% qua điện thoại di động v&agrave; 44% qua m&aacute;y t&iacute;nh c&aacute; nh&acirc;n), mặc d&ugrave; việc mua sắm trực tiếp tại cửa h&agrave;ng vẫn đang ở mức cao (63%).</p>\r\n\r\n<p>Người ti&ecirc;u d&ugrave;ng Việt Nam đang ng&agrave;y c&agrave;ng ưu ti&ecirc;n t&iacute;nh bền vững trong th&oacute;i quen ti&ecirc;u d&ugrave;ng khi c&oacute; 94% người được hỏi cho biết đ&atilde; trải qua những t&aacute;c động ti&ecirc;u cực của biến đổi kh&iacute; hậu trong cuộc sống hằng ng&agrave;y (tỷ lệ n&agrave;y ở khu vực l&agrave; 88%). Đ&aacute;ng ch&uacute; &yacute;, 74% người ti&ecirc;u d&ugrave;ng Việt Nam b&agrave;y tỏ sẵn s&agrave;ng chi trả cao hơn 20% so với mức gi&aacute; trung b&igrave;nh cho một sản phẩm được l&agrave;m từ vật liệu t&aacute;i chế/bền vững v&agrave; c&oacute; đến 85% sẽ c&acirc;n nhắc việc mua xe hybrid (xe lai) hoặc xe điện trong 3 năm tới.</p>', 1, 45, 8, '2024-11-07 05:59:19', '2024-11-12 07:21:18'),
(2, 'Người tiêu dùng Việt Nam quan tâm hơn đến cách chi tiêu 3', 'blogs/jF8jUdY6LuWMoDRqiknTfgGd1Si09HKyVqBNbWGi.jpg', '<h1>Người ti&ecirc;u d&ugrave;ng Việt Nam quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u</h1>\r\n\r\n<h2>Ng&agrave;y 11-11, C&ocirc;ng ty kiểm to&aacute;n PricewaterhouseCoopers (PwC) Việt Nam ch&iacute;nh thức ra mắt Khảo s&aacute;t Người ti&ecirc;u d&ugrave;ng 2024 - B&aacute;o c&aacute;o tại Việt Nam, trong đ&oacute; cho biết, người ti&ecirc;u d&ugrave;ng Việt Nam quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u trong thời kỳ kinh tế biến động.</h2>\r\n\r\n<p>Trong khi nền kinh tế khu vực ch&acirc;u &Aacute;-Th&aacute;i B&igrave;nh Dương cho thấy dấu hiệu phục hồi th&igrave; lạm ph&aacute;t dai dẳng vẫn l&agrave; mối lo ngại lớn khiến&nbsp;<a href=\"https://www.qdnd.vn/tag/nguoi-tieu-dung-1237.html\">người ti&ecirc;u d&ugrave;ng</a>&nbsp;trở n&ecirc;n quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u của m&igrave;nh.</p>\r\n\r\n<p>Cuộc khảo s&aacute;t thăm d&ograve; &yacute; kiến của hơn 7.000 người ti&ecirc;u d&ugrave;ng trong khu vực, trong đ&oacute; c&oacute; 515 người đến từ Việt Nam, cho thấy lạm ph&aacute;t l&agrave; rủi ro h&agrave;ng đầu đối với đại đa số người ti&ecirc;u d&ugrave;ng Việt trong 12 th&aacute;ng tới. Do đ&oacute;, 63% người ti&ecirc;u d&ugrave;ng Việt Nam dự kiến sẽ gia tăng chi ti&ecirc;u cho mặt h&agrave;ng nhu yếu phẩm, tiếp theo l&agrave; quần &aacute;o (52%) v&agrave; c&aacute;c sản phẩm chăm s&oacute;c sức khỏe (48%). Người ti&ecirc;u d&ugrave;ng chỉ sẵn s&agrave;ng gắn b&oacute; với những thương hiệu m&agrave; họ thực sự tin tưởng. &ldquo;Do đ&oacute;, c&aacute;c doanh nghiệp cần biết c&aacute;ch x&acirc;y dựng niềm tin tr&ecirc;n mọi phương diện v&agrave; h&igrave;nh th&agrave;nh c&aacute;c mối li&ecirc;n kết bền vững với người ti&ecirc;u d&ugrave;ng&rdquo;, khảo s&aacute;t nhấn mạnh.</p>\r\n\r\n<table align=\"center\" border=\"0\" id=\"08a351c5-51fb-4565-b52d-887cbd842af8\">\r\n	<tbody>\r\n		<tr>\r\n			<td><img alt=\"Người tiêu dùng Việt Nam quan tâm hơn đến cách chi tiêu\" src=\"https://file3.qdnd.vn/data/images/0/2024/11/11/upload_2201/sieu%20thi%201.jpg?dpi=150&amp;quality=100&amp;w=870\" /></td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<h2>Người ti&ecirc;u d&ugrave;ng Việt Nam ng&agrave;y c&agrave;ng quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u của m&igrave;nh. Ảnh: kinhtedothi.vn</h2>\r\n			</td>\r\n		</tr>\r\n	</tbody>\r\n</table>\r\n\r\n<p>B&ecirc;n cạnh đ&oacute;, người ti&ecirc;u d&ugrave;ng Việt Nam cũng t&iacute;ch cực đ&oacute;n nhận v&agrave; sử dụng c&aacute;c nền tảng mạng x&atilde; hội, với mục đ&iacute;ch tiếp cận c&aacute;c thương hiệu mới v&agrave; tham khảo đ&aacute;nh gi&aacute; trước khi mua h&agrave;ng. 71% số người Việt Nam được hỏi cho biết đ&atilde; từng mua sắm th&ocirc;ng qua nền tảng mạng x&atilde; hội, cao hơn đ&aacute;ng kể so với mức trung b&igrave;nh của khu vực l&agrave; 56%.</p>\r\n\r\n<p>Khảo s&aacute;t chỉ r&otilde;, c&ugrave;ng với sự phổ biến của c&aacute;c nền tảng&nbsp;<a href=\"https://www.qdnd.vn/tag/thuong-mai-dien-tu-118.html\">thương mại điện tử</a>, Việt Nam đang c&oacute; tỷ lệ mua sắm trực tuyến cao nhất trong khu vực (67% qua điện thoại di động v&agrave; 44% qua m&aacute;y t&iacute;nh c&aacute; nh&acirc;n), mặc d&ugrave; việc mua sắm trực tiếp tại cửa h&agrave;ng vẫn đang ở mức cao (63%).</p>\r\n\r\n<p>Người ti&ecirc;u d&ugrave;ng Việt Nam đang ng&agrave;y c&agrave;ng ưu ti&ecirc;n t&iacute;nh bền vững trong th&oacute;i quen ti&ecirc;u d&ugrave;ng khi c&oacute; 94% người được hỏi cho biết đ&atilde; trải qua những t&aacute;c động ti&ecirc;u cực của biến đổi kh&iacute; hậu trong cuộc sống hằng ng&agrave;y (tỷ lệ n&agrave;y ở khu vực l&agrave; 88%). Đ&aacute;ng ch&uacute; &yacute;, 74% người ti&ecirc;u d&ugrave;ng Việt Nam b&agrave;y tỏ sẵn s&agrave;ng chi trả cao hơn 20% so với mức gi&aacute; trung b&igrave;nh cho một sản phẩm được l&agrave;m từ vật liệu t&aacute;i chế/bền vững v&agrave; c&oacute; đến 85% sẽ c&acirc;n nhắc việc mua xe hybrid (xe lai) hoặc xe điện trong 3 năm tới.</p>', 1, 502, 2, '2024-11-07 05:59:19', '2024-11-12 07:24:51'),
(3, 'Người tiêu dùng Việt Nam quan tâm hơn đến cách chi tiêu 2', 'blogs/AIxhtHW4CbnSw32JdeY12thQ3IY3nMJrZXgyEDH8.jpg', '<h1>Người ti&ecirc;u d&ugrave;ng Việt Nam quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u</h1>\r\n\r\n<h2>Ng&agrave;y 11-11, C&ocirc;ng ty kiểm to&aacute;n PricewaterhouseCoopers (PwC) Việt Nam ch&iacute;nh thức ra mắt Khảo s&aacute;t Người ti&ecirc;u d&ugrave;ng 2024 - B&aacute;o c&aacute;o tại Việt Nam, trong đ&oacute; cho biết, người ti&ecirc;u d&ugrave;ng Việt Nam quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u trong thời kỳ kinh tế biến động.</h2>\r\n\r\n<p>Trong khi nền kinh tế khu vực ch&acirc;u &Aacute;-Th&aacute;i B&igrave;nh Dương cho thấy dấu hiệu phục hồi th&igrave; lạm ph&aacute;t dai dẳng vẫn l&agrave; mối lo ngại lớn khiến&nbsp;<a href=\"https://www.qdnd.vn/tag/nguoi-tieu-dung-1237.html\">người ti&ecirc;u d&ugrave;ng</a>&nbsp;trở n&ecirc;n quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u của m&igrave;nh.</p>\r\n\r\n<p>Cuộc khảo s&aacute;t thăm d&ograve; &yacute; kiến của hơn 7.000 người ti&ecirc;u d&ugrave;ng trong khu vực, trong đ&oacute; c&oacute; 515 người đến từ Việt Nam, cho thấy lạm ph&aacute;t l&agrave; rủi ro h&agrave;ng đầu đối với đại đa số người ti&ecirc;u d&ugrave;ng Việt trong 12 th&aacute;ng tới. Do đ&oacute;, 63% người ti&ecirc;u d&ugrave;ng Việt Nam dự kiến sẽ gia tăng chi ti&ecirc;u cho mặt h&agrave;ng nhu yếu phẩm, tiếp theo l&agrave; quần &aacute;o (52%) v&agrave; c&aacute;c sản phẩm chăm s&oacute;c sức khỏe (48%). Người ti&ecirc;u d&ugrave;ng chỉ sẵn s&agrave;ng gắn b&oacute; với những thương hiệu m&agrave; họ thực sự tin tưởng. &ldquo;Do đ&oacute;, c&aacute;c doanh nghiệp cần biết c&aacute;ch x&acirc;y dựng niềm tin tr&ecirc;n mọi phương diện v&agrave; h&igrave;nh th&agrave;nh c&aacute;c mối li&ecirc;n kết bền vững với người ti&ecirc;u d&ugrave;ng&rdquo;, khảo s&aacute;t nhấn mạnh.</p>\r\n\r\n<table align=\"center\" border=\"0\" id=\"08a351c5-51fb-4565-b52d-887cbd842af8\">\r\n	<tbody>\r\n		<tr>\r\n			<td><img alt=\"Người tiêu dùng Việt Nam quan tâm hơn đến cách chi tiêu\" src=\"https://file3.qdnd.vn/data/images/0/2024/11/11/upload_2201/sieu%20thi%201.jpg?dpi=150&amp;quality=100&amp;w=870\" /></td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<h2>Người ti&ecirc;u d&ugrave;ng Việt Nam ng&agrave;y c&agrave;ng quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u của m&igrave;nh. Ảnh: kinhtedothi.vn</h2>\r\n			</td>\r\n		</tr>\r\n	</tbody>\r\n</table>\r\n\r\n<p>B&ecirc;n cạnh đ&oacute;, người ti&ecirc;u d&ugrave;ng Việt Nam cũng t&iacute;ch cực đ&oacute;n nhận v&agrave; sử dụng c&aacute;c nền tảng mạng x&atilde; hội, với mục đ&iacute;ch tiếp cận c&aacute;c thương hiệu mới v&agrave; tham khảo đ&aacute;nh gi&aacute; trước khi mua h&agrave;ng. 71% số người Việt Nam được hỏi cho biết đ&atilde; từng mua sắm th&ocirc;ng qua nền tảng mạng x&atilde; hội, cao hơn đ&aacute;ng kể so với mức trung b&igrave;nh của khu vực l&agrave; 56%.</p>\r\n\r\n<p>Khảo s&aacute;t chỉ r&otilde;, c&ugrave;ng với sự phổ biến của c&aacute;c nền tảng&nbsp;<a href=\"https://www.qdnd.vn/tag/thuong-mai-dien-tu-118.html\">thương mại điện tử</a>, Việt Nam đang c&oacute; tỷ lệ mua sắm trực tuyến cao nhất trong khu vực (67% qua điện thoại di động v&agrave; 44% qua m&aacute;y t&iacute;nh c&aacute; nh&acirc;n), mặc d&ugrave; việc mua sắm trực tiếp tại cửa h&agrave;ng vẫn đang ở mức cao (63%).</p>\r\n\r\n<p>Người ti&ecirc;u d&ugrave;ng Việt Nam đang ng&agrave;y c&agrave;ng ưu ti&ecirc;n t&iacute;nh bền vững trong th&oacute;i quen ti&ecirc;u d&ugrave;ng khi c&oacute; 94% người được hỏi cho biết đ&atilde; trải qua những t&aacute;c động ti&ecirc;u cực của biến đổi kh&iacute; hậu trong cuộc sống hằng ng&agrave;y (tỷ lệ n&agrave;y ở khu vực l&agrave; 88%). Đ&aacute;ng ch&uacute; &yacute;, 74% người ti&ecirc;u d&ugrave;ng Việt Nam b&agrave;y tỏ sẵn s&agrave;ng chi trả cao hơn 20% so với mức gi&aacute; trung b&igrave;nh cho một sản phẩm được l&agrave;m từ vật liệu t&aacute;i chế/bền vững v&agrave; c&oacute; đến 85% sẽ c&acirc;n nhắc việc mua xe hybrid (xe lai) hoặc xe điện trong 3 năm tới.</p>', 1, 103, 7, '2024-11-07 05:59:19', '2024-11-11 11:41:29'),
(4, 'Người tiêu dùng Việt Nam quan tâm hơn đến cách chi tiêu 1', 'blogs/9lVXV0rXAlhYHtfJt8KfbWTVvXHVzotA7SShgWVo.jpg', '<h1>Người ti&ecirc;u d&ugrave;ng Việt Nam quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u</h1>\r\n\r\n<h2>Ng&agrave;y 11-11, C&ocirc;ng ty kiểm to&aacute;n PricewaterhouseCoopers (PwC) Việt Nam ch&iacute;nh thức ra mắt Khảo s&aacute;t Người ti&ecirc;u d&ugrave;ng 2024 - B&aacute;o c&aacute;o tại Việt Nam, trong đ&oacute; cho biết, người ti&ecirc;u d&ugrave;ng Việt Nam quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u trong thời kỳ kinh tế biến động.</h2>\r\n\r\n<p>Trong khi nền kinh tế khu vực ch&acirc;u &Aacute;-Th&aacute;i B&igrave;nh Dương cho thấy dấu hiệu phục hồi th&igrave; lạm ph&aacute;t dai dẳng vẫn l&agrave; mối lo ngại lớn khiến&nbsp;<a href=\"https://www.qdnd.vn/tag/nguoi-tieu-dung-1237.html\">người ti&ecirc;u d&ugrave;ng</a>&nbsp;trở n&ecirc;n quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u của m&igrave;nh.</p>\r\n\r\n<p>Cuộc khảo s&aacute;t thăm d&ograve; &yacute; kiến của hơn 7.000 người ti&ecirc;u d&ugrave;ng trong khu vực, trong đ&oacute; c&oacute; 515 người đến từ Việt Nam, cho thấy lạm ph&aacute;t l&agrave; rủi ro h&agrave;ng đầu đối với đại đa số người ti&ecirc;u d&ugrave;ng Việt trong 12 th&aacute;ng tới. Do đ&oacute;, 63% người ti&ecirc;u d&ugrave;ng Việt Nam dự kiến sẽ gia tăng chi ti&ecirc;u cho mặt h&agrave;ng nhu yếu phẩm, tiếp theo l&agrave; quần &aacute;o (52%) v&agrave; c&aacute;c sản phẩm chăm s&oacute;c sức khỏe (48%). Người ti&ecirc;u d&ugrave;ng chỉ sẵn s&agrave;ng gắn b&oacute; với những thương hiệu m&agrave; họ thực sự tin tưởng. &ldquo;Do đ&oacute;, c&aacute;c doanh nghiệp cần biết c&aacute;ch x&acirc;y dựng niềm tin tr&ecirc;n mọi phương diện v&agrave; h&igrave;nh th&agrave;nh c&aacute;c mối li&ecirc;n kết bền vững với người ti&ecirc;u d&ugrave;ng&rdquo;, khảo s&aacute;t nhấn mạnh.</p>\r\n\r\n<table align=\"center\" border=\"0\" id=\"08a351c5-51fb-4565-b52d-887cbd842af8\">\r\n	<tbody>\r\n		<tr>\r\n			<td><img alt=\"Người tiêu dùng Việt Nam quan tâm hơn đến cách chi tiêu\" src=\"https://file3.qdnd.vn/data/images/0/2024/11/11/upload_2201/sieu%20thi%201.jpg?dpi=150&amp;quality=100&amp;w=870\" /></td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<h2>Người ti&ecirc;u d&ugrave;ng Việt Nam ng&agrave;y c&agrave;ng quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u của m&igrave;nh. Ảnh: kinhtedothi.vn</h2>\r\n			</td>\r\n		</tr>\r\n	</tbody>\r\n</table>\r\n\r\n<p>B&ecirc;n cạnh đ&oacute;, người ti&ecirc;u d&ugrave;ng Việt Nam cũng t&iacute;ch cực đ&oacute;n nhận v&agrave; sử dụng c&aacute;c nền tảng mạng x&atilde; hội, với mục đ&iacute;ch tiếp cận c&aacute;c thương hiệu mới v&agrave; tham khảo đ&aacute;nh gi&aacute; trước khi mua h&agrave;ng. 71% số người Việt Nam được hỏi cho biết đ&atilde; từng mua sắm th&ocirc;ng qua nền tảng mạng x&atilde; hội, cao hơn đ&aacute;ng kể so với mức trung b&igrave;nh của khu vực l&agrave; 56%.</p>\r\n\r\n<p>Khảo s&aacute;t chỉ r&otilde;, c&ugrave;ng với sự phổ biến của c&aacute;c nền tảng&nbsp;<a href=\"https://www.qdnd.vn/tag/thuong-mai-dien-tu-118.html\">thương mại điện tử</a>, Việt Nam đang c&oacute; tỷ lệ mua sắm trực tuyến cao nhất trong khu vực (67% qua điện thoại di động v&agrave; 44% qua m&aacute;y t&iacute;nh c&aacute; nh&acirc;n), mặc d&ugrave; việc mua sắm trực tiếp tại cửa h&agrave;ng vẫn đang ở mức cao (63%).</p>\r\n\r\n<p>Người ti&ecirc;u d&ugrave;ng Việt Nam đang ng&agrave;y c&agrave;ng ưu ti&ecirc;n t&iacute;nh bền vững trong th&oacute;i quen ti&ecirc;u d&ugrave;ng khi c&oacute; 94% người được hỏi cho biết đ&atilde; trải qua những t&aacute;c động ti&ecirc;u cực của biến đổi kh&iacute; hậu trong cuộc sống hằng ng&agrave;y (tỷ lệ n&agrave;y ở khu vực l&agrave; 88%). Đ&aacute;ng ch&uacute; &yacute;, 74% người ti&ecirc;u d&ugrave;ng Việt Nam b&agrave;y tỏ sẵn s&agrave;ng chi trả cao hơn 20% so với mức gi&aacute; trung b&igrave;nh cho một sản phẩm được l&agrave;m từ vật liệu t&aacute;i chế/bền vững v&agrave; c&oacute; đến 85% sẽ c&acirc;n nhắc việc mua xe hybrid (xe lai) hoặc xe điện trong 3 năm tới.</p>', 1, 402, 5, '2024-11-07 05:59:19', '2024-11-11 11:40:08'),
(5, 'Người tiêu dùng Việt Nam quan tâm hơn đến cách chi tiêu', 'blogs/UC4JGH6cI3djilTrFmmWsFeoCO95mL35cJNl1BhN.jpg', '<h1>Người ti&ecirc;u d&ugrave;ng Việt Nam quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u</h1>\r\n\r\n<h2>Ng&agrave;y 11-11, C&ocirc;ng ty kiểm to&aacute;n PricewaterhouseCoopers (PwC) Việt Nam ch&iacute;nh thức ra mắt Khảo s&aacute;t Người ti&ecirc;u d&ugrave;ng 2024 - B&aacute;o c&aacute;o tại Việt Nam, trong đ&oacute; cho biết, người ti&ecirc;u d&ugrave;ng Việt Nam quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u trong thời kỳ kinh tế biến động.</h2>\r\n\r\n<p>Trong khi nền kinh tế khu vực ch&acirc;u &Aacute;-Th&aacute;i B&igrave;nh Dương cho thấy dấu hiệu phục hồi th&igrave; lạm ph&aacute;t dai dẳng vẫn l&agrave; mối lo ngại lớn khiến&nbsp;<a href=\"https://www.qdnd.vn/tag/nguoi-tieu-dung-1237.html\">người ti&ecirc;u d&ugrave;ng</a>&nbsp;trở n&ecirc;n quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u của m&igrave;nh.</p>\r\n\r\n<p>Cuộc khảo s&aacute;t thăm d&ograve; &yacute; kiến của hơn 7.000 người ti&ecirc;u d&ugrave;ng trong khu vực, trong đ&oacute; c&oacute; 515 người đến từ Việt Nam, cho thấy lạm ph&aacute;t l&agrave; rủi ro h&agrave;ng đầu đối với đại đa số người ti&ecirc;u d&ugrave;ng Việt trong 12 th&aacute;ng tới. Do đ&oacute;, 63% người ti&ecirc;u d&ugrave;ng Việt Nam dự kiến sẽ gia tăng chi ti&ecirc;u cho mặt h&agrave;ng nhu yếu phẩm, tiếp theo l&agrave; quần &aacute;o (52%) v&agrave; c&aacute;c sản phẩm chăm s&oacute;c sức khỏe (48%). Người ti&ecirc;u d&ugrave;ng chỉ sẵn s&agrave;ng gắn b&oacute; với những thương hiệu m&agrave; họ thực sự tin tưởng. &ldquo;Do đ&oacute;, c&aacute;c doanh nghiệp cần biết c&aacute;ch x&acirc;y dựng niềm tin tr&ecirc;n mọi phương diện v&agrave; h&igrave;nh th&agrave;nh c&aacute;c mối li&ecirc;n kết bền vững với người ti&ecirc;u d&ugrave;ng&rdquo;, khảo s&aacute;t nhấn mạnh.</p>\r\n\r\n<table align=\"center\" border=\"0\" id=\"08a351c5-51fb-4565-b52d-887cbd842af8\">\r\n	<tbody>\r\n		<tr>\r\n			<td><img alt=\"Người tiêu dùng Việt Nam quan tâm hơn đến cách chi tiêu\" src=\"https://file3.qdnd.vn/data/images/0/2024/11/11/upload_2201/sieu%20thi%201.jpg?dpi=150&amp;quality=100&amp;w=870\" /></td>\r\n		</tr>\r\n		<tr>\r\n			<td>\r\n			<h2>Người ti&ecirc;u d&ugrave;ng Việt Nam ng&agrave;y c&agrave;ng quan t&acirc;m hơn đến c&aacute;ch chi ti&ecirc;u của m&igrave;nh. Ảnh: kinhtedothi.vn</h2>\r\n			</td>\r\n		</tr>\r\n	</tbody>\r\n</table>\r\n\r\n<p>B&ecirc;n cạnh đ&oacute;, người ti&ecirc;u d&ugrave;ng Việt Nam cũng t&iacute;ch cực đ&oacute;n nhận v&agrave; sử dụng c&aacute;c nền tảng mạng x&atilde; hội, với mục đ&iacute;ch tiếp cận c&aacute;c thương hiệu mới v&agrave; tham khảo đ&aacute;nh gi&aacute; trước khi mua h&agrave;ng. 71% số người Việt Nam được hỏi cho biết đ&atilde; từng mua sắm th&ocirc;ng qua nền tảng mạng x&atilde; hội, cao hơn đ&aacute;ng kể so với mức trung b&igrave;nh của khu vực l&agrave; 56%.</p>\r\n\r\n<p>Khảo s&aacute;t chỉ r&otilde;, c&ugrave;ng với sự phổ biến của c&aacute;c nền tảng&nbsp;<a href=\"https://www.qdnd.vn/tag/thuong-mai-dien-tu-118.html\">thương mại điện tử</a>, Việt Nam đang c&oacute; tỷ lệ mua sắm trực tuyến cao nhất trong khu vực (67% qua điện thoại di động v&agrave; 44% qua m&aacute;y t&iacute;nh c&aacute; nh&acirc;n), mặc d&ugrave; việc mua sắm trực tiếp tại cửa h&agrave;ng vẫn đang ở mức cao (63%).</p>\r\n\r\n<p>Người ti&ecirc;u d&ugrave;ng Việt Nam đang ng&agrave;y c&agrave;ng ưu ti&ecirc;n t&iacute;nh bền vững trong th&oacute;i quen ti&ecirc;u d&ugrave;ng khi c&oacute; 94% người được hỏi cho biết đ&atilde; trải qua những t&aacute;c động ti&ecirc;u cực của biến đổi kh&iacute; hậu trong cuộc sống hằng ng&agrave;y (tỷ lệ n&agrave;y ở khu vực l&agrave; 88%). Đ&aacute;ng ch&uacute; &yacute;, 74% người ti&ecirc;u d&ugrave;ng Việt Nam b&agrave;y tỏ sẵn s&agrave;ng chi trả cao hơn 20% so với mức gi&aacute; trung b&igrave;nh cho một sản phẩm được l&agrave;m từ vật liệu t&aacute;i chế/bền vững v&agrave; c&oacute; đến 85% sẽ c&acirc;n nhắc việc mua xe hybrid (xe lai) hoặc xe điện trong 3 năm tới.</p>', 1, 765, 5, '2024-11-07 05:59:19', '2024-11-12 07:41:11');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Áo nữ', 1, '2024-11-07 05:57:49', '2024-11-12 06:34:13'),
(2, 'Áo sơ mi', 1, '2024-11-07 05:57:49', '2024-11-12 06:34:13'),
(3, 'Quần jeans', 1, '2024-11-07 05:57:49', '2024-11-12 06:34:13'),
(4, 'Đầm / Váy', 1, '2024-11-07 05:57:49', '2024-11-12 06:34:13'),
(5, 'Áo nam', 1, '2024-11-07 05:57:49', '2024-11-12 06:34:42');

-- --------------------------------------------------------

--
-- Table structure for table `colors`
--

CREATE TABLE `colors` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hex_code` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `colors`
--

INSERT INTO `colors` (`id`, `name`, `hex_code`, `created_at`, `updated_at`) VALUES
(1, 'Xanh Lá Nhạt', '#a6d551', '2024-11-07 05:57:57', '2024-11-11 11:06:13'),
(2, 'Xanh Biển Sáng', '#23acdd', '2024-11-07 05:57:57', '2024-11-11 11:06:03'),
(3, 'Nâu Đất', '#ab680d', '2024-11-07 05:57:57', '2024-11-11 11:05:36'),
(4, 'Vàng Chanh', '#cdd924', '2024-11-07 05:57:57', '2024-11-11 11:05:26'),
(5, 'Xanh Xám', '#5c7093', '2024-11-07 05:57:57', '2024-11-11 11:05:15');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `user_id`, `product_id`, `content`, `rating`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 10, 2, 'Reiciendis odio fuga vero temporibus corporis voluptatem.', 0, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(2, 5, 4, 'Nisi ut recusandae natus pariatur adipisci ipsa ex.', 3, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(3, 4, 7, 'Veniam voluptas rem sit eos voluptatem.', 0, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(4, 10, 4, 'Aut qui voluptatem dolorum voluptatem sed repellendus illum.', 0, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(5, 7, 2, 'Ea autem sapiente fugit unde dignissimos id laudantium et.', 6, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(6, 5, 10, 'Sunt omnis eaque voluptas est fugit qui dicta.', 0, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(7, 9, 5, 'Et nihil consequatur sequi accusantium.', 2, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(8, 3, 4, 'Consequatur qui quidem sint expedita maiores temporibus.', 0, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(9, 3, 6, 'Atque est molestiae dolorum officiis facere ut.', 0, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(10, 2, 8, 'Ratione voluptas fugiat soluta incidunt quidem qui.', 4, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(11, 5, 5, 'Hic deleniti consequuntur vitae corrupti.', 0, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(12, 10, 5, 'Voluptates qui inventore corrupti ullam et aut qui.', 0, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(13, 2, 3, 'Praesentium deserunt amet debitis tenetur veritatis temporibus labore vel.', 3, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(14, 8, 8, 'Voluptate rem aspernatur neque quisquam sequi repellendus.', 0, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(15, 10, 2, 'Nostrum quas nemo temporibus unde nam enim libero.', 0, 1, '2024-11-07 06:00:07', '2024-11-07 06:00:07'),
(16, 1, 9, 'ban ngu lười', 5, 1, '2024-11-11 09:58:16', '2024-11-11 09:58:16'),
(20, 14, 3, 'Bình luận test', 5, 1, '2024-11-12 07:42:31', '2024-11-12 07:42:31');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2024_08_20_133909_create_categories_table', 1),
(6, '2024_08_21_052229_create_products_table', 1),
(7, '2024_08_21_072650_create_colors_table', 1),
(8, '2024_08_21_072704_create_sizes_table', 1),
(9, '2024_08_21_123752_create_product_galleries_table', 1),
(10, '2024_08_21_123818_create_product_variants_table', 1),
(11, '2024_08_24_011302_create_banners_table', 1),
(12, '2024_11_02_170313_create_vouchers_table', 1),
(13, '2024_11_02_172059_create_blogs_table', 1),
(14, '2024_11_02_172146_create_comments_table', 1),
(15, '2024_09_30_100149_create_bills_table', 2),
(16, '2024_09_30_104119_create_bill_details_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sku` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `img_thumb` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `price_min` decimal(10,2) NOT NULL DEFAULT '0.00',
  `price_max` decimal(10,2) NOT NULL DEFAULT '0.00',
  `category_id` bigint UNSIGNED NOT NULL,
  `view` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `sku`, `img_thumb`, `description`, `price_min`, `price_max`, `category_id`, `view`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Áo khoác bomber nam thời trang', 'ao-khoac-bomber-nam-thoi-trang', 'PROD-8135', 'products/u790mXxOaDSVqFTn8lrX69HDwqvsBtHQeoERdRTV.webp', '<p><strong>C&aacute;ch để viết Content b&aacute;n quần &aacute;o hay, ấn tượng</strong></p>\r\n\r\n<p><img alt=\"Cách để viết Content bán quần áo hay, ấn tượng\" src=\"https://upos.vn/uploads/files/files/2312/Cach-de-viet-content-ban-quan-ao-hay-an-tuong.jpg\" /></p>\r\n\r\n<p>Trong lĩnh vực b&aacute;n h&agrave;ng online quần &aacute;o hiện nay, mạng x&atilde; hội l&agrave; k&ecirc;nh b&aacute;n h&agrave;ng kh&ocirc;ng thể thiếu của c&aacute;c chủ shop. Sự cạnh tranh kinh doanh trong lĩnh vực n&agrave;y cũng trở n&ecirc;n ng&agrave;y c&agrave;ng khốc liệt. Do đ&oacute;, để nhận được sự ch&uacute; &yacute; v&agrave; tương t&aacute;c, mua h&agrave;ng của kh&aacute;ch, bạn cần phải trở n&ecirc;n ấn tượng. Người b&aacute;n cần học c&aacute;ch thuyết phục kh&aacute;ch h&agrave;ng qua lời quảng c&aacute;o, h&igrave;nh ảnh quảng c&aacute;o hiệu quả.</p>\r\n\r\n<p>Bạn c&oacute; 3 gi&acirc;y để g&acirc;y ấn tượng đầu ti&ecirc;n để kh&aacute;ch h&agrave;ng dừng lại xem sơ b&agrave;i viết của bạn. Bạn cần nắm được những cốt l&otilde;i khi viết content b&aacute;n quần &aacute;o hay.</p>\r\n\r\n<p><a name=\"những-yếu-tố-cốt-lõi-để-viết-content-bán-quần-áo-dễ-dàng\"></a></p>\r\n\r\n<h2><strong>Những yếu tố cốt l&otilde;i để viết content b&aacute;n quần &aacute;o dễ d&agrave;ng</strong></h2>\r\n\r\n<p><img alt=\"Những yếu tố quan trọng khi viết content bán quần áo\" src=\"https://upos.vn/uploads/files/files/2312/Nhung-yeu-to-quan-trong-khi-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Để tạo được ấn tượng cho kh&aacute;ch h&agrave;ng ngay từ &aacute;nh mắt đầu ti&ecirc;n th&igrave; ti&ecirc;u đề ch&iacute;nh của bạn phải thu h&uacute;t, mới lạ. D&ugrave; nội dung b&agrave;i viết bạn c&oacute; hay như thế n&agrave;o nhưng khi đọc ti&ecirc;u đề ch&iacute;nh xong kh&aacute;ch h&agrave;ng lướt qua v&agrave; kh&ocirc;ng click v&agrave;o b&agrave;i quảng c&aacute;o th&igrave; coi như bạn thất bại.</p>\r\n\r\n<p>Khi m&agrave; ti&ecirc;u đề của bạn hay, hấp dẫn th&igrave; kh&aacute;ch h&agrave;ng sẽ click v&agrave;o b&agrave;i quảng c&aacute;o của bạn. Chỉ như vậy th&ocirc;i th&igrave; coi như bạn đ&atilde; th&agrave;nh c&ocirc;ng 50%, 50% c&ograve;n lại th&igrave; phải xem v&agrave;o nội dung b&agrave;i quảng c&aacute;o như thế n&agrave;o.</p>\r\n\r\n<p>Ng&ocirc;n ngữ trong nội dung b&agrave;i quảng c&aacute;o cần ngắn gọn, s&uacute;c t&iacute;ch, trực chỉ thẳng vấn đề, kh&ocirc;ng l&ograve;ng v&ograve;ng, rườm r&agrave;, d&agrave;i d&ograve;ng. Nhưng ngắn gọn kh&ocirc;ng phải l&agrave; kh&ocirc; khan m&agrave; cần d&ugrave;ng từ ngữ một c&aacute;ch kh&eacute;o l&eacute;o, sinh động để gi&uacute;p người đọc nắm bắt nhanh những g&igrave; bạn đang quảng c&aacute;o, những g&igrave; kh&aacute;ch h&agrave;ng đạt được khi d&ugrave;ng sản phẩm&hellip;đ&oacute; mới l&agrave; c&aacute;ch viết quảng c&aacute;o hiệu quả</p>\r\n\r\n<p>Nội dung b&agrave;i viết cần ghi chất liệu sản phẩm ra sao, m&agrave;u sắc v&agrave; mẫu m&atilde; thế n&agrave;o, kh&aacute;ch h&agrave;ng sẽ nhận được g&igrave; khi mua h&agrave;ng tại shop. Đồng thời, gợi l&ecirc;n những li&ecirc;n tưởng mặc đẹp sau khi d&ugrave;ng sản phẩm để th&ocirc;i th&uacute;c kh&aacute;ch mua h&agrave;ng. B&ecirc;n cạnh đ&oacute; l&agrave; ch&iacute;nh s&aacute;ch, cam kết của cửa h&agrave;ng như thế n&agrave;o.</p>\r\n\r\n<p><strong>&gt;&gt; Đọc th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/khung-gio-dang-bai-ban-hang-online-tren-facebook-tot-nhat.html\">Khung giờ đăng b&agrave;i b&aacute;n h&agrave;ng online tr&ecirc;n Facebook tốt nhất</a></strong></p>\r\n\r\n<p><a name=\"công-thức-viết-content-bán-quần-áo-hay\"></a></p>\r\n\r\n<h2><strong>C&ocirc;ng thức viết content b&aacute;n quần &aacute;o hay</strong></h2>\r\n\r\n<p><img alt=\"Công thức viết content bán quần áo hay\" src=\"https://upos.vn/uploads/files/files/2312/cong-thuc-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Khi đăng content b&aacute;n quần &aacute;o, ch&uacute; &yacute; một số điểm sau để nội dung của bạn trở n&ecirc;n thu h&uacute;t v&agrave; dễ đọc hơn:</p>\r\n\r\n<ul>\r\n	<li>D&ugrave;ng gạch ngang ph&acirc;n t&aacute;ch từng phần.</li>\r\n	<li>Mỗi phần cần c&oacute; th&ecirc;m ti&ecirc;u đề con.</li>\r\n	<li>VIẾT HOA từ muốn l&agrave;m nổi bật.</li>\r\n	<li>Đăng chỉ m&igrave;nh t&ocirc;i để kiểm duyệt sau đ&oacute; mới chuyển sang chế độ Public</li>\r\n	<li>Ch&egrave;n icon: v&aacute;y, &aacute;o, son, m&ocirc;i, phụ kiện ảnh hưởng đến thời trang, trẻ em, ph&aacute;i đẹp&hellip;</li>\r\n	<li>Sử dụng hashtags như: #quanaogiare, #quanaochatluong&hellip;</li>\r\n	<li>Li&ecirc;n tục nhắc đến con số để g&acirc;y ấn tượng cho người mua h&agrave;ng.</li>\r\n	<li>Tuyệt đối kh&ocirc;ng dẫn đường link đến youtube, site c&aacute; nh&acirc;n bởi FB kh&ocirc;ng th&iacute;ch l&ocirc;i k&eacute;o người sử dụng ra nền tảng kh&aacute;c.</li>\r\n	<li>Nếu như muốn ch&egrave;n đường link th&igrave; để dưới phần b&igrave;nh luận v&agrave;o b&aacute;o với người mua h&agrave;ng coi tại ph&acirc;̀n b&igrave;nh luận.</li>\r\n	<li>Facebook ưu ti&ecirc;n clip, do đ&oacute;, khi b&aacute;n quần &aacute;o ch&uacute; trọng sản xuất clip để thu h&uacute;t kh&aacute;ch h&agrave;ng</li>\r\n</ul>\r\n\r\n<p><strong>&gt;&gt; Đọc tiếp:&nbsp;<a href=\"https://upos.vn/vn/details/thac-mac-kinh-doanh-ban-hang-online-de-hay-kho.html\">Thắc mắc kinh doanh: B&aacute;n h&agrave;ng online dễ hay kh&oacute;?</a></strong></p>\r\n\r\n<p><a name=\"những-lưu-ý-khi-viết-content-bán-quần-áo-hiệu-quả\"></a></p>\r\n\r\n<h2><strong>Những lưu &yacute; khi viết content b&aacute;n quần &aacute;o hiệu quả</strong></h2>\r\n\r\n<p>1. Những &yacute; tưởng th&uacute; vị v&agrave; cần thiết: &Yacute; tưởng l&agrave; tr&aacute;i tim của c&aacute;c t&aacute;c phẩm &ndash; những g&igrave; m&agrave; bạn chọn để viết ảnh hưởng rất nhiều đến một b&agrave;i viết hay.</p>\r\n\r\n<p>2. Thực tế v&agrave; logic: Viết g&igrave; cũng được nhưng để thu h&uacute;t người đọc tốt th&igrave; đừng xa rời thực tế, viết dễ hiểu nhưng c&oacute; logic để người đọc cảm được nội dung v&agrave; tin tưởng ch&uacute;ng.</p>\r\n\r\n<p>3. Sắp xếp hợp l&yacute; v&agrave; hiệu quả: Thứ tự của c&aacute;c &yacute; tưởng v&agrave; c&aacute;ch bạn chuyển từ &yacute; tưởng n&agrave;y sang &yacute; tưởng kh&aacute;c một c&aacute;ch hợp l&yacute; để truyền đặt cho người đọc.</p>\r\n\r\n<p>4. Văn phong hợp l&yacute;: văn phong của bạn l&agrave; g&igrave;? l&agrave; nghi&ecirc;m t&uacute;c hay h&agrave;i hước? Th&acirc;n thiện v&agrave; kiểu c&aacute;ch? Van phong l&agrave; sự thể hiện t&iacute;nh c&aacute;ch của người viết th&ocirc;ng qua lối h&agrave;nh văn của bạn v&agrave; điều n&agrave;y cực kỳ quan trọng.</p>\r\n\r\n<p>5. C&acirc;u từ được lựa chọn cụ thể v&agrave; dễ hiểu: T&ugrave;y v&agrave;o nội dung của bạn như thế n&agrave;o để chọn c&acirc;u từ cho ph&ugrave; hợp v&agrave; l&agrave;m người đọc dễ hiểu nhất c&oacute; thể. C&acirc;u từ c&agrave;ng tr&ocirc;i chảy mượt m&agrave; th&igrave; người đọc c&agrave;ng dễ hiểu v&agrave; thu h&uacute;t.</p>\r\n\r\n<p>6. C&aacute;c quy ước viết ch&iacute;nh x&aacute;c: Xem lại c&aacute;ch sử dụng dấu c&acirc;u, ch&iacute;nh tả, ngữ ph&aacute;p v&agrave; những yếu tố kh&aacute;c l&agrave;m cho văn bản nhất qu&aacute;n v&agrave; dễ đọc.</p>\r\n\r\n<p>7. Đối tượng ph&ugrave; hợp: B&agrave;i viết c&oacute; hay đến mấy m&agrave; sai đối tượng mục ti&ecirc;u th&igrave; cũng trở n&ecirc;n v&ocirc; nghĩa. Sẽ c&oacute; người thấy b&agrave;i viết của bạn hay v&agrave; cho rằng n&oacute; ph&ugrave; hợp những cũng c&oacute; người kh&ocirc;ng. N&ecirc;n đ&acirc;y cũng l&agrave; y&ecirc;u tố cần bạn ch&uacute; trọng.</p>\r\n\r\n<p><strong>&gt;&gt; T&igrave;m hiểu th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/cach-dang-bai-ban-hang-tren-facebook-thanh-cong-2021-p1.html\">C&aacute;ch đăng b&agrave;i b&aacute;n h&agrave;ng tr&ecirc;n facebook th&agrave;nh c&ocirc;ng 2021 (P.1)</a></strong></p>', 32000.00, 500000.00, 5, 130, 1, '2024-11-07 05:59:37', '2024-11-11 11:33:05'),
(2, 'Áo polo nam thể thao', 'ao-polo-nam-the-thao', 'PROD-9268', 'products/3V6Nit8kxb11UQY3X4qz7hPin9WZC2qulm8hxG15.webp', '<p><strong>C&aacute;ch để viết Content b&aacute;n quần &aacute;o hay, ấn tượng</strong></p>\r\n\r\n<p><img alt=\"Cách để viết Content bán quần áo hay, ấn tượng\" src=\"https://upos.vn/uploads/files/files/2312/Cach-de-viet-content-ban-quan-ao-hay-an-tuong.jpg\" /></p>\r\n\r\n<p>Trong lĩnh vực b&aacute;n h&agrave;ng online quần &aacute;o hiện nay, mạng x&atilde; hội l&agrave; k&ecirc;nh b&aacute;n h&agrave;ng kh&ocirc;ng thể thiếu của c&aacute;c chủ shop. Sự cạnh tranh kinh doanh trong lĩnh vực n&agrave;y cũng trở n&ecirc;n ng&agrave;y c&agrave;ng khốc liệt. Do đ&oacute;, để nhận được sự ch&uacute; &yacute; v&agrave; tương t&aacute;c, mua h&agrave;ng của kh&aacute;ch, bạn cần phải trở n&ecirc;n ấn tượng. Người b&aacute;n cần học c&aacute;ch thuyết phục kh&aacute;ch h&agrave;ng qua lời quảng c&aacute;o, h&igrave;nh ảnh quảng c&aacute;o hiệu quả.</p>\r\n\r\n<p>Bạn c&oacute; 3 gi&acirc;y để g&acirc;y ấn tượng đầu ti&ecirc;n để kh&aacute;ch h&agrave;ng dừng lại xem sơ b&agrave;i viết của bạn. Bạn cần nắm được những cốt l&otilde;i khi viết content b&aacute;n quần &aacute;o hay.</p>\r\n\r\n<p><a name=\"những-yếu-tố-cốt-lõi-để-viết-content-bán-quần-áo-dễ-dàng\"></a></p>\r\n\r\n<h2><strong>Những yếu tố cốt l&otilde;i để viết content b&aacute;n quần &aacute;o dễ d&agrave;ng</strong></h2>\r\n\r\n<p><img alt=\"Những yếu tố quan trọng khi viết content bán quần áo\" src=\"https://upos.vn/uploads/files/files/2312/Nhung-yeu-to-quan-trong-khi-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Để tạo được ấn tượng cho kh&aacute;ch h&agrave;ng ngay từ &aacute;nh mắt đầu ti&ecirc;n th&igrave; ti&ecirc;u đề ch&iacute;nh của bạn phải thu h&uacute;t, mới lạ. D&ugrave; nội dung b&agrave;i viết bạn c&oacute; hay như thế n&agrave;o nhưng khi đọc ti&ecirc;u đề ch&iacute;nh xong kh&aacute;ch h&agrave;ng lướt qua v&agrave; kh&ocirc;ng click v&agrave;o b&agrave;i quảng c&aacute;o th&igrave; coi như bạn thất bại.</p>\r\n\r\n<p>Khi m&agrave; ti&ecirc;u đề của bạn hay, hấp dẫn th&igrave; kh&aacute;ch h&agrave;ng sẽ click v&agrave;o b&agrave;i quảng c&aacute;o của bạn. Chỉ như vậy th&ocirc;i th&igrave; coi như bạn đ&atilde; th&agrave;nh c&ocirc;ng 50%, 50% c&ograve;n lại th&igrave; phải xem v&agrave;o nội dung b&agrave;i quảng c&aacute;o như thế n&agrave;o.</p>\r\n\r\n<p>Ng&ocirc;n ngữ trong nội dung b&agrave;i quảng c&aacute;o cần ngắn gọn, s&uacute;c t&iacute;ch, trực chỉ thẳng vấn đề, kh&ocirc;ng l&ograve;ng v&ograve;ng, rườm r&agrave;, d&agrave;i d&ograve;ng. Nhưng ngắn gọn kh&ocirc;ng phải l&agrave; kh&ocirc; khan m&agrave; cần d&ugrave;ng từ ngữ một c&aacute;ch kh&eacute;o l&eacute;o, sinh động để gi&uacute;p người đọc nắm bắt nhanh những g&igrave; bạn đang quảng c&aacute;o, những g&igrave; kh&aacute;ch h&agrave;ng đạt được khi d&ugrave;ng sản phẩm&hellip;đ&oacute; mới l&agrave; c&aacute;ch viết quảng c&aacute;o hiệu quả</p>\r\n\r\n<p>Nội dung b&agrave;i viết cần ghi chất liệu sản phẩm ra sao, m&agrave;u sắc v&agrave; mẫu m&atilde; thế n&agrave;o, kh&aacute;ch h&agrave;ng sẽ nhận được g&igrave; khi mua h&agrave;ng tại shop. Đồng thời, gợi l&ecirc;n những li&ecirc;n tưởng mặc đẹp sau khi d&ugrave;ng sản phẩm để th&ocirc;i th&uacute;c kh&aacute;ch mua h&agrave;ng. B&ecirc;n cạnh đ&oacute; l&agrave; ch&iacute;nh s&aacute;ch, cam kết của cửa h&agrave;ng như thế n&agrave;o.</p>\r\n\r\n<p><strong>&gt;&gt; Đọc th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/khung-gio-dang-bai-ban-hang-online-tren-facebook-tot-nhat.html\">Khung giờ đăng b&agrave;i b&aacute;n h&agrave;ng online tr&ecirc;n Facebook tốt nhất</a></strong></p>\r\n\r\n<p><a name=\"công-thức-viết-content-bán-quần-áo-hay\"></a></p>\r\n\r\n<h2><strong>C&ocirc;ng thức viết content b&aacute;n quần &aacute;o hay</strong></h2>\r\n\r\n<p><img alt=\"Công thức viết content bán quần áo hay\" src=\"https://upos.vn/uploads/files/files/2312/cong-thuc-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Khi đăng content b&aacute;n quần &aacute;o, ch&uacute; &yacute; một số điểm sau để nội dung của bạn trở n&ecirc;n thu h&uacute;t v&agrave; dễ đọc hơn:</p>\r\n\r\n<ul>\r\n	<li>D&ugrave;ng gạch ngang ph&acirc;n t&aacute;ch từng phần.</li>\r\n	<li>Mỗi phần cần c&oacute; th&ecirc;m ti&ecirc;u đề con.</li>\r\n	<li>VIẾT HOA từ muốn l&agrave;m nổi bật.</li>\r\n	<li>Đăng chỉ m&igrave;nh t&ocirc;i để kiểm duyệt sau đ&oacute; mới chuyển sang chế độ Public</li>\r\n	<li>Ch&egrave;n icon: v&aacute;y, &aacute;o, son, m&ocirc;i, phụ kiện ảnh hưởng đến thời trang, trẻ em, ph&aacute;i đẹp&hellip;</li>\r\n	<li>Sử dụng hashtags như: #quanaogiare, #quanaochatluong&hellip;</li>\r\n	<li>Li&ecirc;n tục nhắc đến con số để g&acirc;y ấn tượng cho người mua h&agrave;ng.</li>\r\n	<li>Tuyệt đối kh&ocirc;ng dẫn đường link đến youtube, site c&aacute; nh&acirc;n bởi FB kh&ocirc;ng th&iacute;ch l&ocirc;i k&eacute;o người sử dụng ra nền tảng kh&aacute;c.</li>\r\n	<li>Nếu như muốn ch&egrave;n đường link th&igrave; để dưới phần b&igrave;nh luận v&agrave;o b&aacute;o với người mua h&agrave;ng coi tại ph&acirc;̀n b&igrave;nh luận.</li>\r\n	<li>Facebook ưu ti&ecirc;n clip, do đ&oacute;, khi b&aacute;n quần &aacute;o ch&uacute; trọng sản xuất clip để thu h&uacute;t kh&aacute;ch h&agrave;ng</li>\r\n</ul>\r\n\r\n<p><strong>&gt;&gt; Đọc tiếp:&nbsp;<a href=\"https://upos.vn/vn/details/thac-mac-kinh-doanh-ban-hang-online-de-hay-kho.html\">Thắc mắc kinh doanh: B&aacute;n h&agrave;ng online dễ hay kh&oacute;?</a></strong></p>\r\n\r\n<p><a name=\"những-lưu-ý-khi-viết-content-bán-quần-áo-hiệu-quả\"></a></p>\r\n\r\n<h2><strong>Những lưu &yacute; khi viết content b&aacute;n quần &aacute;o hiệu quả</strong></h2>\r\n\r\n<p>1. Những &yacute; tưởng th&uacute; vị v&agrave; cần thiết: &Yacute; tưởng l&agrave; tr&aacute;i tim của c&aacute;c t&aacute;c phẩm &ndash; những g&igrave; m&agrave; bạn chọn để viết ảnh hưởng rất nhiều đến một b&agrave;i viết hay.</p>\r\n\r\n<p>2. Thực tế v&agrave; logic: Viết g&igrave; cũng được nhưng để thu h&uacute;t người đọc tốt th&igrave; đừng xa rời thực tế, viết dễ hiểu nhưng c&oacute; logic để người đọc cảm được nội dung v&agrave; tin tưởng ch&uacute;ng.</p>\r\n\r\n<p>3. Sắp xếp hợp l&yacute; v&agrave; hiệu quả: Thứ tự của c&aacute;c &yacute; tưởng v&agrave; c&aacute;ch bạn chuyển từ &yacute; tưởng n&agrave;y sang &yacute; tưởng kh&aacute;c một c&aacute;ch hợp l&yacute; để truyền đặt cho người đọc.</p>\r\n\r\n<p>4. Văn phong hợp l&yacute;: văn phong của bạn l&agrave; g&igrave;? l&agrave; nghi&ecirc;m t&uacute;c hay h&agrave;i hước? Th&acirc;n thiện v&agrave; kiểu c&aacute;ch? Van phong l&agrave; sự thể hiện t&iacute;nh c&aacute;ch của người viết th&ocirc;ng qua lối h&agrave;nh văn của bạn v&agrave; điều n&agrave;y cực kỳ quan trọng.</p>\r\n\r\n<p>5. C&acirc;u từ được lựa chọn cụ thể v&agrave; dễ hiểu: T&ugrave;y v&agrave;o nội dung của bạn như thế n&agrave;o để chọn c&acirc;u từ cho ph&ugrave; hợp v&agrave; l&agrave;m người đọc dễ hiểu nhất c&oacute; thể. C&acirc;u từ c&agrave;ng tr&ocirc;i chảy mượt m&agrave; th&igrave; người đọc c&agrave;ng dễ hiểu v&agrave; thu h&uacute;t.</p>\r\n\r\n<p>6. C&aacute;c quy ước viết ch&iacute;nh x&aacute;c: Xem lại c&aacute;ch sử dụng dấu c&acirc;u, ch&iacute;nh tả, ngữ ph&aacute;p v&agrave; những yếu tố kh&aacute;c l&agrave;m cho văn bản nhất qu&aacute;n v&agrave; dễ đọc.</p>\r\n\r\n<p>7. Đối tượng ph&ugrave; hợp: B&agrave;i viết c&oacute; hay đến mấy m&agrave; sai đối tượng mục ti&ecirc;u th&igrave; cũng trở n&ecirc;n v&ocirc; nghĩa. Sẽ c&oacute; người thấy b&agrave;i viết của bạn hay v&agrave; cho rằng n&oacute; ph&ugrave; hợp những cũng c&oacute; người kh&ocirc;ng. N&ecirc;n đ&acirc;y cũng l&agrave; y&ecirc;u tố cần bạn ch&uacute; trọng.</p>\r\n\r\n<p><strong>&gt;&gt; T&igrave;m hiểu th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/cach-dang-bai-ban-hang-tren-facebook-thanh-cong-2021-p1.html\">C&aacute;ch đăng b&agrave;i b&aacute;n h&agrave;ng tr&ecirc;n facebook th&agrave;nh c&ocirc;ng 2021 (P.1)</a></strong></p>', 410000.00, 450000.00, 5, 123, 1, '2024-11-07 05:59:37', '2024-11-11 11:32:04'),
(3, 'Áo tank top nữ mát mẻ', 'ao-tank-top-nu-mat-me', 'PROD-3623', 'products/x6ra5EnfvpjmiKVrTtGEtb0B2OtfscRmT3ddJfss.webp', '<p><strong>C&aacute;ch để viết Content b&aacute;n quần &aacute;o hay, ấn tượng</strong></p>\r\n\r\n<p><img alt=\"Cách để viết Content bán quần áo hay, ấn tượng\" src=\"https://upos.vn/uploads/files/files/2312/Cach-de-viet-content-ban-quan-ao-hay-an-tuong.jpg\" /></p>\r\n\r\n<p>Trong lĩnh vực b&aacute;n h&agrave;ng online quần &aacute;o hiện nay, mạng x&atilde; hội l&agrave; k&ecirc;nh b&aacute;n h&agrave;ng kh&ocirc;ng thể thiếu của c&aacute;c chủ shop. Sự cạnh tranh kinh doanh trong lĩnh vực n&agrave;y cũng trở n&ecirc;n ng&agrave;y c&agrave;ng khốc liệt. Do đ&oacute;, để nhận được sự ch&uacute; &yacute; v&agrave; tương t&aacute;c, mua h&agrave;ng của kh&aacute;ch, bạn cần phải trở n&ecirc;n ấn tượng. Người b&aacute;n cần học c&aacute;ch thuyết phục kh&aacute;ch h&agrave;ng qua lời quảng c&aacute;o, h&igrave;nh ảnh quảng c&aacute;o hiệu quả.</p>\r\n\r\n<p>Bạn c&oacute; 3 gi&acirc;y để g&acirc;y ấn tượng đầu ti&ecirc;n để kh&aacute;ch h&agrave;ng dừng lại xem sơ b&agrave;i viết của bạn. Bạn cần nắm được những cốt l&otilde;i khi viết content b&aacute;n quần &aacute;o hay.</p>\r\n\r\n<p><a name=\"những-yếu-tố-cốt-lõi-để-viết-content-bán-quần-áo-dễ-dàng\"></a></p>\r\n\r\n<h2><strong>Những yếu tố cốt l&otilde;i để viết content b&aacute;n quần &aacute;o dễ d&agrave;ng</strong></h2>\r\n\r\n<p><img alt=\"Những yếu tố quan trọng khi viết content bán quần áo\" src=\"https://upos.vn/uploads/files/files/2312/Nhung-yeu-to-quan-trong-khi-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Để tạo được ấn tượng cho kh&aacute;ch h&agrave;ng ngay từ &aacute;nh mắt đầu ti&ecirc;n th&igrave; ti&ecirc;u đề ch&iacute;nh của bạn phải thu h&uacute;t, mới lạ. D&ugrave; nội dung b&agrave;i viết bạn c&oacute; hay như thế n&agrave;o nhưng khi đọc ti&ecirc;u đề ch&iacute;nh xong kh&aacute;ch h&agrave;ng lướt qua v&agrave; kh&ocirc;ng click v&agrave;o b&agrave;i quảng c&aacute;o th&igrave; coi như bạn thất bại.</p>\r\n\r\n<p>Khi m&agrave; ti&ecirc;u đề của bạn hay, hấp dẫn th&igrave; kh&aacute;ch h&agrave;ng sẽ click v&agrave;o b&agrave;i quảng c&aacute;o của bạn. Chỉ như vậy th&ocirc;i th&igrave; coi như bạn đ&atilde; th&agrave;nh c&ocirc;ng 50%, 50% c&ograve;n lại th&igrave; phải xem v&agrave;o nội dung b&agrave;i quảng c&aacute;o như thế n&agrave;o.</p>\r\n\r\n<p>Ng&ocirc;n ngữ trong nội dung b&agrave;i quảng c&aacute;o cần ngắn gọn, s&uacute;c t&iacute;ch, trực chỉ thẳng vấn đề, kh&ocirc;ng l&ograve;ng v&ograve;ng, rườm r&agrave;, d&agrave;i d&ograve;ng. Nhưng ngắn gọn kh&ocirc;ng phải l&agrave; kh&ocirc; khan m&agrave; cần d&ugrave;ng từ ngữ một c&aacute;ch kh&eacute;o l&eacute;o, sinh động để gi&uacute;p người đọc nắm bắt nhanh những g&igrave; bạn đang quảng c&aacute;o, những g&igrave; kh&aacute;ch h&agrave;ng đạt được khi d&ugrave;ng sản phẩm&hellip;đ&oacute; mới l&agrave; c&aacute;ch viết quảng c&aacute;o hiệu quả</p>\r\n\r\n<p>Nội dung b&agrave;i viết cần ghi chất liệu sản phẩm ra sao, m&agrave;u sắc v&agrave; mẫu m&atilde; thế n&agrave;o, kh&aacute;ch h&agrave;ng sẽ nhận được g&igrave; khi mua h&agrave;ng tại shop. Đồng thời, gợi l&ecirc;n những li&ecirc;n tưởng mặc đẹp sau khi d&ugrave;ng sản phẩm để th&ocirc;i th&uacute;c kh&aacute;ch mua h&agrave;ng. B&ecirc;n cạnh đ&oacute; l&agrave; ch&iacute;nh s&aacute;ch, cam kết của cửa h&agrave;ng như thế n&agrave;o.</p>\r\n\r\n<p><strong>&gt;&gt; Đọc th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/khung-gio-dang-bai-ban-hang-online-tren-facebook-tot-nhat.html\">Khung giờ đăng b&agrave;i b&aacute;n h&agrave;ng online tr&ecirc;n Facebook tốt nhất</a></strong></p>\r\n\r\n<p><a name=\"công-thức-viết-content-bán-quần-áo-hay\"></a></p>\r\n\r\n<h2><strong>C&ocirc;ng thức viết content b&aacute;n quần &aacute;o hay</strong></h2>\r\n\r\n<p><img alt=\"Công thức viết content bán quần áo hay\" src=\"https://upos.vn/uploads/files/files/2312/cong-thuc-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Khi đăng content b&aacute;n quần &aacute;o, ch&uacute; &yacute; một số điểm sau để nội dung của bạn trở n&ecirc;n thu h&uacute;t v&agrave; dễ đọc hơn:</p>\r\n\r\n<ul>\r\n	<li>D&ugrave;ng gạch ngang ph&acirc;n t&aacute;ch từng phần.</li>\r\n	<li>Mỗi phần cần c&oacute; th&ecirc;m ti&ecirc;u đề con.</li>\r\n	<li>VIẾT HOA từ muốn l&agrave;m nổi bật.</li>\r\n	<li>Đăng chỉ m&igrave;nh t&ocirc;i để kiểm duyệt sau đ&oacute; mới chuyển sang chế độ Public</li>\r\n	<li>Ch&egrave;n icon: v&aacute;y, &aacute;o, son, m&ocirc;i, phụ kiện ảnh hưởng đến thời trang, trẻ em, ph&aacute;i đẹp&hellip;</li>\r\n	<li>Sử dụng hashtags như: #quanaogiare, #quanaochatluong&hellip;</li>\r\n	<li>Li&ecirc;n tục nhắc đến con số để g&acirc;y ấn tượng cho người mua h&agrave;ng.</li>\r\n	<li>Tuyệt đối kh&ocirc;ng dẫn đường link đến youtube, site c&aacute; nh&acirc;n bởi FB kh&ocirc;ng th&iacute;ch l&ocirc;i k&eacute;o người sử dụng ra nền tảng kh&aacute;c.</li>\r\n	<li>Nếu như muốn ch&egrave;n đường link th&igrave; để dưới phần b&igrave;nh luận v&agrave;o b&aacute;o với người mua h&agrave;ng coi tại ph&acirc;̀n b&igrave;nh luận.</li>\r\n	<li>Facebook ưu ti&ecirc;n clip, do đ&oacute;, khi b&aacute;n quần &aacute;o ch&uacute; trọng sản xuất clip để thu h&uacute;t kh&aacute;ch h&agrave;ng</li>\r\n</ul>\r\n\r\n<p><strong>&gt;&gt; Đọc tiếp:&nbsp;<a href=\"https://upos.vn/vn/details/thac-mac-kinh-doanh-ban-hang-online-de-hay-kho.html\">Thắc mắc kinh doanh: B&aacute;n h&agrave;ng online dễ hay kh&oacute;?</a></strong></p>\r\n\r\n<p><a name=\"những-lưu-ý-khi-viết-content-bán-quần-áo-hiệu-quả\"></a></p>\r\n\r\n<h2><strong>Những lưu &yacute; khi viết content b&aacute;n quần &aacute;o hiệu quả</strong></h2>\r\n\r\n<p>1. Những &yacute; tưởng th&uacute; vị v&agrave; cần thiết: &Yacute; tưởng l&agrave; tr&aacute;i tim của c&aacute;c t&aacute;c phẩm &ndash; những g&igrave; m&agrave; bạn chọn để viết ảnh hưởng rất nhiều đến một b&agrave;i viết hay.</p>\r\n\r\n<p>2. Thực tế v&agrave; logic: Viết g&igrave; cũng được nhưng để thu h&uacute;t người đọc tốt th&igrave; đừng xa rời thực tế, viết dễ hiểu nhưng c&oacute; logic để người đọc cảm được nội dung v&agrave; tin tưởng ch&uacute;ng.</p>\r\n\r\n<p>3. Sắp xếp hợp l&yacute; v&agrave; hiệu quả: Thứ tự của c&aacute;c &yacute; tưởng v&agrave; c&aacute;ch bạn chuyển từ &yacute; tưởng n&agrave;y sang &yacute; tưởng kh&aacute;c một c&aacute;ch hợp l&yacute; để truyền đặt cho người đọc.</p>\r\n\r\n<p>4. Văn phong hợp l&yacute;: văn phong của bạn l&agrave; g&igrave;? l&agrave; nghi&ecirc;m t&uacute;c hay h&agrave;i hước? Th&acirc;n thiện v&agrave; kiểu c&aacute;ch? Van phong l&agrave; sự thể hiện t&iacute;nh c&aacute;ch của người viết th&ocirc;ng qua lối h&agrave;nh văn của bạn v&agrave; điều n&agrave;y cực kỳ quan trọng.</p>\r\n\r\n<p>5. C&acirc;u từ được lựa chọn cụ thể v&agrave; dễ hiểu: T&ugrave;y v&agrave;o nội dung của bạn như thế n&agrave;o để chọn c&acirc;u từ cho ph&ugrave; hợp v&agrave; l&agrave;m người đọc dễ hiểu nhất c&oacute; thể. C&acirc;u từ c&agrave;ng tr&ocirc;i chảy mượt m&agrave; th&igrave; người đọc c&agrave;ng dễ hiểu v&agrave; thu h&uacute;t.</p>\r\n\r\n<p>6. C&aacute;c quy ước viết ch&iacute;nh x&aacute;c: Xem lại c&aacute;ch sử dụng dấu c&acirc;u, ch&iacute;nh tả, ngữ ph&aacute;p v&agrave; những yếu tố kh&aacute;c l&agrave;m cho văn bản nhất qu&aacute;n v&agrave; dễ đọc.</p>\r\n\r\n<p>7. Đối tượng ph&ugrave; hợp: B&agrave;i viết c&oacute; hay đến mấy m&agrave; sai đối tượng mục ti&ecirc;u th&igrave; cũng trở n&ecirc;n v&ocirc; nghĩa. Sẽ c&oacute; người thấy b&agrave;i viết của bạn hay v&agrave; cho rằng n&oacute; ph&ugrave; hợp những cũng c&oacute; người kh&ocirc;ng. N&ecirc;n đ&acirc;y cũng l&agrave; y&ecirc;u tố cần bạn ch&uacute; trọng.</p>\r\n\r\n<p><strong>&gt;&gt; T&igrave;m hiểu th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/cach-dang-bai-ban-hang-tren-facebook-thanh-cong-2021-p1.html\">C&aacute;ch đăng b&agrave;i b&aacute;n h&agrave;ng tr&ecirc;n facebook th&agrave;nh c&ocirc;ng 2021 (P.1)</a></strong></p>', 600000.00, 900000.00, 1, 743, 1, '2024-11-07 05:59:37', '2024-11-12 07:42:31'),
(4, 'Áo trễ vai nữ dễ thương', 'ao-tre-vai-nu-de-thuong', 'PROD-7837', 'products/NDpg7Pert9JdO75V9flBQWrMrm6AGXdFhXTCyeIQ.webp', '<p><strong>C&aacute;ch để viết Content b&aacute;n quần &aacute;o hay, ấn tượng</strong></p>\r\n\r\n<p><img alt=\"Cách để viết Content bán quần áo hay, ấn tượng\" src=\"https://upos.vn/uploads/files/files/2312/Cach-de-viet-content-ban-quan-ao-hay-an-tuong.jpg\" /></p>\r\n\r\n<p>Trong lĩnh vực b&aacute;n h&agrave;ng online quần &aacute;o hiện nay, mạng x&atilde; hội l&agrave; k&ecirc;nh b&aacute;n h&agrave;ng kh&ocirc;ng thể thiếu của c&aacute;c chủ shop. Sự cạnh tranh kinh doanh trong lĩnh vực n&agrave;y cũng trở n&ecirc;n ng&agrave;y c&agrave;ng khốc liệt. Do đ&oacute;, để nhận được sự ch&uacute; &yacute; v&agrave; tương t&aacute;c, mua h&agrave;ng của kh&aacute;ch, bạn cần phải trở n&ecirc;n ấn tượng. Người b&aacute;n cần học c&aacute;ch thuyết phục kh&aacute;ch h&agrave;ng qua lời quảng c&aacute;o, h&igrave;nh ảnh quảng c&aacute;o hiệu quả.</p>\r\n\r\n<p>Bạn c&oacute; 3 gi&acirc;y để g&acirc;y ấn tượng đầu ti&ecirc;n để kh&aacute;ch h&agrave;ng dừng lại xem sơ b&agrave;i viết của bạn. Bạn cần nắm được những cốt l&otilde;i khi viết content b&aacute;n quần &aacute;o hay.</p>\r\n\r\n<p><a name=\"những-yếu-tố-cốt-lõi-để-viết-content-bán-quần-áo-dễ-dàng\"></a></p>\r\n\r\n<h2><strong>Những yếu tố cốt l&otilde;i để viết content b&aacute;n quần &aacute;o dễ d&agrave;ng</strong></h2>\r\n\r\n<p><img alt=\"Những yếu tố quan trọng khi viết content bán quần áo\" src=\"https://upos.vn/uploads/files/files/2312/Nhung-yeu-to-quan-trong-khi-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Để tạo được ấn tượng cho kh&aacute;ch h&agrave;ng ngay từ &aacute;nh mắt đầu ti&ecirc;n th&igrave; ti&ecirc;u đề ch&iacute;nh của bạn phải thu h&uacute;t, mới lạ. D&ugrave; nội dung b&agrave;i viết bạn c&oacute; hay như thế n&agrave;o nhưng khi đọc ti&ecirc;u đề ch&iacute;nh xong kh&aacute;ch h&agrave;ng lướt qua v&agrave; kh&ocirc;ng click v&agrave;o b&agrave;i quảng c&aacute;o th&igrave; coi như bạn thất bại.</p>\r\n\r\n<p>Khi m&agrave; ti&ecirc;u đề của bạn hay, hấp dẫn th&igrave; kh&aacute;ch h&agrave;ng sẽ click v&agrave;o b&agrave;i quảng c&aacute;o của bạn. Chỉ như vậy th&ocirc;i th&igrave; coi như bạn đ&atilde; th&agrave;nh c&ocirc;ng 50%, 50% c&ograve;n lại th&igrave; phải xem v&agrave;o nội dung b&agrave;i quảng c&aacute;o như thế n&agrave;o.</p>\r\n\r\n<p>Ng&ocirc;n ngữ trong nội dung b&agrave;i quảng c&aacute;o cần ngắn gọn, s&uacute;c t&iacute;ch, trực chỉ thẳng vấn đề, kh&ocirc;ng l&ograve;ng v&ograve;ng, rườm r&agrave;, d&agrave;i d&ograve;ng. Nhưng ngắn gọn kh&ocirc;ng phải l&agrave; kh&ocirc; khan m&agrave; cần d&ugrave;ng từ ngữ một c&aacute;ch kh&eacute;o l&eacute;o, sinh động để gi&uacute;p người đọc nắm bắt nhanh những g&igrave; bạn đang quảng c&aacute;o, những g&igrave; kh&aacute;ch h&agrave;ng đạt được khi d&ugrave;ng sản phẩm&hellip;đ&oacute; mới l&agrave; c&aacute;ch viết quảng c&aacute;o hiệu quả</p>\r\n\r\n<p>Nội dung b&agrave;i viết cần ghi chất liệu sản phẩm ra sao, m&agrave;u sắc v&agrave; mẫu m&atilde; thế n&agrave;o, kh&aacute;ch h&agrave;ng sẽ nhận được g&igrave; khi mua h&agrave;ng tại shop. Đồng thời, gợi l&ecirc;n những li&ecirc;n tưởng mặc đẹp sau khi d&ugrave;ng sản phẩm để th&ocirc;i th&uacute;c kh&aacute;ch mua h&agrave;ng. B&ecirc;n cạnh đ&oacute; l&agrave; ch&iacute;nh s&aacute;ch, cam kết của cửa h&agrave;ng như thế n&agrave;o.</p>\r\n\r\n<p><strong>&gt;&gt; Đọc th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/khung-gio-dang-bai-ban-hang-online-tren-facebook-tot-nhat.html\">Khung giờ đăng b&agrave;i b&aacute;n h&agrave;ng online tr&ecirc;n Facebook tốt nhất</a></strong></p>\r\n\r\n<p><a name=\"công-thức-viết-content-bán-quần-áo-hay\"></a></p>\r\n\r\n<h2><strong>C&ocirc;ng thức viết content b&aacute;n quần &aacute;o hay</strong></h2>\r\n\r\n<p><img alt=\"Công thức viết content bán quần áo hay\" src=\"https://upos.vn/uploads/files/files/2312/cong-thuc-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Khi đăng content b&aacute;n quần &aacute;o, ch&uacute; &yacute; một số điểm sau để nội dung của bạn trở n&ecirc;n thu h&uacute;t v&agrave; dễ đọc hơn:</p>\r\n\r\n<ul>\r\n	<li>D&ugrave;ng gạch ngang ph&acirc;n t&aacute;ch từng phần.</li>\r\n	<li>Mỗi phần cần c&oacute; th&ecirc;m ti&ecirc;u đề con.</li>\r\n	<li>VIẾT HOA từ muốn l&agrave;m nổi bật.</li>\r\n	<li>Đăng chỉ m&igrave;nh t&ocirc;i để kiểm duyệt sau đ&oacute; mới chuyển sang chế độ Public</li>\r\n	<li>Ch&egrave;n icon: v&aacute;y, &aacute;o, son, m&ocirc;i, phụ kiện ảnh hưởng đến thời trang, trẻ em, ph&aacute;i đẹp&hellip;</li>\r\n	<li>Sử dụng hashtags như: #quanaogiare, #quanaochatluong&hellip;</li>\r\n	<li>Li&ecirc;n tục nhắc đến con số để g&acirc;y ấn tượng cho người mua h&agrave;ng.</li>\r\n	<li>Tuyệt đối kh&ocirc;ng dẫn đường link đến youtube, site c&aacute; nh&acirc;n bởi FB kh&ocirc;ng th&iacute;ch l&ocirc;i k&eacute;o người sử dụng ra nền tảng kh&aacute;c.</li>\r\n	<li>Nếu như muốn ch&egrave;n đường link th&igrave; để dưới phần b&igrave;nh luận v&agrave;o b&aacute;o với người mua h&agrave;ng coi tại ph&acirc;̀n b&igrave;nh luận.</li>\r\n	<li>Facebook ưu ti&ecirc;n clip, do đ&oacute;, khi b&aacute;n quần &aacute;o ch&uacute; trọng sản xuất clip để thu h&uacute;t kh&aacute;ch h&agrave;ng</li>\r\n</ul>\r\n\r\n<p><strong>&gt;&gt; Đọc tiếp:&nbsp;<a href=\"https://upos.vn/vn/details/thac-mac-kinh-doanh-ban-hang-online-de-hay-kho.html\">Thắc mắc kinh doanh: B&aacute;n h&agrave;ng online dễ hay kh&oacute;?</a></strong></p>\r\n\r\n<p><a name=\"những-lưu-ý-khi-viết-content-bán-quần-áo-hiệu-quả\"></a></p>\r\n\r\n<h2><strong>Những lưu &yacute; khi viết content b&aacute;n quần &aacute;o hiệu quả</strong></h2>\r\n\r\n<p>1. Những &yacute; tưởng th&uacute; vị v&agrave; cần thiết: &Yacute; tưởng l&agrave; tr&aacute;i tim của c&aacute;c t&aacute;c phẩm &ndash; những g&igrave; m&agrave; bạn chọn để viết ảnh hưởng rất nhiều đến một b&agrave;i viết hay.</p>\r\n\r\n<p>2. Thực tế v&agrave; logic: Viết g&igrave; cũng được nhưng để thu h&uacute;t người đọc tốt th&igrave; đừng xa rời thực tế, viết dễ hiểu nhưng c&oacute; logic để người đọc cảm được nội dung v&agrave; tin tưởng ch&uacute;ng.</p>\r\n\r\n<p>3. Sắp xếp hợp l&yacute; v&agrave; hiệu quả: Thứ tự của c&aacute;c &yacute; tưởng v&agrave; c&aacute;ch bạn chuyển từ &yacute; tưởng n&agrave;y sang &yacute; tưởng kh&aacute;c một c&aacute;ch hợp l&yacute; để truyền đặt cho người đọc.</p>\r\n\r\n<p>4. Văn phong hợp l&yacute;: văn phong của bạn l&agrave; g&igrave;? l&agrave; nghi&ecirc;m t&uacute;c hay h&agrave;i hước? Th&acirc;n thiện v&agrave; kiểu c&aacute;ch? Van phong l&agrave; sự thể hiện t&iacute;nh c&aacute;ch của người viết th&ocirc;ng qua lối h&agrave;nh văn của bạn v&agrave; điều n&agrave;y cực kỳ quan trọng.</p>\r\n\r\n<p>5. C&acirc;u từ được lựa chọn cụ thể v&agrave; dễ hiểu: T&ugrave;y v&agrave;o nội dung của bạn như thế n&agrave;o để chọn c&acirc;u từ cho ph&ugrave; hợp v&agrave; l&agrave;m người đọc dễ hiểu nhất c&oacute; thể. C&acirc;u từ c&agrave;ng tr&ocirc;i chảy mượt m&agrave; th&igrave; người đọc c&agrave;ng dễ hiểu v&agrave; thu h&uacute;t.</p>\r\n\r\n<p>6. C&aacute;c quy ước viết ch&iacute;nh x&aacute;c: Xem lại c&aacute;ch sử dụng dấu c&acirc;u, ch&iacute;nh tả, ngữ ph&aacute;p v&agrave; những yếu tố kh&aacute;c l&agrave;m cho văn bản nhất qu&aacute;n v&agrave; dễ đọc.</p>\r\n\r\n<p>7. Đối tượng ph&ugrave; hợp: B&agrave;i viết c&oacute; hay đến mấy m&agrave; sai đối tượng mục ti&ecirc;u th&igrave; cũng trở n&ecirc;n v&ocirc; nghĩa. Sẽ c&oacute; người thấy b&agrave;i viết của bạn hay v&agrave; cho rằng n&oacute; ph&ugrave; hợp những cũng c&oacute; người kh&ocirc;ng. N&ecirc;n đ&acirc;y cũng l&agrave; y&ecirc;u tố cần bạn ch&uacute; trọng.</p>\r\n\r\n<p><strong>&gt;&gt; T&igrave;m hiểu th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/cach-dang-bai-ban-hang-tren-facebook-thanh-cong-2021-p1.html\">C&aacute;ch đăng b&agrave;i b&aacute;n h&agrave;ng tr&ecirc;n facebook th&agrave;nh c&ocirc;ng 2021 (P.1)</a></strong></p>', 400000.00, 600000.00, 1, 230, 1, '2024-11-07 05:59:37', '2024-11-11 11:26:24'),
(5, 'Đầm maxi dạo phố', 'dam-maxi-dao-pho', 'PROD-6123', 'products/iDEGUgmHizW4wLUN2X2hlaga5WxVOL2OFJ7gUAig.webp', '<p><strong>C&aacute;ch để viết Content b&aacute;n quần &aacute;o hay, ấn tượng</strong></p>\r\n\r\n<p><img alt=\"Cách để viết Content bán quần áo hay, ấn tượng\" src=\"https://upos.vn/uploads/files/files/2312/Cach-de-viet-content-ban-quan-ao-hay-an-tuong.jpg\" /></p>\r\n\r\n<p>Trong lĩnh vực b&aacute;n h&agrave;ng online quần &aacute;o hiện nay, mạng x&atilde; hội l&agrave; k&ecirc;nh b&aacute;n h&agrave;ng kh&ocirc;ng thể thiếu của c&aacute;c chủ shop. Sự cạnh tranh kinh doanh trong lĩnh vực n&agrave;y cũng trở n&ecirc;n ng&agrave;y c&agrave;ng khốc liệt. Do đ&oacute;, để nhận được sự ch&uacute; &yacute; v&agrave; tương t&aacute;c, mua h&agrave;ng của kh&aacute;ch, bạn cần phải trở n&ecirc;n ấn tượng. Người b&aacute;n cần học c&aacute;ch thuyết phục kh&aacute;ch h&agrave;ng qua lời quảng c&aacute;o, h&igrave;nh ảnh quảng c&aacute;o hiệu quả.</p>\r\n\r\n<p>Bạn c&oacute; 3 gi&acirc;y để g&acirc;y ấn tượng đầu ti&ecirc;n để kh&aacute;ch h&agrave;ng dừng lại xem sơ b&agrave;i viết của bạn. Bạn cần nắm được những cốt l&otilde;i khi viết content b&aacute;n quần &aacute;o hay.</p>\r\n\r\n<p><a name=\"những-yếu-tố-cốt-lõi-để-viết-content-bán-quần-áo-dễ-dàng\"></a></p>\r\n\r\n<h2><strong>Những yếu tố cốt l&otilde;i để viết content b&aacute;n quần &aacute;o dễ d&agrave;ng</strong></h2>\r\n\r\n<p><img alt=\"Những yếu tố quan trọng khi viết content bán quần áo\" src=\"https://upos.vn/uploads/files/files/2312/Nhung-yeu-to-quan-trong-khi-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Để tạo được ấn tượng cho kh&aacute;ch h&agrave;ng ngay từ &aacute;nh mắt đầu ti&ecirc;n th&igrave; ti&ecirc;u đề ch&iacute;nh của bạn phải thu h&uacute;t, mới lạ. D&ugrave; nội dung b&agrave;i viết bạn c&oacute; hay như thế n&agrave;o nhưng khi đọc ti&ecirc;u đề ch&iacute;nh xong kh&aacute;ch h&agrave;ng lướt qua v&agrave; kh&ocirc;ng click v&agrave;o b&agrave;i quảng c&aacute;o th&igrave; coi như bạn thất bại.</p>\r\n\r\n<p>Khi m&agrave; ti&ecirc;u đề của bạn hay, hấp dẫn th&igrave; kh&aacute;ch h&agrave;ng sẽ click v&agrave;o b&agrave;i quảng c&aacute;o của bạn. Chỉ như vậy th&ocirc;i th&igrave; coi như bạn đ&atilde; th&agrave;nh c&ocirc;ng 50%, 50% c&ograve;n lại th&igrave; phải xem v&agrave;o nội dung b&agrave;i quảng c&aacute;o như thế n&agrave;o.</p>\r\n\r\n<p>Ng&ocirc;n ngữ trong nội dung b&agrave;i quảng c&aacute;o cần ngắn gọn, s&uacute;c t&iacute;ch, trực chỉ thẳng vấn đề, kh&ocirc;ng l&ograve;ng v&ograve;ng, rườm r&agrave;, d&agrave;i d&ograve;ng. Nhưng ngắn gọn kh&ocirc;ng phải l&agrave; kh&ocirc; khan m&agrave; cần d&ugrave;ng từ ngữ một c&aacute;ch kh&eacute;o l&eacute;o, sinh động để gi&uacute;p người đọc nắm bắt nhanh những g&igrave; bạn đang quảng c&aacute;o, những g&igrave; kh&aacute;ch h&agrave;ng đạt được khi d&ugrave;ng sản phẩm&hellip;đ&oacute; mới l&agrave; c&aacute;ch viết quảng c&aacute;o hiệu quả</p>\r\n\r\n<p>Nội dung b&agrave;i viết cần ghi chất liệu sản phẩm ra sao, m&agrave;u sắc v&agrave; mẫu m&atilde; thế n&agrave;o, kh&aacute;ch h&agrave;ng sẽ nhận được g&igrave; khi mua h&agrave;ng tại shop. Đồng thời, gợi l&ecirc;n những li&ecirc;n tưởng mặc đẹp sau khi d&ugrave;ng sản phẩm để th&ocirc;i th&uacute;c kh&aacute;ch mua h&agrave;ng. B&ecirc;n cạnh đ&oacute; l&agrave; ch&iacute;nh s&aacute;ch, cam kết của cửa h&agrave;ng như thế n&agrave;o.</p>\r\n\r\n<p><strong>&gt;&gt; Đọc th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/khung-gio-dang-bai-ban-hang-online-tren-facebook-tot-nhat.html\">Khung giờ đăng b&agrave;i b&aacute;n h&agrave;ng online tr&ecirc;n Facebook tốt nhất</a></strong></p>\r\n\r\n<p><a name=\"công-thức-viết-content-bán-quần-áo-hay\"></a></p>\r\n\r\n<h2><strong>C&ocirc;ng thức viết content b&aacute;n quần &aacute;o hay</strong></h2>\r\n\r\n<p><img alt=\"Công thức viết content bán quần áo hay\" src=\"https://upos.vn/uploads/files/files/2312/cong-thuc-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Khi đăng content b&aacute;n quần &aacute;o, ch&uacute; &yacute; một số điểm sau để nội dung của bạn trở n&ecirc;n thu h&uacute;t v&agrave; dễ đọc hơn:</p>\r\n\r\n<ul>\r\n	<li>D&ugrave;ng gạch ngang ph&acirc;n t&aacute;ch từng phần.</li>\r\n	<li>Mỗi phần cần c&oacute; th&ecirc;m ti&ecirc;u đề con.</li>\r\n	<li>VIẾT HOA từ muốn l&agrave;m nổi bật.</li>\r\n	<li>Đăng chỉ m&igrave;nh t&ocirc;i để kiểm duyệt sau đ&oacute; mới chuyển sang chế độ Public</li>\r\n	<li>Ch&egrave;n icon: v&aacute;y, &aacute;o, son, m&ocirc;i, phụ kiện ảnh hưởng đến thời trang, trẻ em, ph&aacute;i đẹp&hellip;</li>\r\n	<li>Sử dụng hashtags như: #quanaogiare, #quanaochatluong&hellip;</li>\r\n	<li>Li&ecirc;n tục nhắc đến con số để g&acirc;y ấn tượng cho người mua h&agrave;ng.</li>\r\n	<li>Tuyệt đối kh&ocirc;ng dẫn đường link đến youtube, site c&aacute; nh&acirc;n bởi FB kh&ocirc;ng th&iacute;ch l&ocirc;i k&eacute;o người sử dụng ra nền tảng kh&aacute;c.</li>\r\n	<li>Nếu như muốn ch&egrave;n đường link th&igrave; để dưới phần b&igrave;nh luận v&agrave;o b&aacute;o với người mua h&agrave;ng coi tại ph&acirc;̀n b&igrave;nh luận.</li>\r\n	<li>Facebook ưu ti&ecirc;n clip, do đ&oacute;, khi b&aacute;n quần &aacute;o ch&uacute; trọng sản xuất clip để thu h&uacute;t kh&aacute;ch h&agrave;ng</li>\r\n</ul>\r\n\r\n<p><strong>&gt;&gt; Đọc tiếp:&nbsp;<a href=\"https://upos.vn/vn/details/thac-mac-kinh-doanh-ban-hang-online-de-hay-kho.html\">Thắc mắc kinh doanh: B&aacute;n h&agrave;ng online dễ hay kh&oacute;?</a></strong></p>\r\n\r\n<p><a name=\"những-lưu-ý-khi-viết-content-bán-quần-áo-hiệu-quả\"></a></p>\r\n\r\n<h2><strong>Những lưu &yacute; khi viết content b&aacute;n quần &aacute;o hiệu quả</strong></h2>\r\n\r\n<p>1. Những &yacute; tưởng th&uacute; vị v&agrave; cần thiết: &Yacute; tưởng l&agrave; tr&aacute;i tim của c&aacute;c t&aacute;c phẩm &ndash; những g&igrave; m&agrave; bạn chọn để viết ảnh hưởng rất nhiều đến một b&agrave;i viết hay.</p>\r\n\r\n<p>2. Thực tế v&agrave; logic: Viết g&igrave; cũng được nhưng để thu h&uacute;t người đọc tốt th&igrave; đừng xa rời thực tế, viết dễ hiểu nhưng c&oacute; logic để người đọc cảm được nội dung v&agrave; tin tưởng ch&uacute;ng.</p>\r\n\r\n<p>3. Sắp xếp hợp l&yacute; v&agrave; hiệu quả: Thứ tự của c&aacute;c &yacute; tưởng v&agrave; c&aacute;ch bạn chuyển từ &yacute; tưởng n&agrave;y sang &yacute; tưởng kh&aacute;c một c&aacute;ch hợp l&yacute; để truyền đặt cho người đọc.</p>\r\n\r\n<p>4. Văn phong hợp l&yacute;: văn phong của bạn l&agrave; g&igrave;? l&agrave; nghi&ecirc;m t&uacute;c hay h&agrave;i hước? Th&acirc;n thiện v&agrave; kiểu c&aacute;ch? Van phong l&agrave; sự thể hiện t&iacute;nh c&aacute;ch của người viết th&ocirc;ng qua lối h&agrave;nh văn của bạn v&agrave; điều n&agrave;y cực kỳ quan trọng.</p>\r\n\r\n<p>5. C&acirc;u từ được lựa chọn cụ thể v&agrave; dễ hiểu: T&ugrave;y v&agrave;o nội dung của bạn như thế n&agrave;o để chọn c&acirc;u từ cho ph&ugrave; hợp v&agrave; l&agrave;m người đọc dễ hiểu nhất c&oacute; thể. C&acirc;u từ c&agrave;ng tr&ocirc;i chảy mượt m&agrave; th&igrave; người đọc c&agrave;ng dễ hiểu v&agrave; thu h&uacute;t.</p>\r\n\r\n<p>6. C&aacute;c quy ước viết ch&iacute;nh x&aacute;c: Xem lại c&aacute;ch sử dụng dấu c&acirc;u, ch&iacute;nh tả, ngữ ph&aacute;p v&agrave; những yếu tố kh&aacute;c l&agrave;m cho văn bản nhất qu&aacute;n v&agrave; dễ đọc.</p>\r\n\r\n<p>7. Đối tượng ph&ugrave; hợp: B&agrave;i viết c&oacute; hay đến mấy m&agrave; sai đối tượng mục ti&ecirc;u th&igrave; cũng trở n&ecirc;n v&ocirc; nghĩa. Sẽ c&oacute; người thấy b&agrave;i viết của bạn hay v&agrave; cho rằng n&oacute; ph&ugrave; hợp những cũng c&oacute; người kh&ocirc;ng. N&ecirc;n đ&acirc;y cũng l&agrave; y&ecirc;u tố cần bạn ch&uacute; trọng.</p>\r\n\r\n<p><strong>&gt;&gt; T&igrave;m hiểu th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/cach-dang-bai-ban-hang-tren-facebook-thanh-cong-2021-p1.html\">C&aacute;ch đăng b&agrave;i b&aacute;n h&agrave;ng tr&ecirc;n facebook th&agrave;nh c&ocirc;ng 2021 (P.1)</a></strong></p>', 100000.00, 160000.00, 4, 670, 1, '2024-11-07 05:59:37', '2024-11-11 11:16:55'),
(6, 'Áo len nữ cổ tròn', 'ao-len-nu-co-tron', 'PROD-2517', 'products/mJnwm2rKJDdbCJRfvLrEyWEWGjJeQwf1rBFY97s8.webp', '<p><strong>C&aacute;ch để viết Content b&aacute;n quần &aacute;o hay, ấn tượng</strong></p>\r\n\r\n<p><img alt=\"Cách để viết Content bán quần áo hay, ấn tượng\" src=\"https://upos.vn/uploads/files/files/2312/Cach-de-viet-content-ban-quan-ao-hay-an-tuong.jpg\" /></p>\r\n\r\n<p>Trong lĩnh vực b&aacute;n h&agrave;ng online quần &aacute;o hiện nay, mạng x&atilde; hội l&agrave; k&ecirc;nh b&aacute;n h&agrave;ng kh&ocirc;ng thể thiếu của c&aacute;c chủ shop. Sự cạnh tranh kinh doanh trong lĩnh vực n&agrave;y cũng trở n&ecirc;n ng&agrave;y c&agrave;ng khốc liệt. Do đ&oacute;, để nhận được sự ch&uacute; &yacute; v&agrave; tương t&aacute;c, mua h&agrave;ng của kh&aacute;ch, bạn cần phải trở n&ecirc;n ấn tượng. Người b&aacute;n cần học c&aacute;ch thuyết phục kh&aacute;ch h&agrave;ng qua lời quảng c&aacute;o, h&igrave;nh ảnh quảng c&aacute;o hiệu quả.</p>\r\n\r\n<p>Bạn c&oacute; 3 gi&acirc;y để g&acirc;y ấn tượng đầu ti&ecirc;n để kh&aacute;ch h&agrave;ng dừng lại xem sơ b&agrave;i viết của bạn. Bạn cần nắm được những cốt l&otilde;i khi viết content b&aacute;n quần &aacute;o hay.</p>\r\n\r\n<p><a name=\"những-yếu-tố-cốt-lõi-để-viết-content-bán-quần-áo-dễ-dàng\"></a></p>\r\n\r\n<h2><strong>Những yếu tố cốt l&otilde;i để viết content b&aacute;n quần &aacute;o dễ d&agrave;ng</strong></h2>\r\n\r\n<p><img alt=\"Những yếu tố quan trọng khi viết content bán quần áo\" src=\"https://upos.vn/uploads/files/files/2312/Nhung-yeu-to-quan-trong-khi-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Để tạo được ấn tượng cho kh&aacute;ch h&agrave;ng ngay từ &aacute;nh mắt đầu ti&ecirc;n th&igrave; ti&ecirc;u đề ch&iacute;nh của bạn phải thu h&uacute;t, mới lạ. D&ugrave; nội dung b&agrave;i viết bạn c&oacute; hay như thế n&agrave;o nhưng khi đọc ti&ecirc;u đề ch&iacute;nh xong kh&aacute;ch h&agrave;ng lướt qua v&agrave; kh&ocirc;ng click v&agrave;o b&agrave;i quảng c&aacute;o th&igrave; coi như bạn thất bại.</p>\r\n\r\n<p>Khi m&agrave; ti&ecirc;u đề của bạn hay, hấp dẫn th&igrave; kh&aacute;ch h&agrave;ng sẽ click v&agrave;o b&agrave;i quảng c&aacute;o của bạn. Chỉ như vậy th&ocirc;i th&igrave; coi như bạn đ&atilde; th&agrave;nh c&ocirc;ng 50%, 50% c&ograve;n lại th&igrave; phải xem v&agrave;o nội dung b&agrave;i quảng c&aacute;o như thế n&agrave;o.</p>\r\n\r\n<p>Ng&ocirc;n ngữ trong nội dung b&agrave;i quảng c&aacute;o cần ngắn gọn, s&uacute;c t&iacute;ch, trực chỉ thẳng vấn đề, kh&ocirc;ng l&ograve;ng v&ograve;ng, rườm r&agrave;, d&agrave;i d&ograve;ng. Nhưng ngắn gọn kh&ocirc;ng phải l&agrave; kh&ocirc; khan m&agrave; cần d&ugrave;ng từ ngữ một c&aacute;ch kh&eacute;o l&eacute;o, sinh động để gi&uacute;p người đọc nắm bắt nhanh những g&igrave; bạn đang quảng c&aacute;o, những g&igrave; kh&aacute;ch h&agrave;ng đạt được khi d&ugrave;ng sản phẩm&hellip;đ&oacute; mới l&agrave; c&aacute;ch viết quảng c&aacute;o hiệu quả</p>\r\n\r\n<p>Nội dung b&agrave;i viết cần ghi chất liệu sản phẩm ra sao, m&agrave;u sắc v&agrave; mẫu m&atilde; thế n&agrave;o, kh&aacute;ch h&agrave;ng sẽ nhận được g&igrave; khi mua h&agrave;ng tại shop. Đồng thời, gợi l&ecirc;n những li&ecirc;n tưởng mặc đẹp sau khi d&ugrave;ng sản phẩm để th&ocirc;i th&uacute;c kh&aacute;ch mua h&agrave;ng. B&ecirc;n cạnh đ&oacute; l&agrave; ch&iacute;nh s&aacute;ch, cam kết của cửa h&agrave;ng như thế n&agrave;o.</p>\r\n\r\n<p><strong>&gt;&gt; Đọc th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/khung-gio-dang-bai-ban-hang-online-tren-facebook-tot-nhat.html\">Khung giờ đăng b&agrave;i b&aacute;n h&agrave;ng online tr&ecirc;n Facebook tốt nhất</a></strong></p>\r\n\r\n<p><a name=\"công-thức-viết-content-bán-quần-áo-hay\"></a></p>\r\n\r\n<h2><strong>C&ocirc;ng thức viết content b&aacute;n quần &aacute;o hay</strong></h2>\r\n\r\n<p><img alt=\"Công thức viết content bán quần áo hay\" src=\"https://upos.vn/uploads/files/files/2312/cong-thuc-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Khi đăng content b&aacute;n quần &aacute;o, ch&uacute; &yacute; một số điểm sau để nội dung của bạn trở n&ecirc;n thu h&uacute;t v&agrave; dễ đọc hơn:</p>\r\n\r\n<ul>\r\n	<li>D&ugrave;ng gạch ngang ph&acirc;n t&aacute;ch từng phần.</li>\r\n	<li>Mỗi phần cần c&oacute; th&ecirc;m ti&ecirc;u đề con.</li>\r\n	<li>VIẾT HOA từ muốn l&agrave;m nổi bật.</li>\r\n	<li>Đăng chỉ m&igrave;nh t&ocirc;i để kiểm duyệt sau đ&oacute; mới chuyển sang chế độ Public</li>\r\n	<li>Ch&egrave;n icon: v&aacute;y, &aacute;o, son, m&ocirc;i, phụ kiện ảnh hưởng đến thời trang, trẻ em, ph&aacute;i đẹp&hellip;</li>\r\n	<li>Sử dụng hashtags như: #quanaogiare, #quanaochatluong&hellip;</li>\r\n	<li>Li&ecirc;n tục nhắc đến con số để g&acirc;y ấn tượng cho người mua h&agrave;ng.</li>\r\n	<li>Tuyệt đối kh&ocirc;ng dẫn đường link đến youtube, site c&aacute; nh&acirc;n bởi FB kh&ocirc;ng th&iacute;ch l&ocirc;i k&eacute;o người sử dụng ra nền tảng kh&aacute;c.</li>\r\n	<li>Nếu như muốn ch&egrave;n đường link th&igrave; để dưới phần b&igrave;nh luận v&agrave;o b&aacute;o với người mua h&agrave;ng coi tại ph&acirc;̀n b&igrave;nh luận.</li>\r\n	<li>Facebook ưu ti&ecirc;n clip, do đ&oacute;, khi b&aacute;n quần &aacute;o ch&uacute; trọng sản xuất clip để thu h&uacute;t kh&aacute;ch h&agrave;ng</li>\r\n</ul>\r\n\r\n<p><strong>&gt;&gt; Đọc tiếp:&nbsp;<a href=\"https://upos.vn/vn/details/thac-mac-kinh-doanh-ban-hang-online-de-hay-kho.html\">Thắc mắc kinh doanh: B&aacute;n h&agrave;ng online dễ hay kh&oacute;?</a></strong></p>\r\n\r\n<p><a name=\"những-lưu-ý-khi-viết-content-bán-quần-áo-hiệu-quả\"></a></p>\r\n\r\n<h2><strong>Những lưu &yacute; khi viết content b&aacute;n quần &aacute;o hiệu quả</strong></h2>\r\n\r\n<p>1. Những &yacute; tưởng th&uacute; vị v&agrave; cần thiết: &Yacute; tưởng l&agrave; tr&aacute;i tim của c&aacute;c t&aacute;c phẩm &ndash; những g&igrave; m&agrave; bạn chọn để viết ảnh hưởng rất nhiều đến một b&agrave;i viết hay.</p>\r\n\r\n<p>2. Thực tế v&agrave; logic: Viết g&igrave; cũng được nhưng để thu h&uacute;t người đọc tốt th&igrave; đừng xa rời thực tế, viết dễ hiểu nhưng c&oacute; logic để người đọc cảm được nội dung v&agrave; tin tưởng ch&uacute;ng.</p>\r\n\r\n<p>3. Sắp xếp hợp l&yacute; v&agrave; hiệu quả: Thứ tự của c&aacute;c &yacute; tưởng v&agrave; c&aacute;ch bạn chuyển từ &yacute; tưởng n&agrave;y sang &yacute; tưởng kh&aacute;c một c&aacute;ch hợp l&yacute; để truyền đặt cho người đọc.</p>\r\n\r\n<p>4. Văn phong hợp l&yacute;: văn phong của bạn l&agrave; g&igrave;? l&agrave; nghi&ecirc;m t&uacute;c hay h&agrave;i hước? Th&acirc;n thiện v&agrave; kiểu c&aacute;ch? Van phong l&agrave; sự thể hiện t&iacute;nh c&aacute;ch của người viết th&ocirc;ng qua lối h&agrave;nh văn của bạn v&agrave; điều n&agrave;y cực kỳ quan trọng.</p>\r\n\r\n<p>5. C&acirc;u từ được lựa chọn cụ thể v&agrave; dễ hiểu: T&ugrave;y v&agrave;o nội dung của bạn như thế n&agrave;o để chọn c&acirc;u từ cho ph&ugrave; hợp v&agrave; l&agrave;m người đọc dễ hiểu nhất c&oacute; thể. C&acirc;u từ c&agrave;ng tr&ocirc;i chảy mượt m&agrave; th&igrave; người đọc c&agrave;ng dễ hiểu v&agrave; thu h&uacute;t.</p>\r\n\r\n<p>6. C&aacute;c quy ước viết ch&iacute;nh x&aacute;c: Xem lại c&aacute;ch sử dụng dấu c&acirc;u, ch&iacute;nh tả, ngữ ph&aacute;p v&agrave; những yếu tố kh&aacute;c l&agrave;m cho văn bản nhất qu&aacute;n v&agrave; dễ đọc.</p>\r\n\r\n<p>7. Đối tượng ph&ugrave; hợp: B&agrave;i viết c&oacute; hay đến mấy m&agrave; sai đối tượng mục ti&ecirc;u th&igrave; cũng trở n&ecirc;n v&ocirc; nghĩa. Sẽ c&oacute; người thấy b&agrave;i viết của bạn hay v&agrave; cho rằng n&oacute; ph&ugrave; hợp những cũng c&oacute; người kh&ocirc;ng. N&ecirc;n đ&acirc;y cũng l&agrave; y&ecirc;u tố cần bạn ch&uacute; trọng.</p>\r\n\r\n<p><strong>&gt;&gt; T&igrave;m hiểu th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/cach-dang-bai-ban-hang-tren-facebook-thanh-cong-2021-p1.html\">C&aacute;ch đăng b&agrave;i b&aacute;n h&agrave;ng tr&ecirc;n facebook th&agrave;nh c&ocirc;ng 2021 (P.1)</a></strong></p>', 300000.00, 600000.00, 1, 896, 1, '2024-11-07 05:59:37', '2024-11-12 08:22:14');
INSERT INTO `products` (`id`, `name`, `slug`, `sku`, `img_thumb`, `description`, `price_min`, `price_max`, `category_id`, `view`, `is_active`, `created_at`, `updated_at`) VALUES
(7, 'Quần jeans ống rộng phong cách', 'quan-jeans-ong-rong-phong-cach', 'PROD-7662', 'products/I7rPEgVKTGzaHR6Pm2aW8eiGiNJGjN5EbnJOx1lC.webp', '<p><strong>C&aacute;ch để viết Content b&aacute;n quần &aacute;o hay, ấn tượng</strong></p>\r\n\r\n<p><img alt=\"Cách để viết Content bán quần áo hay, ấn tượng\" src=\"https://upos.vn/uploads/files/files/2312/Cach-de-viet-content-ban-quan-ao-hay-an-tuong.jpg\" /></p>\r\n\r\n<p>Trong lĩnh vực b&aacute;n h&agrave;ng online quần &aacute;o hiện nay, mạng x&atilde; hội l&agrave; k&ecirc;nh b&aacute;n h&agrave;ng kh&ocirc;ng thể thiếu của c&aacute;c chủ shop. Sự cạnh tranh kinh doanh trong lĩnh vực n&agrave;y cũng trở n&ecirc;n ng&agrave;y c&agrave;ng khốc liệt. Do đ&oacute;, để nhận được sự ch&uacute; &yacute; v&agrave; tương t&aacute;c, mua h&agrave;ng của kh&aacute;ch, bạn cần phải trở n&ecirc;n ấn tượng. Người b&aacute;n cần học c&aacute;ch thuyết phục kh&aacute;ch h&agrave;ng qua lời quảng c&aacute;o, h&igrave;nh ảnh quảng c&aacute;o hiệu quả.</p>\r\n\r\n<p>Bạn c&oacute; 3 gi&acirc;y để g&acirc;y ấn tượng đầu ti&ecirc;n để kh&aacute;ch h&agrave;ng dừng lại xem sơ b&agrave;i viết của bạn. Bạn cần nắm được những cốt l&otilde;i khi viết content b&aacute;n quần &aacute;o hay.</p>\r\n\r\n<p><a name=\"những-yếu-tố-cốt-lõi-để-viết-content-bán-quần-áo-dễ-dàng\"></a></p>\r\n\r\n<h2><strong>Những yếu tố cốt l&otilde;i để viết content b&aacute;n quần &aacute;o dễ d&agrave;ng</strong></h2>\r\n\r\n<p><img alt=\"Những yếu tố quan trọng khi viết content bán quần áo\" src=\"https://upos.vn/uploads/files/files/2312/Nhung-yeu-to-quan-trong-khi-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Để tạo được ấn tượng cho kh&aacute;ch h&agrave;ng ngay từ &aacute;nh mắt đầu ti&ecirc;n th&igrave; ti&ecirc;u đề ch&iacute;nh của bạn phải thu h&uacute;t, mới lạ. D&ugrave; nội dung b&agrave;i viết bạn c&oacute; hay như thế n&agrave;o nhưng khi đọc ti&ecirc;u đề ch&iacute;nh xong kh&aacute;ch h&agrave;ng lướt qua v&agrave; kh&ocirc;ng click v&agrave;o b&agrave;i quảng c&aacute;o th&igrave; coi như bạn thất bại.</p>\r\n\r\n<p>Khi m&agrave; ti&ecirc;u đề của bạn hay, hấp dẫn th&igrave; kh&aacute;ch h&agrave;ng sẽ click v&agrave;o b&agrave;i quảng c&aacute;o của bạn. Chỉ như vậy th&ocirc;i th&igrave; coi như bạn đ&atilde; th&agrave;nh c&ocirc;ng 50%, 50% c&ograve;n lại th&igrave; phải xem v&agrave;o nội dung b&agrave;i quảng c&aacute;o như thế n&agrave;o.</p>\r\n\r\n<p>Ng&ocirc;n ngữ trong nội dung b&agrave;i quảng c&aacute;o cần ngắn gọn, s&uacute;c t&iacute;ch, trực chỉ thẳng vấn đề, kh&ocirc;ng l&ograve;ng v&ograve;ng, rườm r&agrave;, d&agrave;i d&ograve;ng. Nhưng ngắn gọn kh&ocirc;ng phải l&agrave; kh&ocirc; khan m&agrave; cần d&ugrave;ng từ ngữ một c&aacute;ch kh&eacute;o l&eacute;o, sinh động để gi&uacute;p người đọc nắm bắt nhanh những g&igrave; bạn đang quảng c&aacute;o, những g&igrave; kh&aacute;ch h&agrave;ng đạt được khi d&ugrave;ng sản phẩm&hellip;đ&oacute; mới l&agrave; c&aacute;ch viết quảng c&aacute;o hiệu quả</p>\r\n\r\n<p>Nội dung b&agrave;i viết cần ghi chất liệu sản phẩm ra sao, m&agrave;u sắc v&agrave; mẫu m&atilde; thế n&agrave;o, kh&aacute;ch h&agrave;ng sẽ nhận được g&igrave; khi mua h&agrave;ng tại shop. Đồng thời, gợi l&ecirc;n những li&ecirc;n tưởng mặc đẹp sau khi d&ugrave;ng sản phẩm để th&ocirc;i th&uacute;c kh&aacute;ch mua h&agrave;ng. B&ecirc;n cạnh đ&oacute; l&agrave; ch&iacute;nh s&aacute;ch, cam kết của cửa h&agrave;ng như thế n&agrave;o.</p>\r\n\r\n<p><strong>&gt;&gt; Đọc th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/khung-gio-dang-bai-ban-hang-online-tren-facebook-tot-nhat.html\">Khung giờ đăng b&agrave;i b&aacute;n h&agrave;ng online tr&ecirc;n Facebook tốt nhất</a></strong></p>\r\n\r\n<p><a name=\"công-thức-viết-content-bán-quần-áo-hay\"></a></p>\r\n\r\n<h2><strong>C&ocirc;ng thức viết content b&aacute;n quần &aacute;o hay</strong></h2>\r\n\r\n<p><img alt=\"Công thức viết content bán quần áo hay\" src=\"https://upos.vn/uploads/files/files/2312/cong-thuc-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Khi đăng content b&aacute;n quần &aacute;o, ch&uacute; &yacute; một số điểm sau để nội dung của bạn trở n&ecirc;n thu h&uacute;t v&agrave; dễ đọc hơn:</p>\r\n\r\n<ul>\r\n	<li>D&ugrave;ng gạch ngang ph&acirc;n t&aacute;ch từng phần.</li>\r\n	<li>Mỗi phần cần c&oacute; th&ecirc;m ti&ecirc;u đề con.</li>\r\n	<li>VIẾT HOA từ muốn l&agrave;m nổi bật.</li>\r\n	<li>Đăng chỉ m&igrave;nh t&ocirc;i để kiểm duyệt sau đ&oacute; mới chuyển sang chế độ Public</li>\r\n	<li>Ch&egrave;n icon: v&aacute;y, &aacute;o, son, m&ocirc;i, phụ kiện ảnh hưởng đến thời trang, trẻ em, ph&aacute;i đẹp&hellip;</li>\r\n	<li>Sử dụng hashtags như: #quanaogiare, #quanaochatluong&hellip;</li>\r\n	<li>Li&ecirc;n tục nhắc đến con số để g&acirc;y ấn tượng cho người mua h&agrave;ng.</li>\r\n	<li>Tuyệt đối kh&ocirc;ng dẫn đường link đến youtube, site c&aacute; nh&acirc;n bởi FB kh&ocirc;ng th&iacute;ch l&ocirc;i k&eacute;o người sử dụng ra nền tảng kh&aacute;c.</li>\r\n	<li>Nếu như muốn ch&egrave;n đường link th&igrave; để dưới phần b&igrave;nh luận v&agrave;o b&aacute;o với người mua h&agrave;ng coi tại ph&acirc;̀n b&igrave;nh luận.</li>\r\n	<li>Facebook ưu ti&ecirc;n clip, do đ&oacute;, khi b&aacute;n quần &aacute;o ch&uacute; trọng sản xuất clip để thu h&uacute;t kh&aacute;ch h&agrave;ng</li>\r\n</ul>\r\n\r\n<p><strong>&gt;&gt; Đọc tiếp:&nbsp;<a href=\"https://upos.vn/vn/details/thac-mac-kinh-doanh-ban-hang-online-de-hay-kho.html\">Thắc mắc kinh doanh: B&aacute;n h&agrave;ng online dễ hay kh&oacute;?</a></strong></p>\r\n\r\n<p><a name=\"những-lưu-ý-khi-viết-content-bán-quần-áo-hiệu-quả\"></a></p>\r\n\r\n<h2><strong>Những lưu &yacute; khi viết content b&aacute;n quần &aacute;o hiệu quả</strong></h2>\r\n\r\n<p>1. Những &yacute; tưởng th&uacute; vị v&agrave; cần thiết: &Yacute; tưởng l&agrave; tr&aacute;i tim của c&aacute;c t&aacute;c phẩm &ndash; những g&igrave; m&agrave; bạn chọn để viết ảnh hưởng rất nhiều đến một b&agrave;i viết hay.</p>\r\n\r\n<p>2. Thực tế v&agrave; logic: Viết g&igrave; cũng được nhưng để thu h&uacute;t người đọc tốt th&igrave; đừng xa rời thực tế, viết dễ hiểu nhưng c&oacute; logic để người đọc cảm được nội dung v&agrave; tin tưởng ch&uacute;ng.</p>\r\n\r\n<p>3. Sắp xếp hợp l&yacute; v&agrave; hiệu quả: Thứ tự của c&aacute;c &yacute; tưởng v&agrave; c&aacute;ch bạn chuyển từ &yacute; tưởng n&agrave;y sang &yacute; tưởng kh&aacute;c một c&aacute;ch hợp l&yacute; để truyền đặt cho người đọc.</p>\r\n\r\n<p>4. Văn phong hợp l&yacute;: văn phong của bạn l&agrave; g&igrave;? l&agrave; nghi&ecirc;m t&uacute;c hay h&agrave;i hước? Th&acirc;n thiện v&agrave; kiểu c&aacute;ch? Van phong l&agrave; sự thể hiện t&iacute;nh c&aacute;ch của người viết th&ocirc;ng qua lối h&agrave;nh văn của bạn v&agrave; điều n&agrave;y cực kỳ quan trọng.</p>\r\n\r\n<p>5. C&acirc;u từ được lựa chọn cụ thể v&agrave; dễ hiểu: T&ugrave;y v&agrave;o nội dung của bạn như thế n&agrave;o để chọn c&acirc;u từ cho ph&ugrave; hợp v&agrave; l&agrave;m người đọc dễ hiểu nhất c&oacute; thể. C&acirc;u từ c&agrave;ng tr&ocirc;i chảy mượt m&agrave; th&igrave; người đọc c&agrave;ng dễ hiểu v&agrave; thu h&uacute;t.</p>\r\n\r\n<p>6. C&aacute;c quy ước viết ch&iacute;nh x&aacute;c: Xem lại c&aacute;ch sử dụng dấu c&acirc;u, ch&iacute;nh tả, ngữ ph&aacute;p v&agrave; những yếu tố kh&aacute;c l&agrave;m cho văn bản nhất qu&aacute;n v&agrave; dễ đọc.</p>\r\n\r\n<p>7. Đối tượng ph&ugrave; hợp: B&agrave;i viết c&oacute; hay đến mấy m&agrave; sai đối tượng mục ti&ecirc;u th&igrave; cũng trở n&ecirc;n v&ocirc; nghĩa. Sẽ c&oacute; người thấy b&agrave;i viết của bạn hay v&agrave; cho rằng n&oacute; ph&ugrave; hợp những cũng c&oacute; người kh&ocirc;ng. N&ecirc;n đ&acirc;y cũng l&agrave; y&ecirc;u tố cần bạn ch&uacute; trọng.</p>\r\n\r\n<p><strong>&gt;&gt; T&igrave;m hiểu th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/cach-dang-bai-ban-hang-tren-facebook-thanh-cong-2021-p1.html\">C&aacute;ch đăng b&agrave;i b&aacute;n h&agrave;ng tr&ecirc;n facebook th&agrave;nh c&ocirc;ng 2021 (P.1)</a></strong></p>', 210000.00, 300000.00, 3, 226, 1, '2024-11-07 05:59:37', '2024-11-12 08:22:29'),
(8, 'Áo sơ mi trắng công sở', 'ao-so-mi-trang-cong-so', 'PROD-7142', 'products/0tz4s5cT8oZ41sZeJpGCBMlQ6T5TOfbTa4y7FqbF.webp', '<p><strong>C&aacute;ch để viết Content b&aacute;n quần &aacute;o hay, ấn tượng</strong></p>\r\n\r\n<p><img alt=\"Cách để viết Content bán quần áo hay, ấn tượng\" src=\"https://upos.vn/uploads/files/files/2312/Cach-de-viet-content-ban-quan-ao-hay-an-tuong.jpg\" /></p>\r\n\r\n<p>Trong lĩnh vực b&aacute;n h&agrave;ng online quần &aacute;o hiện nay, mạng x&atilde; hội l&agrave; k&ecirc;nh b&aacute;n h&agrave;ng kh&ocirc;ng thể thiếu của c&aacute;c chủ shop. Sự cạnh tranh kinh doanh trong lĩnh vực n&agrave;y cũng trở n&ecirc;n ng&agrave;y c&agrave;ng khốc liệt. Do đ&oacute;, để nhận được sự ch&uacute; &yacute; v&agrave; tương t&aacute;c, mua h&agrave;ng của kh&aacute;ch, bạn cần phải trở n&ecirc;n ấn tượng. Người b&aacute;n cần học c&aacute;ch thuyết phục kh&aacute;ch h&agrave;ng qua lời quảng c&aacute;o, h&igrave;nh ảnh quảng c&aacute;o hiệu quả.</p>\r\n\r\n<p>Bạn c&oacute; 3 gi&acirc;y để g&acirc;y ấn tượng đầu ti&ecirc;n để kh&aacute;ch h&agrave;ng dừng lại xem sơ b&agrave;i viết của bạn. Bạn cần nắm được những cốt l&otilde;i khi viết content b&aacute;n quần &aacute;o hay.</p>\r\n\r\n<p><a name=\"những-yếu-tố-cốt-lõi-để-viết-content-bán-quần-áo-dễ-dàng\"></a></p>\r\n\r\n<h2><strong>Những yếu tố cốt l&otilde;i để viết content b&aacute;n quần &aacute;o dễ d&agrave;ng</strong></h2>\r\n\r\n<p><img alt=\"Những yếu tố quan trọng khi viết content bán quần áo\" src=\"https://upos.vn/uploads/files/files/2312/Nhung-yeu-to-quan-trong-khi-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Để tạo được ấn tượng cho kh&aacute;ch h&agrave;ng ngay từ &aacute;nh mắt đầu ti&ecirc;n th&igrave; ti&ecirc;u đề ch&iacute;nh của bạn phải thu h&uacute;t, mới lạ. D&ugrave; nội dung b&agrave;i viết bạn c&oacute; hay như thế n&agrave;o nhưng khi đọc ti&ecirc;u đề ch&iacute;nh xong kh&aacute;ch h&agrave;ng lướt qua v&agrave; kh&ocirc;ng click v&agrave;o b&agrave;i quảng c&aacute;o th&igrave; coi như bạn thất bại.</p>\r\n\r\n<p>Khi m&agrave; ti&ecirc;u đề của bạn hay, hấp dẫn th&igrave; kh&aacute;ch h&agrave;ng sẽ click v&agrave;o b&agrave;i quảng c&aacute;o của bạn. Chỉ như vậy th&ocirc;i th&igrave; coi như bạn đ&atilde; th&agrave;nh c&ocirc;ng 50%, 50% c&ograve;n lại th&igrave; phải xem v&agrave;o nội dung b&agrave;i quảng c&aacute;o như thế n&agrave;o.</p>\r\n\r\n<p>Ng&ocirc;n ngữ trong nội dung b&agrave;i quảng c&aacute;o cần ngắn gọn, s&uacute;c t&iacute;ch, trực chỉ thẳng vấn đề, kh&ocirc;ng l&ograve;ng v&ograve;ng, rườm r&agrave;, d&agrave;i d&ograve;ng. Nhưng ngắn gọn kh&ocirc;ng phải l&agrave; kh&ocirc; khan m&agrave; cần d&ugrave;ng từ ngữ một c&aacute;ch kh&eacute;o l&eacute;o, sinh động để gi&uacute;p người đọc nắm bắt nhanh những g&igrave; bạn đang quảng c&aacute;o, những g&igrave; kh&aacute;ch h&agrave;ng đạt được khi d&ugrave;ng sản phẩm&hellip;đ&oacute; mới l&agrave; c&aacute;ch viết quảng c&aacute;o hiệu quả</p>\r\n\r\n<p>Nội dung b&agrave;i viết cần ghi chất liệu sản phẩm ra sao, m&agrave;u sắc v&agrave; mẫu m&atilde; thế n&agrave;o, kh&aacute;ch h&agrave;ng sẽ nhận được g&igrave; khi mua h&agrave;ng tại shop. Đồng thời, gợi l&ecirc;n những li&ecirc;n tưởng mặc đẹp sau khi d&ugrave;ng sản phẩm để th&ocirc;i th&uacute;c kh&aacute;ch mua h&agrave;ng. B&ecirc;n cạnh đ&oacute; l&agrave; ch&iacute;nh s&aacute;ch, cam kết của cửa h&agrave;ng như thế n&agrave;o.</p>\r\n\r\n<p><strong>&gt;&gt; Đọc th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/khung-gio-dang-bai-ban-hang-online-tren-facebook-tot-nhat.html\">Khung giờ đăng b&agrave;i b&aacute;n h&agrave;ng online tr&ecirc;n Facebook tốt nhất</a></strong></p>\r\n\r\n<p><a name=\"công-thức-viết-content-bán-quần-áo-hay\"></a></p>\r\n\r\n<h2><strong>C&ocirc;ng thức viết content b&aacute;n quần &aacute;o hay</strong></h2>\r\n\r\n<p><img alt=\"Công thức viết content bán quần áo hay\" src=\"https://upos.vn/uploads/files/files/2312/cong-thuc-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Khi đăng content b&aacute;n quần &aacute;o, ch&uacute; &yacute; một số điểm sau để nội dung của bạn trở n&ecirc;n thu h&uacute;t v&agrave; dễ đọc hơn:</p>\r\n\r\n<ul>\r\n	<li>D&ugrave;ng gạch ngang ph&acirc;n t&aacute;ch từng phần.</li>\r\n	<li>Mỗi phần cần c&oacute; th&ecirc;m ti&ecirc;u đề con.</li>\r\n	<li>VIẾT HOA từ muốn l&agrave;m nổi bật.</li>\r\n	<li>Đăng chỉ m&igrave;nh t&ocirc;i để kiểm duyệt sau đ&oacute; mới chuyển sang chế độ Public</li>\r\n	<li>Ch&egrave;n icon: v&aacute;y, &aacute;o, son, m&ocirc;i, phụ kiện ảnh hưởng đến thời trang, trẻ em, ph&aacute;i đẹp&hellip;</li>\r\n	<li>Sử dụng hashtags như: #quanaogiare, #quanaochatluong&hellip;</li>\r\n	<li>Li&ecirc;n tục nhắc đến con số để g&acirc;y ấn tượng cho người mua h&agrave;ng.</li>\r\n	<li>Tuyệt đối kh&ocirc;ng dẫn đường link đến youtube, site c&aacute; nh&acirc;n bởi FB kh&ocirc;ng th&iacute;ch l&ocirc;i k&eacute;o người sử dụng ra nền tảng kh&aacute;c.</li>\r\n	<li>Nếu như muốn ch&egrave;n đường link th&igrave; để dưới phần b&igrave;nh luận v&agrave;o b&aacute;o với người mua h&agrave;ng coi tại ph&acirc;̀n b&igrave;nh luận.</li>\r\n	<li>Facebook ưu ti&ecirc;n clip, do đ&oacute;, khi b&aacute;n quần &aacute;o ch&uacute; trọng sản xuất clip để thu h&uacute;t kh&aacute;ch h&agrave;ng</li>\r\n</ul>\r\n\r\n<p><strong>&gt;&gt; Đọc tiếp:&nbsp;<a href=\"https://upos.vn/vn/details/thac-mac-kinh-doanh-ban-hang-online-de-hay-kho.html\">Thắc mắc kinh doanh: B&aacute;n h&agrave;ng online dễ hay kh&oacute;?</a></strong></p>\r\n\r\n<p><a name=\"những-lưu-ý-khi-viết-content-bán-quần-áo-hiệu-quả\"></a></p>\r\n\r\n<h2><strong>Những lưu &yacute; khi viết content b&aacute;n quần &aacute;o hiệu quả</strong></h2>\r\n\r\n<p>1. Những &yacute; tưởng th&uacute; vị v&agrave; cần thiết: &Yacute; tưởng l&agrave; tr&aacute;i tim của c&aacute;c t&aacute;c phẩm &ndash; những g&igrave; m&agrave; bạn chọn để viết ảnh hưởng rất nhiều đến một b&agrave;i viết hay.</p>\r\n\r\n<p>2. Thực tế v&agrave; logic: Viết g&igrave; cũng được nhưng để thu h&uacute;t người đọc tốt th&igrave; đừng xa rời thực tế, viết dễ hiểu nhưng c&oacute; logic để người đọc cảm được nội dung v&agrave; tin tưởng ch&uacute;ng.</p>\r\n\r\n<p>3. Sắp xếp hợp l&yacute; v&agrave; hiệu quả: Thứ tự của c&aacute;c &yacute; tưởng v&agrave; c&aacute;ch bạn chuyển từ &yacute; tưởng n&agrave;y sang &yacute; tưởng kh&aacute;c một c&aacute;ch hợp l&yacute; để truyền đặt cho người đọc.</p>\r\n\r\n<p>4. Văn phong hợp l&yacute;: văn phong của bạn l&agrave; g&igrave;? l&agrave; nghi&ecirc;m t&uacute;c hay h&agrave;i hước? Th&acirc;n thiện v&agrave; kiểu c&aacute;ch? Van phong l&agrave; sự thể hiện t&iacute;nh c&aacute;ch của người viết th&ocirc;ng qua lối h&agrave;nh văn của bạn v&agrave; điều n&agrave;y cực kỳ quan trọng.</p>\r\n\r\n<p>5. C&acirc;u từ được lựa chọn cụ thể v&agrave; dễ hiểu: T&ugrave;y v&agrave;o nội dung của bạn như thế n&agrave;o để chọn c&acirc;u từ cho ph&ugrave; hợp v&agrave; l&agrave;m người đọc dễ hiểu nhất c&oacute; thể. C&acirc;u từ c&agrave;ng tr&ocirc;i chảy mượt m&agrave; th&igrave; người đọc c&agrave;ng dễ hiểu v&agrave; thu h&uacute;t.</p>\r\n\r\n<p>6. C&aacute;c quy ước viết ch&iacute;nh x&aacute;c: Xem lại c&aacute;ch sử dụng dấu c&acirc;u, ch&iacute;nh tả, ngữ ph&aacute;p v&agrave; những yếu tố kh&aacute;c l&agrave;m cho văn bản nhất qu&aacute;n v&agrave; dễ đọc.</p>\r\n\r\n<p>7. Đối tượng ph&ugrave; hợp: B&agrave;i viết c&oacute; hay đến mấy m&agrave; sai đối tượng mục ti&ecirc;u th&igrave; cũng trở n&ecirc;n v&ocirc; nghĩa. Sẽ c&oacute; người thấy b&agrave;i viết của bạn hay v&agrave; cho rằng n&oacute; ph&ugrave; hợp những cũng c&oacute; người kh&ocirc;ng. N&ecirc;n đ&acirc;y cũng l&agrave; y&ecirc;u tố cần bạn ch&uacute; trọng.</p>\r\n\r\n<p><strong>&gt;&gt; T&igrave;m hiểu th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/cach-dang-bai-ban-hang-tren-facebook-thanh-cong-2021-p1.html\">C&aacute;ch đăng b&agrave;i b&aacute;n h&agrave;ng tr&ecirc;n facebook th&agrave;nh c&ocirc;ng 2021 (P.1)</a></strong></p>', 200000.00, 400000.00, 2, 468, 1, '2024-11-07 05:59:37', '2024-11-11 11:18:38'),
(9, 'Quần jeans skinny cạp cao', 'quan-jeans-skinny-cap-cao', 'PROD-8019', 'products/lhTwV9KfrMpL1U2bmGMqqfPMX9YSsCK5OJf5W4qP.webp', '<p><strong>C&aacute;ch để viết Content b&aacute;n quần &aacute;o hay, ấn tượng</strong></p>\r\n\r\n<p><img alt=\"Cách để viết Content bán quần áo hay, ấn tượng\" src=\"https://upos.vn/uploads/files/files/2312/Cach-de-viet-content-ban-quan-ao-hay-an-tuong.jpg\" /></p>\r\n\r\n<p>Trong lĩnh vực b&aacute;n h&agrave;ng online quần &aacute;o hiện nay, mạng x&atilde; hội l&agrave; k&ecirc;nh b&aacute;n h&agrave;ng kh&ocirc;ng thể thiếu của c&aacute;c chủ shop. Sự cạnh tranh kinh doanh trong lĩnh vực n&agrave;y cũng trở n&ecirc;n ng&agrave;y c&agrave;ng khốc liệt. Do đ&oacute;, để nhận được sự ch&uacute; &yacute; v&agrave; tương t&aacute;c, mua h&agrave;ng của kh&aacute;ch, bạn cần phải trở n&ecirc;n ấn tượng. Người b&aacute;n cần học c&aacute;ch thuyết phục kh&aacute;ch h&agrave;ng qua lời quảng c&aacute;o, h&igrave;nh ảnh quảng c&aacute;o hiệu quả.</p>\r\n\r\n<p>Bạn c&oacute; 3 gi&acirc;y để g&acirc;y ấn tượng đầu ti&ecirc;n để kh&aacute;ch h&agrave;ng dừng lại xem sơ b&agrave;i viết của bạn. Bạn cần nắm được những cốt l&otilde;i khi viết content b&aacute;n quần &aacute;o hay.</p>\r\n\r\n<p><a name=\"những-yếu-tố-cốt-lõi-để-viết-content-bán-quần-áo-dễ-dàng\"></a></p>\r\n\r\n<h2><strong>Những yếu tố cốt l&otilde;i để viết content b&aacute;n quần &aacute;o dễ d&agrave;ng</strong></h2>\r\n\r\n<p><img alt=\"Những yếu tố quan trọng khi viết content bán quần áo\" src=\"https://upos.vn/uploads/files/files/2312/Nhung-yeu-to-quan-trong-khi-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Để tạo được ấn tượng cho kh&aacute;ch h&agrave;ng ngay từ &aacute;nh mắt đầu ti&ecirc;n th&igrave; ti&ecirc;u đề ch&iacute;nh của bạn phải thu h&uacute;t, mới lạ. D&ugrave; nội dung b&agrave;i viết bạn c&oacute; hay như thế n&agrave;o nhưng khi đọc ti&ecirc;u đề ch&iacute;nh xong kh&aacute;ch h&agrave;ng lướt qua v&agrave; kh&ocirc;ng click v&agrave;o b&agrave;i quảng c&aacute;o th&igrave; coi như bạn thất bại.</p>\r\n\r\n<p>Khi m&agrave; ti&ecirc;u đề của bạn hay, hấp dẫn th&igrave; kh&aacute;ch h&agrave;ng sẽ click v&agrave;o b&agrave;i quảng c&aacute;o của bạn. Chỉ như vậy th&ocirc;i th&igrave; coi như bạn đ&atilde; th&agrave;nh c&ocirc;ng 50%, 50% c&ograve;n lại th&igrave; phải xem v&agrave;o nội dung b&agrave;i quảng c&aacute;o như thế n&agrave;o.</p>\r\n\r\n<p>Ng&ocirc;n ngữ trong nội dung b&agrave;i quảng c&aacute;o cần ngắn gọn, s&uacute;c t&iacute;ch, trực chỉ thẳng vấn đề, kh&ocirc;ng l&ograve;ng v&ograve;ng, rườm r&agrave;, d&agrave;i d&ograve;ng. Nhưng ngắn gọn kh&ocirc;ng phải l&agrave; kh&ocirc; khan m&agrave; cần d&ugrave;ng từ ngữ một c&aacute;ch kh&eacute;o l&eacute;o, sinh động để gi&uacute;p người đọc nắm bắt nhanh những g&igrave; bạn đang quảng c&aacute;o, những g&igrave; kh&aacute;ch h&agrave;ng đạt được khi d&ugrave;ng sản phẩm&hellip;đ&oacute; mới l&agrave; c&aacute;ch viết quảng c&aacute;o hiệu quả</p>\r\n\r\n<p>Nội dung b&agrave;i viết cần ghi chất liệu sản phẩm ra sao, m&agrave;u sắc v&agrave; mẫu m&atilde; thế n&agrave;o, kh&aacute;ch h&agrave;ng sẽ nhận được g&igrave; khi mua h&agrave;ng tại shop. Đồng thời, gợi l&ecirc;n những li&ecirc;n tưởng mặc đẹp sau khi d&ugrave;ng sản phẩm để th&ocirc;i th&uacute;c kh&aacute;ch mua h&agrave;ng. B&ecirc;n cạnh đ&oacute; l&agrave; ch&iacute;nh s&aacute;ch, cam kết của cửa h&agrave;ng như thế n&agrave;o.</p>\r\n\r\n<p><strong>&gt;&gt; Đọc th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/khung-gio-dang-bai-ban-hang-online-tren-facebook-tot-nhat.html\">Khung giờ đăng b&agrave;i b&aacute;n h&agrave;ng online tr&ecirc;n Facebook tốt nhất</a></strong></p>\r\n\r\n<p><a name=\"công-thức-viết-content-bán-quần-áo-hay\"></a></p>\r\n\r\n<h2><strong>C&ocirc;ng thức viết content b&aacute;n quần &aacute;o hay</strong></h2>\r\n\r\n<p><img alt=\"Công thức viết content bán quần áo hay\" src=\"https://upos.vn/uploads/files/files/2312/cong-thuc-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Khi đăng content b&aacute;n quần &aacute;o, ch&uacute; &yacute; một số điểm sau để nội dung của bạn trở n&ecirc;n thu h&uacute;t v&agrave; dễ đọc hơn:</p>\r\n\r\n<ul>\r\n	<li>D&ugrave;ng gạch ngang ph&acirc;n t&aacute;ch từng phần.</li>\r\n	<li>Mỗi phần cần c&oacute; th&ecirc;m ti&ecirc;u đề con.</li>\r\n	<li>VIẾT HOA từ muốn l&agrave;m nổi bật.</li>\r\n	<li>Đăng chỉ m&igrave;nh t&ocirc;i để kiểm duyệt sau đ&oacute; mới chuyển sang chế độ Public</li>\r\n	<li>Ch&egrave;n icon: v&aacute;y, &aacute;o, son, m&ocirc;i, phụ kiện ảnh hưởng đến thời trang, trẻ em, ph&aacute;i đẹp&hellip;</li>\r\n	<li>Sử dụng hashtags như: #quanaogiare, #quanaochatluong&hellip;</li>\r\n	<li>Li&ecirc;n tục nhắc đến con số để g&acirc;y ấn tượng cho người mua h&agrave;ng.</li>\r\n	<li>Tuyệt đối kh&ocirc;ng dẫn đường link đến youtube, site c&aacute; nh&acirc;n bởi FB kh&ocirc;ng th&iacute;ch l&ocirc;i k&eacute;o người sử dụng ra nền tảng kh&aacute;c.</li>\r\n	<li>Nếu như muốn ch&egrave;n đường link th&igrave; để dưới phần b&igrave;nh luận v&agrave;o b&aacute;o với người mua h&agrave;ng coi tại ph&acirc;̀n b&igrave;nh luận.</li>\r\n	<li>Facebook ưu ti&ecirc;n clip, do đ&oacute;, khi b&aacute;n quần &aacute;o ch&uacute; trọng sản xuất clip để thu h&uacute;t kh&aacute;ch h&agrave;ng</li>\r\n</ul>\r\n\r\n<p><strong>&gt;&gt; Đọc tiếp:&nbsp;<a href=\"https://upos.vn/vn/details/thac-mac-kinh-doanh-ban-hang-online-de-hay-kho.html\">Thắc mắc kinh doanh: B&aacute;n h&agrave;ng online dễ hay kh&oacute;?</a></strong></p>\r\n\r\n<p><a name=\"những-lưu-ý-khi-viết-content-bán-quần-áo-hiệu-quả\"></a></p>\r\n\r\n<h2><strong>Những lưu &yacute; khi viết content b&aacute;n quần &aacute;o hiệu quả</strong></h2>\r\n\r\n<p>1. Những &yacute; tưởng th&uacute; vị v&agrave; cần thiết: &Yacute; tưởng l&agrave; tr&aacute;i tim của c&aacute;c t&aacute;c phẩm &ndash; những g&igrave; m&agrave; bạn chọn để viết ảnh hưởng rất nhiều đến một b&agrave;i viết hay.</p>\r\n\r\n<p>2. Thực tế v&agrave; logic: Viết g&igrave; cũng được nhưng để thu h&uacute;t người đọc tốt th&igrave; đừng xa rời thực tế, viết dễ hiểu nhưng c&oacute; logic để người đọc cảm được nội dung v&agrave; tin tưởng ch&uacute;ng.</p>\r\n\r\n<p>3. Sắp xếp hợp l&yacute; v&agrave; hiệu quả: Thứ tự của c&aacute;c &yacute; tưởng v&agrave; c&aacute;ch bạn chuyển từ &yacute; tưởng n&agrave;y sang &yacute; tưởng kh&aacute;c một c&aacute;ch hợp l&yacute; để truyền đặt cho người đọc.</p>\r\n\r\n<p>4. Văn phong hợp l&yacute;: văn phong của bạn l&agrave; g&igrave;? l&agrave; nghi&ecirc;m t&uacute;c hay h&agrave;i hước? Th&acirc;n thiện v&agrave; kiểu c&aacute;ch? Van phong l&agrave; sự thể hiện t&iacute;nh c&aacute;ch của người viết th&ocirc;ng qua lối h&agrave;nh văn của bạn v&agrave; điều n&agrave;y cực kỳ quan trọng.</p>\r\n\r\n<p>5. C&acirc;u từ được lựa chọn cụ thể v&agrave; dễ hiểu: T&ugrave;y v&agrave;o nội dung của bạn như thế n&agrave;o để chọn c&acirc;u từ cho ph&ugrave; hợp v&agrave; l&agrave;m người đọc dễ hiểu nhất c&oacute; thể. C&acirc;u từ c&agrave;ng tr&ocirc;i chảy mượt m&agrave; th&igrave; người đọc c&agrave;ng dễ hiểu v&agrave; thu h&uacute;t.</p>\r\n\r\n<p>6. C&aacute;c quy ước viết ch&iacute;nh x&aacute;c: Xem lại c&aacute;ch sử dụng dấu c&acirc;u, ch&iacute;nh tả, ngữ ph&aacute;p v&agrave; những yếu tố kh&aacute;c l&agrave;m cho văn bản nhất qu&aacute;n v&agrave; dễ đọc.</p>\r\n\r\n<p>7. Đối tượng ph&ugrave; hợp: B&agrave;i viết c&oacute; hay đến mấy m&agrave; sai đối tượng mục ti&ecirc;u th&igrave; cũng trở n&ecirc;n v&ocirc; nghĩa. Sẽ c&oacute; người thấy b&agrave;i viết của bạn hay v&agrave; cho rằng n&oacute; ph&ugrave; hợp những cũng c&oacute; người kh&ocirc;ng. N&ecirc;n đ&acirc;y cũng l&agrave; y&ecirc;u tố cần bạn ch&uacute; trọng.</p>\r\n\r\n<p><strong>&gt;&gt; T&igrave;m hiểu th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/cach-dang-bai-ban-hang-tren-facebook-thanh-cong-2021-p1.html\">C&aacute;ch đăng b&agrave;i b&aacute;n h&agrave;ng tr&ecirc;n facebook th&agrave;nh c&ocirc;ng 2021 (P.1)</a></strong></p>', 380000.00, 450000.00, 3, 813, 1, '2024-11-07 05:59:37', '2024-11-12 08:22:26'),
(10, 'Đầm suông thanh lịch', 'dam-suong-thanh-lich', 'PROD-1409', 'products/yq8FOrbwqcKcv3U7DKEbDtonbE5vOiatVBlOi0q8.webp', '<p><strong>C&aacute;ch để viết Content b&aacute;n quần &aacute;o hay, ấn tượng</strong></p>\r\n\r\n<p><img alt=\"Cách để viết Content bán quần áo hay, ấn tượng\" src=\"https://upos.vn/uploads/files/files/2312/Cach-de-viet-content-ban-quan-ao-hay-an-tuong.jpg\" /></p>\r\n\r\n<p>Trong lĩnh vực b&aacute;n h&agrave;ng online quần &aacute;o hiện nay, mạng x&atilde; hội l&agrave; k&ecirc;nh b&aacute;n h&agrave;ng kh&ocirc;ng thể thiếu của c&aacute;c chủ shop. Sự cạnh tranh kinh doanh trong lĩnh vực n&agrave;y cũng trở n&ecirc;n ng&agrave;y c&agrave;ng khốc liệt. Do đ&oacute;, để nhận được sự ch&uacute; &yacute; v&agrave; tương t&aacute;c, mua h&agrave;ng của kh&aacute;ch, bạn cần phải trở n&ecirc;n ấn tượng. Người b&aacute;n cần học c&aacute;ch thuyết phục kh&aacute;ch h&agrave;ng qua lời quảng c&aacute;o, h&igrave;nh ảnh quảng c&aacute;o hiệu quả.</p>\r\n\r\n<p>Bạn c&oacute; 3 gi&acirc;y để g&acirc;y ấn tượng đầu ti&ecirc;n để kh&aacute;ch h&agrave;ng dừng lại xem sơ b&agrave;i viết của bạn. Bạn cần nắm được những cốt l&otilde;i khi viết content b&aacute;n quần &aacute;o hay.</p>\r\n\r\n<p><a name=\"những-yếu-tố-cốt-lõi-để-viết-content-bán-quần-áo-dễ-dàng\"></a></p>\r\n\r\n<h2><strong>Những yếu tố cốt l&otilde;i để viết content b&aacute;n quần &aacute;o dễ d&agrave;ng</strong></h2>\r\n\r\n<p><img alt=\"Những yếu tố quan trọng khi viết content bán quần áo\" src=\"https://upos.vn/uploads/files/files/2312/Nhung-yeu-to-quan-trong-khi-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Để tạo được ấn tượng cho kh&aacute;ch h&agrave;ng ngay từ &aacute;nh mắt đầu ti&ecirc;n th&igrave; ti&ecirc;u đề ch&iacute;nh của bạn phải thu h&uacute;t, mới lạ. D&ugrave; nội dung b&agrave;i viết bạn c&oacute; hay như thế n&agrave;o nhưng khi đọc ti&ecirc;u đề ch&iacute;nh xong kh&aacute;ch h&agrave;ng lướt qua v&agrave; kh&ocirc;ng click v&agrave;o b&agrave;i quảng c&aacute;o th&igrave; coi như bạn thất bại.</p>\r\n\r\n<p>Khi m&agrave; ti&ecirc;u đề của bạn hay, hấp dẫn th&igrave; kh&aacute;ch h&agrave;ng sẽ click v&agrave;o b&agrave;i quảng c&aacute;o của bạn. Chỉ như vậy th&ocirc;i th&igrave; coi như bạn đ&atilde; th&agrave;nh c&ocirc;ng 50%, 50% c&ograve;n lại th&igrave; phải xem v&agrave;o nội dung b&agrave;i quảng c&aacute;o như thế n&agrave;o.</p>\r\n\r\n<p>Ng&ocirc;n ngữ trong nội dung b&agrave;i quảng c&aacute;o cần ngắn gọn, s&uacute;c t&iacute;ch, trực chỉ thẳng vấn đề, kh&ocirc;ng l&ograve;ng v&ograve;ng, rườm r&agrave;, d&agrave;i d&ograve;ng. Nhưng ngắn gọn kh&ocirc;ng phải l&agrave; kh&ocirc; khan m&agrave; cần d&ugrave;ng từ ngữ một c&aacute;ch kh&eacute;o l&eacute;o, sinh động để gi&uacute;p người đọc nắm bắt nhanh những g&igrave; bạn đang quảng c&aacute;o, những g&igrave; kh&aacute;ch h&agrave;ng đạt được khi d&ugrave;ng sản phẩm&hellip;đ&oacute; mới l&agrave; c&aacute;ch viết quảng c&aacute;o hiệu quả</p>\r\n\r\n<p>Nội dung b&agrave;i viết cần ghi chất liệu sản phẩm ra sao, m&agrave;u sắc v&agrave; mẫu m&atilde; thế n&agrave;o, kh&aacute;ch h&agrave;ng sẽ nhận được g&igrave; khi mua h&agrave;ng tại shop. Đồng thời, gợi l&ecirc;n những li&ecirc;n tưởng mặc đẹp sau khi d&ugrave;ng sản phẩm để th&ocirc;i th&uacute;c kh&aacute;ch mua h&agrave;ng. B&ecirc;n cạnh đ&oacute; l&agrave; ch&iacute;nh s&aacute;ch, cam kết của cửa h&agrave;ng như thế n&agrave;o.</p>\r\n\r\n<p><strong>&gt;&gt; Đọc th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/khung-gio-dang-bai-ban-hang-online-tren-facebook-tot-nhat.html\">Khung giờ đăng b&agrave;i b&aacute;n h&agrave;ng online tr&ecirc;n Facebook tốt nhất</a></strong></p>\r\n\r\n<p><a name=\"công-thức-viết-content-bán-quần-áo-hay\"></a></p>\r\n\r\n<h2><strong>C&ocirc;ng thức viết content b&aacute;n quần &aacute;o hay</strong></h2>\r\n\r\n<p><img alt=\"Công thức viết content bán quần áo hay\" src=\"https://upos.vn/uploads/files/files/2312/cong-thuc-viet-content-ban-quan-ao.jpg\" /></p>\r\n\r\n<p>Khi đăng content b&aacute;n quần &aacute;o, ch&uacute; &yacute; một số điểm sau để nội dung của bạn trở n&ecirc;n thu h&uacute;t v&agrave; dễ đọc hơn:</p>\r\n\r\n<ul>\r\n	<li>D&ugrave;ng gạch ngang ph&acirc;n t&aacute;ch từng phần.</li>\r\n	<li>Mỗi phần cần c&oacute; th&ecirc;m ti&ecirc;u đề con.</li>\r\n	<li>VIẾT HOA từ muốn l&agrave;m nổi bật.</li>\r\n	<li>Đăng chỉ m&igrave;nh t&ocirc;i để kiểm duyệt sau đ&oacute; mới chuyển sang chế độ Public</li>\r\n	<li>Ch&egrave;n icon: v&aacute;y, &aacute;o, son, m&ocirc;i, phụ kiện ảnh hưởng đến thời trang, trẻ em, ph&aacute;i đẹp&hellip;</li>\r\n	<li>Sử dụng hashtags như: #quanaogiare, #quanaochatluong&hellip;</li>\r\n	<li>Li&ecirc;n tục nhắc đến con số để g&acirc;y ấn tượng cho người mua h&agrave;ng.</li>\r\n	<li>Tuyệt đối kh&ocirc;ng dẫn đường link đến youtube, site c&aacute; nh&acirc;n bởi FB kh&ocirc;ng th&iacute;ch l&ocirc;i k&eacute;o người sử dụng ra nền tảng kh&aacute;c.</li>\r\n	<li>Nếu như muốn ch&egrave;n đường link th&igrave; để dưới phần b&igrave;nh luận v&agrave;o b&aacute;o với người mua h&agrave;ng coi tại ph&acirc;̀n b&igrave;nh luận.</li>\r\n	<li>Facebook ưu ti&ecirc;n clip, do đ&oacute;, khi b&aacute;n quần &aacute;o ch&uacute; trọng sản xuất clip để thu h&uacute;t kh&aacute;ch h&agrave;ng</li>\r\n</ul>\r\n\r\n<p><strong>&gt;&gt; Đọc tiếp:&nbsp;<a href=\"https://upos.vn/vn/details/thac-mac-kinh-doanh-ban-hang-online-de-hay-kho.html\">Thắc mắc kinh doanh: B&aacute;n h&agrave;ng online dễ hay kh&oacute;?</a></strong></p>\r\n\r\n<p><a name=\"những-lưu-ý-khi-viết-content-bán-quần-áo-hiệu-quả\"></a></p>\r\n\r\n<h2><strong>Những lưu &yacute; khi viết content b&aacute;n quần &aacute;o hiệu quả</strong></h2>\r\n\r\n<p>1. Những &yacute; tưởng th&uacute; vị v&agrave; cần thiết: &Yacute; tưởng l&agrave; tr&aacute;i tim của c&aacute;c t&aacute;c phẩm &ndash; những g&igrave; m&agrave; bạn chọn để viết ảnh hưởng rất nhiều đến một b&agrave;i viết hay.</p>\r\n\r\n<p>2. Thực tế v&agrave; logic: Viết g&igrave; cũng được nhưng để thu h&uacute;t người đọc tốt th&igrave; đừng xa rời thực tế, viết dễ hiểu nhưng c&oacute; logic để người đọc cảm được nội dung v&agrave; tin tưởng ch&uacute;ng.</p>\r\n\r\n<p>3. Sắp xếp hợp l&yacute; v&agrave; hiệu quả: Thứ tự của c&aacute;c &yacute; tưởng v&agrave; c&aacute;ch bạn chuyển từ &yacute; tưởng n&agrave;y sang &yacute; tưởng kh&aacute;c một c&aacute;ch hợp l&yacute; để truyền đặt cho người đọc.</p>\r\n\r\n<p>4. Văn phong hợp l&yacute;: văn phong của bạn l&agrave; g&igrave;? l&agrave; nghi&ecirc;m t&uacute;c hay h&agrave;i hước? Th&acirc;n thiện v&agrave; kiểu c&aacute;ch? Van phong l&agrave; sự thể hiện t&iacute;nh c&aacute;ch của người viết th&ocirc;ng qua lối h&agrave;nh văn của bạn v&agrave; điều n&agrave;y cực kỳ quan trọng.</p>\r\n\r\n<p>5. C&acirc;u từ được lựa chọn cụ thể v&agrave; dễ hiểu: T&ugrave;y v&agrave;o nội dung của bạn như thế n&agrave;o để chọn c&acirc;u từ cho ph&ugrave; hợp v&agrave; l&agrave;m người đọc dễ hiểu nhất c&oacute; thể. C&acirc;u từ c&agrave;ng tr&ocirc;i chảy mượt m&agrave; th&igrave; người đọc c&agrave;ng dễ hiểu v&agrave; thu h&uacute;t.</p>\r\n\r\n<p>6. C&aacute;c quy ước viết ch&iacute;nh x&aacute;c: Xem lại c&aacute;ch sử dụng dấu c&acirc;u, ch&iacute;nh tả, ngữ ph&aacute;p v&agrave; những yếu tố kh&aacute;c l&agrave;m cho văn bản nhất qu&aacute;n v&agrave; dễ đọc.</p>\r\n\r\n<p>7. Đối tượng ph&ugrave; hợp: B&agrave;i viết c&oacute; hay đến mấy m&agrave; sai đối tượng mục ti&ecirc;u th&igrave; cũng trở n&ecirc;n v&ocirc; nghĩa. Sẽ c&oacute; người thấy b&agrave;i viết của bạn hay v&agrave; cho rằng n&oacute; ph&ugrave; hợp những cũng c&oacute; người kh&ocirc;ng. N&ecirc;n đ&acirc;y cũng l&agrave; y&ecirc;u tố cần bạn ch&uacute; trọng.</p>\r\n\r\n<p><strong>&gt;&gt; T&igrave;m hiểu th&ecirc;m:&nbsp;<a href=\"https://upos.vn/vn/details/cach-dang-bai-ban-hang-tren-facebook-thanh-cong-2021-p1.html\">C&aacute;ch đăng b&agrave;i b&aacute;n h&agrave;ng tr&ecirc;n facebook th&agrave;nh c&ocirc;ng 2021 (P.1)</a></strong></p>', 300000.00, 500000.00, 4, 897, 1, '2024-11-07 05:59:37', '2024-11-12 07:38:15');

-- --------------------------------------------------------

--
-- Table structure for table `product_galleries`
--

CREATE TABLE `product_galleries` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_galleries`
--

INSERT INTO `product_galleries` (`id`, `product_id`, `image`, `created_at`, `updated_at`) VALUES
(31, 10, 'product_galleries/eiftnRBWBLZz09Jc7bBIpiQKljPlS4teuI2owKaC.webp', '2024-11-11 10:51:18', '2024-11-11 10:51:18'),
(32, 10, 'product_galleries/O674SSD1DxS9wGxYYriRUB4ANR2Kgxn5mYqBZzev.webp', '2024-11-11 10:51:18', '2024-11-11 10:51:18'),
(33, 10, 'product_galleries/gcHZGZUOT1H7cWRzgyeAigPf4r4oFgXIkK7RDJsj.webp', '2024-11-11 10:51:18', '2024-11-11 10:51:18'),
(34, 10, 'product_galleries/rMDmhC4NlvD3rklPeWMNif49n6aX6GiIxC0dZzv5.webp', '2024-11-11 10:51:18', '2024-11-11 10:51:18'),
(35, 5, 'product_galleries/zeDaSJGeAaaRy4LSaBRjEyMpQCham0cSxpSQc0t6.webp', '2024-11-11 11:16:55', '2024-11-11 11:16:55'),
(36, 5, 'product_galleries/wGP0YdgiHIg7Cq20nynlZnC2Lv0x1AvUBD2qg0p2.webp', '2024-11-11 11:16:55', '2024-11-11 11:16:55'),
(37, 5, 'product_galleries/Cuchx3IVHRu58WqIXfzulluMAt8k1n6nJKtDp4t2.webp', '2024-11-11 11:16:55', '2024-11-11 11:16:55'),
(38, 5, 'product_galleries/jRDb35sz7rt9TBXY3Cq9GQvQVlOPeZIvVEZH41sr.webp', '2024-11-11 11:16:55', '2024-11-11 11:16:55'),
(39, 8, 'product_galleries/mhFR6eHTpss4glUlQgWjemiR7qhhJl7c4BvqhZFC.webp', '2024-11-11 11:18:38', '2024-11-11 11:18:38'),
(40, 8, 'product_galleries/5vZbz0kX6hpXmIU9uAjyOtgGCN9f0B3XiYuQj5yU.webp', '2024-11-11 11:18:38', '2024-11-11 11:18:38'),
(41, 8, 'product_galleries/ibXTo1RF7CuOB9G1BON31WVUxCDCUgOW8Hr6vE0O.webp', '2024-11-11 11:18:38', '2024-11-11 11:18:38'),
(42, 8, 'product_galleries/ShJiUiuRMQlDG1kbVDmCuP5OMMyy2jUGmBHklOdi.webp', '2024-11-11 11:18:38', '2024-11-11 11:18:38'),
(43, 6, 'product_galleries/AQWbVv8RUQ7tZ6aamd3WMGyAVxlClhyR9w9bCjs2.webp', '2024-11-11 11:22:49', '2024-11-11 11:22:49'),
(44, 6, 'product_galleries/XK3r60FIyjOZLJ8XtyfbDlpowEZEof7qH4rqP9ae.webp', '2024-11-11 11:22:49', '2024-11-11 11:22:49'),
(45, 6, 'product_galleries/ioTepJc0KOdqpBpnFVqjVNcSoU0iVfCtv9BO5EzG.webp', '2024-11-11 11:22:49', '2024-11-11 11:22:49'),
(46, 6, 'product_galleries/n5wMxs5kZ8mO5vb9HYA7fCZDeYu6BRfzZ8rMovg5.webp', '2024-11-11 11:22:49', '2024-11-11 11:22:49'),
(47, 4, 'product_galleries/xW9ERXz0yP17yuMAljysyxwR66MJ4bS8AsM5qC8l.webp', '2024-11-11 11:25:50', '2024-11-11 11:25:50'),
(48, 4, 'product_galleries/8JnOt7XtOMnNbniDdQOxeeGNV0vxhUEoyQ1b7g7c.webp', '2024-11-11 11:25:50', '2024-11-11 11:25:50'),
(49, 4, 'product_galleries/vBaU81LJubvnW1hDsG4lbNVLqR65oWoI1ZbENoLr.webp', '2024-11-11 11:25:50', '2024-11-11 11:25:50'),
(50, 4, 'product_galleries/O8emkZhR5OdMxdtZ3qahkpx0IBJYMhIXV5PzEHNl.webp', '2024-11-11 11:25:50', '2024-11-11 11:25:50'),
(51, 3, 'product_galleries/Oi2QqnZroHkPqYTAaO7mJLFUs4bNEkuiWcCrp1in.webp', '2024-11-11 11:27:54', '2024-11-11 11:27:54'),
(52, 3, 'product_galleries/v2vHDIjXGPgPBY73x3V4wVaETuoTHkuYN6liMdne.webp', '2024-11-11 11:27:54', '2024-11-11 11:27:54'),
(53, 3, 'product_galleries/Gd1YjlAI99npTCu7gfwoQfwUL7CKT04ZB3oiXyMK.webp', '2024-11-11 11:27:54', '2024-11-11 11:27:54'),
(54, 3, 'product_galleries/Iq6yHj17RSa5wjAvKfk4VrlrhI8jImEhpty3ypYP.webp', '2024-11-11 11:27:54', '2024-11-11 11:27:54'),
(55, 9, 'product_galleries/acuj1IdtK6LXaQ59Srzwv9zKuUmxhnxaY6sDFGO0.webp', '2024-11-11 11:29:10', '2024-11-11 11:29:10'),
(56, 9, 'product_galleries/EdyEipj3cgUNU9JmUYML9PBRWy0WrIf9KPsLmIIn.webp', '2024-11-11 11:29:10', '2024-11-11 11:29:10'),
(57, 9, 'product_galleries/RgPbgGTJP4zcHqW7i5xUb95r6hqmfG92AoBXc7xg.webp', '2024-11-11 11:29:10', '2024-11-11 11:29:10'),
(58, 9, 'product_galleries/vmXLFvKSQpCZYZIYwXDtRj5ACzuPpmHL0mcOEf5W.webp', '2024-11-11 11:29:10', '2024-11-11 11:29:10'),
(59, 7, 'product_galleries/FrFl1a89jttwJsgBjpCsjjoUPjNuwYBGSU1yrLMV.webp', '2024-11-11 11:30:24', '2024-11-11 11:30:24'),
(60, 7, 'product_galleries/ebWEstHxNOekZqG20YLXFZeBLzRJJQQDOLhd6tJC.webp', '2024-11-11 11:30:24', '2024-11-11 11:30:24'),
(61, 7, 'product_galleries/0H8elpVI7vB9w5zmVgw81r3wpz0M7Bj0clUe4EaV.webp', '2024-11-11 11:30:24', '2024-11-11 11:30:24'),
(62, 7, 'product_galleries/xL1qMiCGrvopZuITo9LZabsSxCYVBzGgONN9lJDE.webp', '2024-11-11 11:30:24', '2024-11-11 11:30:24'),
(63, 2, 'product_galleries/zMxW3Dflvo9pUNh1Diw1xFB0Jkpx2VG7jKlL8AmP.webp', '2024-11-11 11:32:04', '2024-11-11 11:32:04'),
(64, 2, 'product_galleries/LAJ7RHb0gORRCglry8TgG82w6nG42DuUJrj0r6z6.webp', '2024-11-11 11:32:04', '2024-11-11 11:32:04'),
(65, 2, 'product_galleries/XOfbl6tI3Zyna7nUsDLnBd19C2tYKLHOScCBzzxk.webp', '2024-11-11 11:32:04', '2024-11-11 11:32:04'),
(66, 2, 'product_galleries/tlBH5x2c6e7BAJSSl90sUhQsAxr4JyqVseGy2Wls.webp', '2024-11-11 11:32:04', '2024-11-11 11:32:04'),
(67, 1, 'product_galleries/OOiUThfdG1Oau2t8Vv0ZevAoNpj5so0mFgXHkpdp.webp', '2024-11-11 11:33:05', '2024-11-11 11:33:05'),
(68, 1, 'product_galleries/OgfehGOb3qW2R71CZqnqFDxh2WBqI1quN20tzBej.webp', '2024-11-11 11:33:05', '2024-11-11 11:33:05'),
(69, 1, 'product_galleries/TMrAHdxCcNDxyveoq8a9LDlwANWYAXjgZogwmSns.webp', '2024-11-11 11:33:05', '2024-11-11 11:33:05'),
(70, 1, 'product_galleries/gSmtzaO8gpitO0KbMVvtKR1gL44cQKmLgikPc73v.webp', '2024-11-11 11:33:05', '2024-11-11 11:33:05');

-- --------------------------------------------------------

--
-- Table structure for table `product_variants`
--

CREATE TABLE `product_variants` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `size_id` bigint UNSIGNED NOT NULL,
  `color_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL DEFAULT '0',
  `price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `price_sale` decimal(10,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_variants`
--

INSERT INTO `product_variants` (`id`, `product_id`, `size_id`, `color_id`, `quantity`, `price`, `price_sale`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 4, 5, 350000.00, 320000.00, '2024-11-07 05:59:37', '2024-11-11 11:33:05'),
(2, 1, 4, 5, 3, 550000.00, 500000.00, '2024-11-07 05:59:37', '2024-11-11 11:33:05'),
(3, 2, 2, 3, 37, 450000.00, 410000.00, '2024-11-07 05:59:38', '2024-11-11 11:32:04'),
(4, 2, 3, 3, 75, 500000.00, 450000.00, '2024-11-07 05:59:38', '2024-11-11 11:32:04'),
(5, 3, 1, 3, 45, 650000.00, 600000.00, '2024-11-07 05:59:38', '2024-11-11 11:27:54'),
(6, 3, 2, 2, 81, 950000.00, 900000.00, '2024-11-07 05:59:38', '2024-11-11 11:27:54'),
(7, 4, 2, 2, 94, 450000.00, 400000.00, '2024-11-07 05:59:38', '2024-11-11 11:26:24'),
(8, 4, 4, 5, 59, 650000.00, 600000.00, '2024-11-07 05:59:38', '2024-11-11 11:26:24'),
(9, 5, 3, 1, 8, 150000.00, 100000.00, '2024-11-07 05:59:38', '2024-11-11 11:16:55'),
(10, 5, 5, 5, 100, 200000.00, 160000.00, '2024-11-07 05:59:38', '2024-11-11 11:16:55'),
(11, 6, 4, 1, 46, 350000.00, 300000.00, '2024-11-07 05:59:38', '2024-11-11 11:26:15'),
(12, 6, 5, 1, 41, 650000.00, 600000.00, '2024-11-07 05:59:38', '2024-11-11 11:26:15'),
(13, 7, 4, 4, 76, 250000.00, 210000.00, '2024-11-07 05:59:38', '2024-11-11 11:30:24'),
(14, 7, 5, 5, 40, 350000.00, 300000.00, '2024-11-07 05:59:38', '2024-11-11 11:30:24'),
(15, 8, 2, 1, 46, 500000.00, 400000.00, '2024-11-07 05:59:38', '2024-11-11 11:18:38'),
(16, 8, 1, 2, 57, 250000.00, 200000.00, '2024-11-07 05:59:38', '2024-11-11 11:18:38'),
(17, 9, 4, 4, 68, 500000.00, 450000.00, '2024-11-07 05:59:38', '2024-11-11 11:29:10'),
(18, 9, 3, 5, 37, 400000.00, 380000.00, '2024-11-07 05:59:38', '2024-11-11 11:29:10'),
(20, 10, 4, 3, 90, 600000.00, 500000.00, '2024-11-07 05:59:38', '2024-11-11 10:51:18'),
(21, 10, 1, 3, 72, 400000.00, 300000.00, '2024-11-11 10:51:18', '2024-11-11 10:51:18');

-- --------------------------------------------------------

--
-- Table structure for table `sizes`
--

CREATE TABLE `sizes` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sizes`
--

INSERT INTO `sizes` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'XXL', '2024-11-07 05:58:03', '2024-11-11 11:07:21'),
(2, 'XL', '2024-11-07 05:58:03', '2024-11-11 11:07:13'),
(3, 'L', '2024-11-07 05:58:03', '2024-11-11 11:07:04'),
(4, 'M', '2024-11-07 05:58:03', '2024-11-11 11:06:56'),
(5, 'S', '2024-11-07 05:58:03', '2024-11-11 11:06:47');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `email_verification_expires_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('0','1','2') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `address`, `phone`, `image`, `email_verified_at`, `email_verification_expires_at`, `password`, `role`, `is_active`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Ms. Twila Rodriguez', 'xwolf@example.org', 'Tòa nhà FPT Polytechnic - P. Trịnh Văn Bô - Xuân Phương - Nam Từ Liêm', '0986116701', 'users/ShitmjvnLCN8YD5ot6GXE9vKBj8ikSFEFoM4QOSb.jpg', '2024-11-01 12:20:35', '2025-02-23 20:19:33', '$2y$12$qvwwdS5hRppA2CYl95je8etCmbhhYP1d25GB0GnPu1IT.mP3kSTI6', '2', 1, '0Aq5qLirOHbANLvtpTnXkKgTqPQKbBtyh2MO3aDvMDsXwGXupHxlSDM9jeTK', '2024-11-07 05:58:13', '2024-11-12 06:42:50'),
(2, 'Karson Connelly', 'mante.elva@example.org', '779 Rau Cove\nDaughertyborough, VT 11889-6805', NULL, NULL, '2015-01-16 09:16:06', NULL, '$2y$12$p6Vbf1.vEpG2UjYViWi0LOPh1/SOK6ES1oarBfqqzzkAKxLdML/rG', '1', 1, '2dmI5RqZ6r', '2024-11-07 05:58:13', '2024-11-07 05:58:13'),
(3, 'Mr. Waino Rogahn PhD', 'glennie.hoeger@example.org', '71505 Elinore Divide Apt. 748\nNew Vicentefort, KY 84766-4422', '1-458-476-9683', NULL, NULL, NULL, '$2y$12$p6Vbf1.vEpG2UjYViWi0LOPh1/SOK6ES1oarBfqqzzkAKxLdML/rG', '0', 1, 'FEtsaOY4mC', '2024-11-07 05:58:13', '2024-11-08 07:20:21'),
(4, 'Mr. Arnaldo Spinka DVM', 'hill.zakary@example.org', '63730 Isaac Locks\nHerzogside, SC 12342', '+19513527720', NULL, NULL, '2024-12-02 12:16:21', '$2y$12$p6Vbf1.vEpG2UjYViWi0LOPh1/SOK6ES1oarBfqqzzkAKxLdML/rG', '0', 1, '6SHsiVn4cC', '2024-11-07 05:58:13', '2024-11-08 07:20:21'),
(5, 'Mr. Lourdes Ferry', 'snienow@example.net', NULL, NULL, NULL, '1998-09-28 17:12:57', NULL, '$2y$12$p6Vbf1.vEpG2UjYViWi0LOPh1/SOK6ES1oarBfqqzzkAKxLdML/rG', '1', 1, 'De4G5SxaGz', '2024-11-07 05:58:13', '2024-11-07 05:58:13'),
(6, 'Audreanne Padberg', 'ray.boehm@example.org', '88855 Bahringer Loaf\nHahntown, MS 57044', NULL, NULL, NULL, NULL, '$2y$12$p6Vbf1.vEpG2UjYViWi0LOPh1/SOK6ES1oarBfqqzzkAKxLdML/rG', '2', 1, 'sGBOug7YEt', '2024-11-07 05:58:13', '2024-11-07 05:58:13'),
(7, 'Patsy Nienow', 'daphnee.cummerata@example.com', NULL, '+19863178590', NULL, NULL, NULL, '$2y$12$p6Vbf1.vEpG2UjYViWi0LOPh1/SOK6ES1oarBfqqzzkAKxLdML/rG', '2', 1, '3xaDpsEQ5m', '2024-11-07 05:58:13', '2024-11-07 05:58:13'),
(8, 'Miss Lilyan Leuschke III', 'hand.lane@example.com', NULL, NULL, NULL, NULL, NULL, '$2y$12$p6Vbf1.vEpG2UjYViWi0LOPh1/SOK6ES1oarBfqqzzkAKxLdML/rG', '1', 1, 'dCkdEqYs2J', '2024-11-07 05:58:13', '2024-11-07 05:58:13'),
(9, 'Miss Emelie Stark', 'robert.wisoky@example.org', '56511 Floy Curve\nKingmouth, AZ 25983-5121', NULL, NULL, NULL, '2025-08-03 16:00:17', '$2y$12$p6Vbf1.vEpG2UjYViWi0LOPh1/SOK6ES1oarBfqqzzkAKxLdML/rG', '2', 1, 'aNXzUjLoLU', '2024-11-07 05:58:13', '2024-11-07 05:58:13'),
(10, 'Prof. Kattie Gusikowski MD', 'eliza91@example.com', NULL, '872-579-2617', NULL, NULL, NULL, '$2y$12$p6Vbf1.vEpG2UjYViWi0LOPh1/SOK6ES1oarBfqqzzkAKxLdML/rG', '0', 1, 'WhxZzUHsja', '2024-11-07 05:58:13', '2024-11-08 07:20:21'),
(14, 'Dương Thảo', 'duongthao0167@gmail.com', NULL, NULL, NULL, '2024-11-12 07:40:39', '2024-11-12 08:10:14', '$2y$12$DAc9cylkXQ00Op2TG2fn7O.L/vkPDm/iOTptgXez1m5yiqeDlLLLK', '0', 1, NULL, '2024-11-12 07:40:14', '2024-11-12 07:40:39');

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `quantity` int NOT NULL,
  `min_money` decimal(10,2) NOT NULL,
  `max_money` decimal(10,2) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vouchers`
--

INSERT INTO `vouchers` (`id`, `code`, `discount`, `start_date`, `end_date`, `quantity`, `min_money`, `max_money`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'KLKTRV', '15', '2024-11-11', '2024-12-12', 38, 100000.00, 1000000.00, 1, '2024-11-07 05:58:28', '2024-11-11 10:42:22'),
(2, 'YJOCBT', '20', '2024-12-11', '2024-12-20', 875, 100000.00, 10000000.00, 1, '2024-11-07 05:58:28', '2024-11-11 10:42:01'),
(7, 'WTVXBA', '25', '2024-11-12', '2024-11-30', 568, 100000.00, 1000000.00, 1, '2024-11-07 05:58:28', '2024-11-11 10:41:38'),
(10, 'BBUMCA', '10', '2024-11-11', '2024-11-20', 26, 100000.00, 1000000.00, 1, '2024-11-07 05:58:28', '2024-11-12 06:38:22');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `banners_title_unique` (`title`),
  ADD KEY `banners_user_id_foreign` (`user_id`);

--
-- Indexes for table `bills`
--
ALTER TABLE `bills`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `bills_order_code_unique` (`order_code`),
  ADD KEY `bills_user_id_foreign` (`user_id`),
  ADD KEY `bills_voucher_id_foreign` (`voucher_id`);

--
-- Indexes for table `bill_details`
--
ALTER TABLE `bill_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bill_details_bill_id_foreign` (`bill_id`),
  ADD KEY `bill_details_product_variant_id_foreign` (`product_variant_id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blogs_title_unique` (`title`),
  ADD KEY `blogs_user_id_foreign` (`user_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_name_unique` (`name`);

--
-- Indexes for table `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `colors_name_unique` (`name`),
  ADD UNIQUE KEY `colors_hex_code_unique` (`hex_code`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comments_user_id_foreign` (`user_id`),
  ADD KEY `comments_product_id_foreign` (`product_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD UNIQUE KEY `products_sku_unique` (`sku`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Indexes for table `product_galleries`
--
ALTER TABLE `product_galleries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_galleries_product_id_foreign` (`product_id`);

--
-- Indexes for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_variant_unique` (`product_id`,`size_id`,`color_id`),
  ADD KEY `product_variants_size_id_foreign` (`size_id`),
  ADD KEY `product_variants_color_id_foreign` (`color_id`);

--
-- Indexes for table `sizes`
--
ALTER TABLE `sizes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sizes_name_unique` (`name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vouchers_code_unique` (`code`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `bills`
--
ALTER TABLE `bills`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `bill_details`
--
ALTER TABLE `bill_details`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `colors`
--
ALTER TABLE `colors`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `product_galleries`
--
ALTER TABLE `product_galleries`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `product_variants`
--
ALTER TABLE `product_variants`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `sizes`
--
ALTER TABLE `sizes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `banners`
--
ALTER TABLE `banners`
  ADD CONSTRAINT `banners_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bills`
--
ALTER TABLE `bills`
  ADD CONSTRAINT `bills_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `bills_voucher_id_foreign` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `bill_details`
--
ALTER TABLE `bill_details`
  ADD CONSTRAINT `bill_details_bill_id_foreign` FOREIGN KEY (`bill_id`) REFERENCES `bills` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bill_details_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `blogs`
--
ALTER TABLE `blogs`
  ADD CONSTRAINT `blogs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_galleries`
--
ALTER TABLE `product_galleries`
  ADD CONSTRAINT `product_galleries_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD CONSTRAINT `product_variants_color_id_foreign` FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_variants_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_variants_size_id_foreign` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
