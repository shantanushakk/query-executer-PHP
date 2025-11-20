-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 20, 2025 at 08:02 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `webpage`
--

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `address`, `created_at`) VALUES
(1, 'Rahul Sharma', 'rahul.sharma1@example.com', '9876543210', 'Mumbai, Maharashtra', '2025-11-19 08:57:37'),
(2, 'Priya Verma', 'priya.verma2@example.com', '9898123456', 'Delhi, India', '2025-11-19 08:57:37'),
(3, 'Amit Singh', 'amit.singh3@example.com', '9123456780', 'Pune, Maharashtra', '2025-11-19 08:57:37'),
(4, 'Sneha Patel', 'sneha.patel4@example.com', '9012345678', 'Ahmedabad, Gujarat', '2025-11-19 08:57:37'),
(5, 'Vikram Kapoor', 'vikram.kapoor5@example.com', '9823456712', 'Jaipur, Rajasthan', '2025-11-19 08:57:37'),
(6, 'Neha Desai', 'neha.desai6@example.com', '9987456321', 'Surat, Gujarat', '2025-11-19 08:57:37'),
(7, 'Arjun Reddy', 'arjun.reddy7@example.com', '9876501234', 'Hyderabad, Telangana', '2025-11-19 08:57:37'),
(8, 'Divya Mehta', 'divya.mehta8@example.com', '9786543120', 'Indore, MP', '2025-11-19 08:57:37'),
(9, 'Karan Malhotra', 'karan.malhotra9@example.com', '9991234567', 'Chandigarh', '2025-11-19 08:57:37'),
(10, 'Pooja Nair', 'pooja.nair10@example.com', '9871112233', 'Kochi, Kerala', '2025-11-19 08:57:37'),
(11, 'Rohit Saini', 'rohit.saini11@example.com', '9812345670', 'Gurugram, Haryana', '2025-11-19 08:57:37'),
(12, 'Anjali Rao', 'anjali.rao12@example.com', '9877654321', 'Bangalore, Karnataka', '2025-11-19 08:57:37'),
(13, 'Manish Gupta', 'manish.gupta13@example.com', '9543216780', 'Lucknow, UP', '2025-11-19 08:57:37'),
(14, 'Shreya Kulkarni', 'shreya.kulkarni14@example.com', '9090909090', 'Nagpur, Maharashtra', '2025-11-19 08:57:37'),
(15, 'Siddharth Jain', 'siddharth.jain15@example.com', '9822345678', 'Bhopal, MP', '2025-11-19 08:57:37'),
(16, 'Ritika Sharma', 'ritika.sharma16@example.com', '9700112233', 'Noida, UP', '2025-11-19 08:57:37'),
(17, 'Harshit Verma', 'harshit.verma17@example.com', '9911223344', 'Varanasi, UP', '2025-11-19 08:57:37'),
(18, 'Meera Joshi', 'meera.joshi18@example.com', '9080706050', 'Nashik, Maharashtra', '2025-11-19 08:57:37'),
(19, 'Deepak Yadav', 'deepak.yadav19@example.com', '9638527412', 'Patna, Bihar', '2025-11-19 08:57:37'),
(20, 'Simran Kaur', 'simran.kaur20@example.com', '9870098765', 'Amritsar, Punjab', '2025-11-19 08:57:37'),
(21, 'Govind Mishra', 'govind.mishra21@example.com', '9001234567', 'Raipur, Chhattisgarh', '2025-11-19 08:57:37'),
(22, 'Ayesha Khan', 'ayesha.khan22@example.com', '9445566778', 'Kolkata, West Bengal', '2025-11-19 08:57:37'),
(23, 'Pranav Deshmukh', 'pranav.deshmukh23@example.com', '9123401299', 'Thane, Maharashtra', '2025-11-19 08:57:37'),
(24, 'Tanya Arora', 'tanya.arora24@example.com', '9988776655', 'Faridabad, Haryana', '2025-11-19 08:57:37'),
(25, 'Rohan Bhatia', 'rohan.bhatia25@example.com', '9112233445', 'Shimla, Himachal Pradesh', '2025-11-19 08:57:37'),
(26, 'Shruti Saxena', 'shruti.saxena26@example.com', '9879988776', 'Kanpur, UP', '2025-11-19 08:57:37'),
(27, 'Yash Thakur', 'yash.thakur27@example.com', '9654321870', 'Udaipur, Rajasthan', '2025-11-19 08:57:37'),
(28, 'Nisha Pandey', 'nisha.pandey28@example.com', '9321457680', 'Gorakhpur, UP', '2025-11-19 08:57:37'),
(29, 'Kabir Ahmed', 'kabir.ahmed29@example.com', '9807654321', 'Srinagar, J&K', '2025-11-19 08:57:37'),
(30, 'Ankita Bansal', 'ankita.bansal30@example.com', '9765432109', 'Agra, UP', '2025-11-19 08:57:37'),
(31, 'Rajeev Pillai', 'rajeev.pillai31@example.com', '9933445566', 'Trivandrum, Kerala', '2025-11-19 08:57:37'),
(32, 'Rekha Iyer', 'rekha.iyer32@example.com', '9009009009', 'Chennai, TN', '2025-11-19 08:57:37'),
(33, 'Suraj Kulkarni', 'suraj.kulkarni33@example.com', '9845321122', 'Belgaum, Karnataka', '2025-11-19 08:57:37'),
(34, 'Vidhi Shah', 'vidhi.shah34@example.com', '9977886655', 'Vadodara, Gujarat', '2025-11-19 08:57:37'),
(35, 'Kunal Goswami', 'kunal.goswami35@example.com', '9900786543', 'Jodhpur, Rajasthan', '2025-11-19 08:57:37'),
(36, 'Raina Sharma', 'raina.sharma36@example.com', '9543211234', 'Haridwar, Uttarakhand', '2025-11-19 08:57:37'),
(37, 'Farhan Ali', 'farhan.ali37@example.com', '9312345670', 'Aligarh, UP', '2025-11-19 08:57:37'),
(38, 'Bhavya Rawat', 'bhavya.rawat38@example.com', '9876060504', 'Dehradun, Uttarakhand', '2025-11-19 08:57:37'),
(39, 'Lakshya Singh', 'lakshya.singh39@example.com', '9321876540', 'Gwalior, MP', '2025-11-19 08:57:37'),
(40, 'Ishita Ghosh', 'ishita.ghosh40@example.com', '9212345678', 'Howrah, West Bengal', '2025-11-19 08:57:37'),
(41, 'Tarun Meena', 'tarun.meena41@example.com', '9900112233', 'Kota, Rajasthan', '2025-11-19 08:57:37'),
(42, 'Juhi Agarwal', 'juhi.agarwal42@example.com', '9755533110', 'Bareilly, UP', '2025-11-19 08:57:37'),
(43, 'Chetan Patil', 'chetan.patil43@example.com', '9988774411', 'Kolhapur, Maharashtra', '2025-11-19 08:57:37'),
(44, 'Pallavi Chauhan', 'pallavi.chauhan44@example.com', '9876123450', 'Meerut, UP', '2025-11-19 08:57:37'),
(45, 'Omkar Khade', 'omkar.khade45@example.com', '9011223344', 'Satara, Maharashtra', '2025-11-19 08:57:37'),
(46, 'Lavanya Reddy', 'lavanya.reddy46@example.com', '9301234567', 'Vizag, Andhra Pradesh', '2025-11-19 08:57:37'),
(47, 'Shailesh Kumar', 'shailesh.kumar47@example.com', '9877070707', 'Ranchi, Jharkhand', '2025-11-19 08:57:37'),
(48, 'Monika Paul', 'monika.paul48@example.com', '9433012345', 'Siliguri, West Bengal', '2025-11-19 08:57:37'),
(49, 'Aarav Nanda', 'aarav.nanda49@example.com', '9811112222', 'Gandhinagar, Gujarat', '2025-11-19 08:57:37'),
(50, 'Vanshika Singh', 'vanshika.singh50@example.com', '9001112233', 'Jabalpur, MP', '2025-11-19 08:57:37'),
(51, 'Rudra Yadav', 'rudra.yadav51@example.com', '9115566778', 'Rewa, MP', '2025-11-19 08:57:37'),
(52, 'Mahima Tiwari', 'mahima.tiwari52@example.com', '9872345670', 'Ayodhya, UP', '2025-11-19 08:57:37'),
(53, 'Jay Soni', 'jay.soni53@example.com', '9400123456', 'Rajkot, Gujarat', '2025-11-19 08:57:37'),
(54, 'Anushka Bhandari', 'anushka.bhandari54@example.com', '9833445566', 'Bikaner, Rajasthan', '2025-11-19 08:57:37'),
(55, 'Zara Sheikh', 'zara.sheikh55@example.com', '9900223344', 'Moradabad, UP', '2025-11-19 08:57:37'),
(56, 'Dhruv Kapoor', 'dhruv.kapoor56@example.com', '9543678123', 'Ambala, Haryana', '2025-11-19 08:57:37'),
(57, 'Aditi Sharma', 'aditi.sharma57@example.com', '9878889990', 'Panipat, Haryana', '2025-11-19 08:57:37'),
(58, 'Samar Khan', 'samar.khan58@example.com', '9785612345', 'Bilaspur, Chhattisgarh', '2025-11-19 08:57:37'),
(59, 'Tanvi Jain', 'tanvi.jain59@example.com', '9900789123', 'Ajmer, Rajasthan', '2025-11-19 08:57:37'),
(60, 'Parth Desai', 'parth.desai60@example.com', '9321008899', 'Surat, Gujarat', '2025-11-19 08:57:37'),
(61, 'Niharika Rao', 'niharika.rao61@example.com', '9870011223', 'Bangalore, Karnataka', '2025-11-19 08:57:37'),
(62, 'Virat Naik', 'virat.naik62@example.com', '9080703020', 'Goa', '2025-11-19 08:57:37'),
(63, 'Swati Bhatt', 'swati.bhatt63@example.com', '9345678901', 'Dharamshala, HP', '2025-11-19 08:57:37'),
(64, 'Harsh Parekh', 'harsh.parekh64@example.com', '9808080808', 'Mumbai, Maharashtra', '2025-11-19 08:57:37'),
(65, 'Kritika Singh', 'kritika.singh65@example.com', '9875556677', 'Lucknow, UP', '2025-11-19 08:57:37'),
(66, 'Yuvraj Rana', 'yuvraj.rana66@example.com', '9755512345', 'Shimla, HP', '2025-11-19 08:57:37'),
(67, 'Roshni Das', 'roshni.das67@example.com', '9145672301', 'Kolkata, West Bengal', '2025-11-19 08:57:37'),
(68, 'Sahil Chawla', 'sahil.chawla68@example.com', '9911882200', 'Panchkula, Haryana', '2025-11-19 08:57:37'),
(69, 'Karishma Solanki', 'karishma.solanki69@example.com', '9305566778', 'Bhavnagar, Gujarat', '2025-11-19 08:57:37'),
(70, 'Aditya Mehra', 'aditya.mehra70@example.com', '9123450099', 'Mumbai, Maharashtra', '2025-11-19 08:57:37');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
