-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 26, 2026 at 04:58 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `donation`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_login`
--

CREATE TABLE `admin_login` (
  `id` int(11) NOT NULL,
  `username` varchar(500) NOT NULL,
  `password` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_login`
--

INSERT INTO `admin_login` (`id`, `username`, `password`) VALUES
(2, 'admin', '1234');

-- --------------------------------------------------------

--
-- Table structure for table `donation_cat`
--

CREATE TABLE `donation_cat` (
  `id` int(11) NOT NULL,
  `title` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `donation_cat`
--

INSERT INTO `donation_cat` (`id`, `title`) VALUES
(41, 'Medical Treatment'),
(42, 'Community Development'),
(43, 'Disaster Relief'),
(44, 'Education');

-- --------------------------------------------------------

--
-- Table structure for table `donation_fund`
--

CREATE TABLE `donation_fund` (
  `id` int(11) NOT NULL,
  `title` varchar(500) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `total_amount` varchar(100) DEFAULT NULL,
  `description` varchar(3000) NOT NULL,
  `document_img` varchar(5000) NOT NULL,
  `thumbnail` varchar(1000) NOT NULL,
  `fun_cat` int(100) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `donation_fund`
--

INSERT INTO `donation_fund` (`id`, `title`, `start_date`, `end_date`, `total_amount`, `description`, `document_img`, `thumbnail`, `fun_cat`, `status`) VALUES
(55, 'Save Saad\'s Life  Save Saad\'s Life  Save Saad\'s Life', '2026-01-21', '2026-02-27', '245436', '<div class=\"fundraiser-description-wrapper\">\r\n<div id=\"fundraiserDescription\" class=\"fundraiser-description expanded\">\r\n<p>About Saad&nbsp;<br>- Saad Sayyed is a 10-year-old boy suffering from kidney disease for the last one year.<br>- Doctors have advised that he needs an urgent operation to save his life.</p>\r\n<p>Medical Emergency<br>- The operation costs ₹4,50,000, which the family cannot afford.<br>- If the surgery is delayed, Sajid&rsquo;s health may get worse.</p>\r\n<p>Family Situation<br>- Saad&rsquo;s father works as a tailor and earns only ₹15,000 per month.<br>- They are a family of 5 members&mdash;mother, father, and children.<br>- Due to Saad\'s&rsquo;s condition, they even cancelled his sister&rsquo;s marriage because all their focus and money is going towards his treatment.</p>\r\n<p>Why They Need Help<br>- The family has no savings and is completely struggling financially.<br>- They cannot arrange such a big amount on their own.<br>- Your support can help save Sajid&rsquo;s life and give him a chance to live a normal, healthy childhood.</p>\r\n<p>Let&rsquo;s Help Saad<br>- Even a small contribution can make a big difference.<br>- Please help Sajid in this difficult time.</p>\r\n</div>\r\n</div>\r\n<div class=\"text-center mt-3\">&nbsp;</div>', '1769061736991_basic react.pdf', '[\"1769058107737_67f762999ad845-21674051.jpg\",\"1769147397416_64d332199ed503-19833836.jpg\",\"1769147397420_67b3472b837608-57135228.jpg\",\"1769147397423_66926a3112d268-12461694.jpg\",\"1769147397427_widow-pension-1-1.jpg\"]', 42, 1),
(59, 'Support a Future Engineer', '2026-02-21', '2026-02-28', '138036', '<p>About Sahil<br>- Sahil Raju Faras is a dedicated 2nd-year Mechanical Engineering student.<br>- He dreams of becoming an engineer to uplift his family from poverty.<br>- He has always been sincere in his studies and is determined to build a better future.</p>\r\n<p>His Family&rsquo;s Struggle<br>- Sahil belongs to a financially struggling family.<br>- His father passed away, leaving the entire responsibility on his mother.<br>- His mother works as a farm labourer, earning only ₹6,000 per month.<br>- The family consists of three members: his mother, his sister, and Sahil.<br>- Despite their hardships, the family has always prioritized education, hoping it will one day change their lives.</p>\r\n<p>The Urgent Need<br>- Sahil&rsquo;s college fee is ₹3,00,000, which the family cannot afford.<br>- With almost no savings and extremely low income, arranging this amount is impossible for them.<br>- Sahil is at risk of dropping out of college, which would shatter his dream of becoming an engineer.</p>\r\n<p>Why Your Support Matters<br>- Your contribution can save Sahil&rsquo;s education and keep his dreams alive.<br>- Every rupee you donate brings him closer to completing his degree and supporting his family.<br>- By helping Sahil, you are giving a young student the opportunity to rise above poverty and build a dignified future.</p>\r\n<p>Together, We Can Make a Difference<br>- Let&rsquo;s stand with Sahil and ensure that financial struggles do not end his educational journey.<br>- Your kindness can change the course of his life forever.</p>', '1771654613235_sql.pdf', '[\"1771654613232_66926a3112d268-12461694.jpg\"]', 41, 1),
(61, 'A One Year Old Baby Fighting for life', '2026-02-21', '2026-02-28', '60401', '<p>Hammad Shahrukh Dange is just 1 year old, an age meant for smiles, first steps, and a mother&rsquo;s arms.<br>Instead, he is fighting Chronic Granulomatous Disease (CGD) &mdash; a rare genetic disorder that severely weakens the immune system and puts his life in constant danger.</p>\r\n<p><strong>A Rare &amp; Dangerous Condition</strong><br>- CGD is an inherited immune system disorder<br>- Hammad&rsquo;s body is unable to fight common infections<br>- Even minor infections can become life-threatening<br>- Doctors have clearly stated that Bone Marrow Transplant (BMT) is the only permanent and life-saving treatment</p>\r\n<p><strong>The Only Hope: Bone Marrow Transplant</strong><br>- Treatment advised: Urgent Bone Marrow Transplant<br>- Total estimated cost: ₹34,23,000<br>- Includes transplant procedure, hospital stay, medicines, and post-transplant care<br>- Delay in treatment can put Hammad&rsquo;s life at serious risk</p>\r\n<p><strong>A Family Overwhelmed by Helplessness</strong><br>- Hammad belongs to a family of 5 members: Mother, Father, Hammad and two other young children<br>- His father works as a salesman<br>- Monthly income is only ₹8,000<br>- The family struggles to meet daily expenses, let alone afford such a huge medical cost<br>- They have no savings, no insurance, and no financial backup</p>\r\n<p><strong>Parents Living in Fear Every Day</strong><br>- Hammad&rsquo;s parents live with constant fear of infections<br>- They avoid normal outings, visitors, and even small illnesses<br>- Watching their baby suffer while knowing the cure exists is emotionally devastating<br>- A father who wants to save his child feels completely helpless</p>\r\n<p><strong>Your Support Can Give Hammad a Future</strong><br>- Your contribution can help:<br>- Arrange the bone marrow transplant<br>- Cover hospital and medical expenses<br>- Give Hammad a chance to live a healthy childhood<br>- Every donation matters, no amount is small</p>\r\n<p><strong>Help Save a Life Before Time Runs Out</strong></p>\r\n<p>Hammad has not even begun his life yet.<br>He deserves to grow, laugh, and live without fear of infection.</p>', '1771654735464_Muhammad resume 6 month (1) (1).pdf', '[\"1771654735458_widow-pension-1-1.jpg\"]', 42, 1);

-- --------------------------------------------------------

--
-- Table structure for table `donation_info`
--

CREATE TABLE `donation_info` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `amount` int(11) NOT NULL,
  `mobile_no` varchar(500) NOT NULL,
  `donation_type` varchar(255) NOT NULL,
  `fund_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `razorpay_order_id` varchar(500) DEFAULT NULL,
  `razorpay_payment_id` varchar(500) DEFAULT NULL,
  `razorpay_signature` varchar(500) DEFAULT NULL,
  `gateway` varchar(5000) DEFAULT NULL,
  `cashfree_order_id` varchar(5000) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `donation_info`
--

INSERT INTO `donation_info` (`id`, `name`, `email`, `amount`, `mobile_no`, `donation_type`, `fund_id`, `user_id`, `created_date`, `razorpay_order_id`, `razorpay_payment_id`, `razorpay_signature`, `gateway`, `cashfree_order_id`) VALUES
(55, 'mohammad dhuka', 'dhukamuhammad93@gmail.com', 500, '08799019880', 'Sadaqah', 54, 10, '2026-01-22 04:53:36', 'order_S6ncB9UDqWo06y', 'pay_S6ncKABHhCLY31', '8894f423829ae8060b925f890daccf39e1b0ea390389991b3ec6d2fcddc0bfb5', '', ''),
(56, 'mohammad dhuka', 'dhukamuhammad93@gmail.com', 1000, '8799019880', 'Sadaqah', 55, 10, '2026-01-22 05:02:38', 'order_S6nlgQYfTOy03P', 'pay_S6nlsMftJUttxg', '1398feacb953c1fae143844078af2b3022668c5643f2ecfafee8958783f57e86', '', ''),
(57, 'mohammad dhuka', 'dhukamuhammad93@gmail.com', 15000, '8799019880', 'Sadaqah', 55, 10, '2026-01-22 05:54:39', 'order_S6oeifLwNszkgh', 'pay_S6oeqJ1YhOedFn', '101ba64669abd5f8e79035acadb27ffb940b4f3cda8d43f2dd555fa284f88019', '', ''),
(58, 'mohammad dhuka', 'dhukamuhammad93@gmail.com', 1000, '08799019880', 'Sadaqah', 55, 10, '2026-01-22 12:15:18', 'order_S6v8mlcvZUw7oV', 'pay_S6v8uvpHAXgWHk', '623ce94120112a3617416e89fd04d2ff012d7d270445a75fb67a44886683dd42', '', ''),
(67, 'Dhuka Aman', 'dhukaamaan@gmail.com', 2500, '9313177038', 'Zakat', 57, 11, '2026-02-17 06:39:23', 'order_SH7IaWauqSwnJU', 'pay_SH7JBKcgevWPNq', '5ce799700552837f55099a962dad6e25da441a6d634bdd6c80348e520f620f7b', 'razorpay', NULL),
(68, 'Dhuka Mohammad', 'dhukamohammad5@gmail.com', 5000, '8799019880', 'Sadaqah', 55, 13, '2026-02-23 06:20:32', 'order_SJUBYJX8oAAY9k', 'pay_SJUBhm7nEDjKDs', '5a483b5696b2a4605fac82edadbcc50331c68a9ca83226d70b5210e83aa2921d', 'razorpay', NULL),
(69, 'Dhuka aman', 'dhukaamaan@gmail.com', 1000, '8799019880', 'Sadaqah', 55, 11, '2026-02-23 07:00:45', 'order_SJUsPi1krTRmQb', 'pay_SJUsWfIdNi4acF', '73a35b3c362b5beb0426e3bdd531765e06274d7a0b8627b3260980de0093f079', 'razorpay', NULL),
(70, 'Dhuka aman', 'dhukaamaan@gmail.com', 5000, '8799019880', 'Sadaqah', 55, 11, '2026-02-23 07:01:26', 'order_SJUtAMeJdKVnii', 'pay_SJUtFBlGILhYMO', 'f8fb2a1bc4f8ee6d727c317530168906eab3627a153800003e5dd302a441b47d', 'razorpay', NULL),
(71, 'Dhuka aman', 'dhukamohammad5@gmail.com', 50000, '8799019880', 'Sadaqah', 59, 13, '2026-02-23 07:03:39', 'order_SJUvUFg3u4uVCU', 'pay_SJUvZEp26mgFLg', 'ae6a0270552ecdff15a09619d57d78b33eacde9441217ebddbacda7d56243d18', 'razorpay', NULL),
(72, 'Dhuka aman', 'dhukaamaan@gmail.com', 2500, '8799019880', 'Sadaqah', 61, 11, '2026-02-23 07:04:48', 'order_SJUwhzUFvw3zAJ', 'pay_SJUwmTWRXXcZbt', 'd9c5883264f1047b1ecd3cd97261048c94f325df78ba2df8f9a2471ead7042b0', 'razorpay', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payment_settings`
--

CREATE TABLE `payment_settings` (
  `id` int(11) NOT NULL,
  `active_gateway` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment_settings`
--

INSERT INTO `payment_settings` (`id`, `active_gateway`) VALUES
(1, 'razorpay');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `profile_img` varchar(1000) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `is_verified` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `otp` varchar(6) DEFAULT NULL,
  `otp_expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `profile_img`, `name`, `email`, `phone`, `is_verified`, `created_at`, `otp`, `otp_expires_at`) VALUES
(10, '1768145505444_mohammadPhoto (1).jpg', 'mohammad dhuka', 'dhukamuhammad93@gmail.com', '8799019880', 0, '2026-01-10 13:21:04', NULL, NULL),
(11, '1771829930110_WhatsApp Image 2026-02-23 at 12.27.13 PM.jpeg', 'dhuka aman', 'dhukaamaan@gmail.com', '9313332446', 0, '2026-01-11 15:42:22', NULL, NULL),
(13, NULL, 'Dhuka Mohammad', 'dhukamohammad5@gmail.com', '8799019880', 0, '2026-02-23 06:20:32', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_login`
--
ALTER TABLE `admin_login`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `donation_cat`
--
ALTER TABLE `donation_cat`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `donation_fund`
--
ALTER TABLE `donation_fund`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fun_cat` (`fun_cat`);

--
-- Indexes for table `donation_info`
--
ALTER TABLE `donation_info`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fund_id` (`fund_id`),
  ADD KEY `sign_id` (`user_id`);

--
-- Indexes for table `payment_settings`
--
ALTER TABLE `payment_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_login`
--
ALTER TABLE `admin_login`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `donation_cat`
--
ALTER TABLE `donation_cat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `donation_fund`
--
ALTER TABLE `donation_fund`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT for table `donation_info`
--
ALTER TABLE `donation_info`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `donation_fund`
--
ALTER TABLE `donation_fund`
  ADD CONSTRAINT `donation_fund_ibfk_1` FOREIGN KEY (`fun_cat`) REFERENCES `donation_cat` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
