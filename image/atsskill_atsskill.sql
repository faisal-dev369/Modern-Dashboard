-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 11, 2025 at 10:02 PM
-- Server version: 10.11.14-MariaDB
-- PHP Version: 8.4.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `atsskill_atsskill`
--

-- --------------------------------------------------------

--
-- Table structure for table `about_sections`
--

CREATE TABLE `about_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `image_two` varchar(255) DEFAULT NULL,
  `image_three` varchar(255) DEFAULT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `button_url` varchar(255) DEFAULT NULL,
  `year_experience` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `about_sections`
--

INSERT INTO `about_sections` (`id`, `image`, `image_two`, `image_three`, `video_url`, `button_url`, `year_experience`, `created_at`, `updated_at`) VALUES
(1, 'uploads/custom-images/wsus-img-2025-10-11-09-18-20-7095.png', 'uploads/custom-images/wsus-img-2025-09-03-04-19-52-4985.png', 'uploads/custom-images/wsus-img-2025-09-03-04-19-52-7182.jpg', 'https://youtu.be/REdZtsF4oiI?si=46kUZVrUDX2RmnK5', '/about-us', '10 Years', '2024-08-14 21:23:21', '2025-10-11 15:18:20');

-- --------------------------------------------------------

--
-- Table structure for table `about_section_translations`
--

CREATE TABLE `about_section_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `about_section_id` bigint(20) UNSIGNED NOT NULL,
  `lang_code` varchar(255) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `button_text` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `about_section_translations`
--

INSERT INTO `about_section_translations` (`id`, `about_section_id`, `lang_code`, `title`, `description`, `button_text`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'Get More About ATS Skill', '<p class=\"description\" style=\"margin: 0in; text-align: justify;\"><span style=\"font-size: 13.5pt; font-family: \'Euclid Circular\',serif;\">ATS Advance Tech Skill is an online skill development academy that ensures zero to advanced level learning academy founded in 2025 by <strong>Azim Hossain</strong>, Founder &amp; CEO. With expert mentors &amp; team members dedicated professionals, we are ensuring to deliver tech-related skill development courses for the students, employed &amp; unemployed people as educational content and opportunities for future career. Our mission is to empower individuals to reach their full potential through tech skill learning solutions. We\'re committed to providing the best quality tech skill IT training that can learn our students &amp; achieve tech skill to build their careers &amp; reach their goals.</span></p>', 'More Info', '2024-11-06 11:15:13', '2025-10-11 13:12:50'),
(2, 1, 'bn', 'Get More About Us', '<p class=\"\\&quot;desc\\&quot;\">Discover a vast collection of top-rated courses, covering a wide range of subjects and taught by expert instructors. Whether you\'re looking to advance your career</p>\r\n<ul>\r\n<li class=\"\\&quot;content\\&quot;\">The Most World Class Instructors</li>\r\n<li class=\"\\&quot;content\\&quot;\">Access Your Class anywhere</li>\r\n<li class=\"\\&quot;content\\&quot;\">Flexible Course Price</li>\r\n</ul>', 'More Info', '2024-11-06 11:15:13', '2024-11-06 11:15:13');

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `bio` text DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `forget_password_token` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `image`, `password`, `bio`, `status`, `created_at`, `updated_at`, `forget_password_token`) VALUES
(1, 'Azim Hossain', 'azim.hossainit@gmail.com', 'uploads/custom-images/AzimPhoto.png', '$2y$10$tLIjmngLiU6JdMpHAeV9HOnKnnW/I/w2YRwA8pTLA59nN3qOZP3rC', 'Founder & CEO', 'active', '2024-08-14 21:23:20', '2025-10-11 09:05:23', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `instructor_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `announcement` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `badges`
--

CREATE TABLE `badges` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `condition_from` int(11) NOT NULL DEFAULT 0,
  `condition_to` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `badges`
--

INSERT INTO `badges` (`id`, `key`, `image`, `name`, `description`, `condition_from`, `condition_to`, `status`, `created_at`, `updated_at`) VALUES
(1, 'registration_badge_one', 'uploads/custom-images/wsus-img-2024-11-05-11-13-10-4221.png', 'Badge 1', NULL, 1, 2, 1, '2024-06-05 02:13:58', '2024-11-05 23:13:10'),
(2, 'registration_badge_two', 'uploads/custom-images/wsus-img-2024-11-05-11-13-52-4857.png', 'badge 2', NULL, 3, 4, 1, '2024-06-05 02:14:23', '2024-11-05 23:13:52'),
(3, 'registration_badge_three', 'uploads/custom-images/wsus-img-2024-11-05-11-14-50-9238.png', 'Badge 3', NULL, 5, 6, 1, '2024-06-05 02:14:55', '2024-11-05 23:14:50'),
(4, 'course_count_badge_one', 'uploads/custom-images/wsus-img-2024-11-05-11-15-44-9803.png', 'Badge 1', NULL, 1, 2, 1, '2024-06-05 02:15:33', '2024-11-05 23:15:44'),
(5, 'course_count_badge_two', 'uploads/custom-images/wsus-img-2024-11-05-11-16-28-7392.png', 'Badge 2', NULL, 3, 4, 1, '2024-06-05 02:16:01', '2024-11-05 23:16:28'),
(6, 'course_count_badge_three', 'uploads/custom-images/wsus-img-2024-11-05-11-17-13-3612.png', 'Badge 3', NULL, 4, 5, 1, '2024-06-05 02:16:24', '2024-11-05 23:17:13'),
(7, 'course_rating_badge_one', 'uploads/custom-images/wsus-img-2024-11-05-11-18-36-3888.png', 'Badge 1', NULL, 0, 1, 1, '2024-06-05 02:16:57', '2024-11-05 23:18:36'),
(8, 'course_rating_badge_two', 'uploads/custom-images/wsus-img-2024-11-05-11-19-27-7577.png', 'Badge 2', NULL, 2, 3, 1, '2024-06-05 02:17:26', '2024-11-05 23:19:27'),
(9, 'course_rating_badge_three', 'uploads/custom-images/wsus-img-2024-11-05-11-19-57-8861.png', 'Badge 3', NULL, 4, 5, 1, '2024-06-05 02:17:52', '2024-11-05 23:19:57'),
(10, 'course_enroll_badge_one', 'uploads/custom-images/wsus-img-2024-11-05-11-22-06-9712.png', 'Badge 1', NULL, 1, 2, 1, '2024-06-05 02:19:08', '2024-11-05 23:22:06'),
(11, 'course_enroll_badge_two', 'uploads/custom-images/wsus-img-2024-11-05-11-22-24-9777.png', 'Badge 2', NULL, 2, 3, 1, '2024-06-05 02:19:24', '2024-11-05 23:22:24'),
(12, 'course_enroll_badge_three', 'uploads/custom-images/wsus-img-2024-11-05-11-21-42-2971.png', 'Badge 3', NULL, 4, 5, 1, '2024-06-05 02:19:52', '2024-11-05 23:21:43');

-- --------------------------------------------------------

--
-- Table structure for table `banned_histories`
--

CREATE TABLE `banned_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `reasone` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `banner_sections`
--

CREATE TABLE `banner_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `instructor_image` varchar(255) DEFAULT NULL,
  `student_image` varchar(255) DEFAULT NULL,
  `bg_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `banner_sections`
--

INSERT INTO `banner_sections` (`id`, `instructor_image`, `student_image`, `bg_image`, `created_at`, `updated_at`) VALUES
(1, 'uploads/custom-images/wsus-img-2025-09-20-05-19-32-4129.png', 'uploads/custom-images/wsus-img-2025-09-20-05-15-56-6855.png', NULL, '2024-11-06 11:06:43', '2025-09-20 11:19:32');

-- --------------------------------------------------------

--
-- Table structure for table `basic_payments`
--

CREATE TABLE `basic_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `basic_payments`
--

INSERT INTO `basic_payments` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'stripe_key', 'stripe_key', '2024-08-14 21:23:17', '2025-09-08 16:23:49'),
(2, 'stripe_secret', 'stripe_secret', '2024-08-14 21:23:17', '2025-09-08 16:23:49'),
(3, 'stripe_currency_id', '1', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(4, 'stripe_status', 'inactive', '2024-08-14 21:23:17', '2025-09-08 16:23:49'),
(5, 'stripe_charge', '0', '2024-08-14 21:23:17', '2025-09-08 16:23:49'),
(6, 'stripe_image', 'uploads/website-images/stripe.png', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(7, 'paypal_app_id', 'paypal_app_id', '2024-08-14 21:23:17', '2025-09-08 16:21:46'),
(8, 'paypal_client_id', 'paypal_client_id', '2024-08-14 21:23:17', '2025-09-08 16:21:46'),
(9, 'paypal_secret_key', 'paypal_secret_key', '2024-08-14 21:23:17', '2025-09-08 16:21:46'),
(10, 'paypal_account_mode', 'sandbox', '2024-08-14 21:23:17', '2025-09-08 16:21:46'),
(11, 'paypal_currency_id', '1', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(12, 'paypal_charge', '0', '2024-08-14 21:23:17', '2025-09-08 16:21:46'),
(13, 'paypal_status', 'inactive', '2024-08-14 21:23:17', '2025-09-08 16:21:46'),
(14, 'paypal_image', 'uploads/website-images/paypal.jpg', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(15, 'bank_information', 'অ্যাপ থেকে সেন্ডমানি অপশনে ক্লিক করে কোর্স এমাউন্ট লিখে পে করুন। অথবা আপনার বিকাশ অ্যাপ এর সেন্ডমানি অপশন থেকে পে করুন।\r\nBkash: 01624965170', '2024-08-14 21:23:17', '2025-09-04 19:34:03'),
(16, 'bank_status', 'active', '2024-08-14 21:23:17', '2025-09-04 19:34:03'),
(17, 'bank_image', 'uploads/custom-images/wsus-img-2025-09-04-09-34-03-7287.png', '2024-08-14 21:23:17', '2025-09-04 19:34:03'),
(18, 'bank_charge', '0', '2024-08-14 21:23:17', '2025-09-04 19:34:03'),
(19, 'bank_currency_id', '1', '2024-08-14 21:23:17', '2024-08-14 21:23:17');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `blog_category_id` bigint(20) UNSIGNED NOT NULL,
  `slug` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `views` bigint(20) NOT NULL DEFAULT 0,
  `show_homepage` tinyint(1) NOT NULL DEFAULT 0,
  `is_popular` tinyint(1) NOT NULL DEFAULT 0,
  `tags` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `admin_id`, `blog_category_id`, `slug`, `image`, `views`, `show_homepage`, `is_popular`, `tags`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 5, 'what-is-seo', 'uploads/custom-images/wsus-img-2024-11-06-01-36-56-6707.jpg', 0, 1, 1, '[{\"value\":\"What is SEO?\"}]', 1, '2024-11-06 13:36:56', '2025-09-20 12:28:45'),
(2, 1, 5, 'type-of-seo', 'uploads/custom-images/wsus-img-2024-11-06-01-38-38-6294.jpg', 0, 1, 1, '[{\"value\":\"Type of SEO?\"}]', 1, '2024-11-06 13:38:38', '2025-09-20 12:28:20'),
(3, 1, 5, 'on-page-seo', 'uploads/custom-images/wsus-img-2024-11-06-01-40-55-8076.jpeg', 0, 1, 1, '[{\"value\":\"seo\"}]', 1, '2024-11-06 13:40:55', '2025-09-20 12:27:37'),
(6, 1, 5, 'why-seo-required-for-website', 'uploads/custom-images/wsus-img-2025-10-11-11-41-13-4990.jpg', 0, 1, 1, NULL, 1, '2025-10-11 05:41:13', '2025-10-11 05:42:26');

-- --------------------------------------------------------

--
-- Table structure for table `blog_categories`
--

CREATE TABLE `blog_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) NOT NULL,
  `position` int(11) NOT NULL DEFAULT 0,
  `parent_id` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blog_categories`
--

INSERT INTO `blog_categories` (`id`, `slug`, `position`, `parent_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'tips-tricks', 0, NULL, 1, '2024-11-06 12:44:59', '2024-11-06 12:44:59'),
(2, 'laravel', 0, NULL, 1, '2024-11-06 12:45:40', '2024-11-06 12:45:40'),
(3, 'laravel', 0, NULL, 1, '2024-11-06 12:46:09', '2024-11-06 12:46:09'),
(4, 'cpa-marketing', 0, NULL, 1, '2024-11-06 12:46:26', '2024-11-06 12:46:26'),
(5, 'seo', 0, NULL, 1, '2024-11-06 13:33:32', '2024-11-06 13:33:32'),
(6, 'tolls-software', 0, NULL, 1, '2024-11-14 20:37:45', '2024-11-14 20:37:45');

-- --------------------------------------------------------

--
-- Table structure for table `blog_category_translations`
--

CREATE TABLE `blog_category_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `blog_category_id` bigint(20) UNSIGNED NOT NULL,
  `lang_code` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `short_description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blog_category_translations`
--

INSERT INTO `blog_category_translations` (`id`, `blog_category_id`, `lang_code`, `title`, `short_description`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'Tips & Tricks', NULL, '2024-11-06 12:44:59', '2024-11-06 12:44:59'),
(2, 1, 'bn', 'Tips & Tricks', NULL, '2024-11-06 12:44:59', '2024-11-06 12:44:59'),
(3, 2, 'en', 'Laravel', NULL, '2024-11-06 12:45:40', '2024-11-06 12:45:40'),
(4, 2, 'bn', 'Laravel', NULL, '2024-11-06 12:45:40', '2024-11-06 12:45:40'),
(5, 3, 'en', 'Laravel', NULL, '2024-11-06 12:46:09', '2024-11-06 12:46:09'),
(6, 3, 'bn', 'Laravel', NULL, '2024-11-06 12:46:09', '2024-11-06 12:46:09'),
(7, 4, 'en', 'Cpa Marketing', NULL, '2024-11-06 12:46:27', '2024-11-06 12:46:27'),
(8, 4, 'bn', 'Cpa Marketing', NULL, '2024-11-06 12:46:27', '2024-11-06 12:46:27'),
(9, 5, 'en', 'SEO', NULL, '2024-11-06 13:33:32', '2024-11-06 13:33:32'),
(10, 5, 'bn', 'SEO', NULL, '2024-11-06 13:33:32', '2024-11-06 13:33:32'),
(11, 6, 'en', 'Tolls & Software', NULL, '2024-11-14 20:37:45', '2024-11-14 20:37:45'),
(12, 6, 'bn', 'Tolls & Software', NULL, '2024-11-14 20:37:45', '2024-11-14 20:37:45');

-- --------------------------------------------------------

--
-- Table structure for table `blog_comments`
--

CREATE TABLE `blog_comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `blog_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `comment` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_translations`
--

CREATE TABLE `blog_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `blog_id` bigint(20) UNSIGNED NOT NULL,
  `lang_code` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` longtext NOT NULL,
  `seo_title` text DEFAULT NULL,
  `seo_description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blog_translations`
--

INSERT INTO `blog_translations` (`id`, `blog_id`, `lang_code`, `title`, `description`, `seo_title`, `seo_description`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'What is SEO?', '<p>What is SEO?<br>এসইও (SEO) এর অর্থ সার্চ ইঞ্জিন অপটিমাইজেশন (Search Engine Optimization)।<br>এটি একটি মাধ্যম যার দাড়া সার্চ ইঞ্জিনের ফলাফল পৃষ্ঠায় কোনও ওয়েবসাইটের দৃশ্যমানতা বাড়াতে সাহায্য করে।</p>\r\n<p>Why we use SEO?<br>এসইও ফল পৃষ্ঠায় ওয়েবসাইটকে আরও ভাল র&zwnj;্যাঙ্ক করতে সহায়তা করে।</p>\r\n<p>তাই সার্চ ইঞ্জিন অপটিমাইজেশন দারা ভাল র&zwnj;্যাঙ্কিং এর কারণে ওয়েবসাইটটি আরও ট্রাফিক পাওয়া যায়, উন্নত এক্সপোজার এবং উপার্জনের আরও সুযোগ তৈরি করতে পারা জায়।</p>\r\n<p>What are search engines?<br>সার্চ ইঞ্জিন অপ্টিমাইজেশন সম্পূর্ণরূপে সার্চ ইঞ্জিনের উপর নির্ভর করে। তাহলে আমাদের জান্তে হবে কি কি সার্চ ইঞ্জিন আছে ।</p>\r\n<p>সার্চ ইঞ্জিন সফ্টওয়্যারের নকশা করা হয়েছে ওয়ার্ল্ড ওয়াইড ওয়েবে তথ্য অনুসন্ধানের জন্য ।</p>\r\n<p>Google, Yahoo, Bing, Baidu, Ask, AOL Search, WOW, WebCrawler, MyWebSearch, Infospace, Info, Dogpile, DuckDuckGo, Blekko, and Contenko কয়েকটি সার্চ ইঞ্জিনের নাম।</p>\r\n<p>Google হল শীর্ষস্থানীয় সার্চ ইঞ্জিন এবং ৮০% &ndash; ৯০% লোক বিশ্বজুড়ে এটি ব্যবহার করে থাকে । বাকি ২০% &ndash; ১০% উল্লিখিত অন্যান্য সার্চ ইঞ্জিন ব্যবহার করে থাকে।</p>\r\n<p>How does search engine work?<br>সার্চ ইঞ্জিনের দুটি প্রধান কার্য রয়েছেঃ<br>ক্রলিং এবং ইনডেক্সিং এছাড়াও প্রাসঙ্গিক ফলাফল সরবরাহ করা।</p>\r\n<p>সার্চ ইঞ্জিনগুলি ওয়েবসাইটের সোর্স কোডটি পড়তে ক্রোলার বা স্পাইডার নামক প্রোগ্রামগুলি ব্যবহার করে থাকে এবং তাদের স্থানীয় সার্ভারে এই ডেটা সংরক্ষণ করে। এই কৌশলটিকে ওয়েবসাইটের ক্রলিং বলা হয়।</p>\r\n<p>একটি ওয়েবসাইট সাধারণত বছরে 3 থেকে 4 বার ক্রল করা হয়।</p>\r\n<p>এর পরে, ইনডেক্সার ক্রলারের স্থানীয় সার্ভার থেকে ডেটা নেয় এবং সেই ডেটা গুলিকে হোটেল, হাসপাতাল, স্কুল, রেস্তোঁরা ইত্যাদির বিভাগে ভাগ করে মূল ডাটাবেসে সংরক্ষণ করে থাকে ।</p>\r\n<p>রাঙ্ক অ্যালগরিদম এমন একটি প্রোগ্রাম যা ওয়েবসাইটের ডেটা অনুসারে ওয়েবসাইটকে স্থান দেয়, যখন কোন ব্যবহারকারী সার্চ ইঞ্জিনে কোনও ক্যোয়ারী টাইপ করে, সার্চ ইঞ্জিনটি তাদের ডাটাবেসের কীওয়ার্ডগুলির সাথে মিলিয়ে এবং র&zwnj;্যাঙ্ক অ্যালগরিদম দ্বারা নির্ধারিত র&zwnj;্যাঙ্ক অনুসারে কীওয়ার্ড যুক্ত ওয়েবসাইটটি উপস্থাপন করে।</p>', 'What is SEO?', 'What is SEO?', '2024-11-06 13:36:56', '2025-09-20 12:28:45'),
(2, 1, 'bn', 'What is SEO?', '<p>What is SEO?<br>এসইও (SEO) এর অর্থ সার্চ ইঞ্জিন অপটিমাইজেশন (Search Engine Optimization)।<br>এটি একটি মাধ্যম যার দাড়া সার্চ ইঞ্জিনের ফলাফল পৃষ্ঠায় কোনও ওয়েবসাইটের দৃশ্যমানতা বাড়াতে সাহায্য করে।</p>\r\n<p>Why we use SEO?<br>এসইও ফল পৃষ্ঠায় ওয়েবসাইটকে আরও ভাল র&zwnj;্যাঙ্ক করতে সহায়তা করে।</p>\r\n<p>তাই সার্চ ইঞ্জিন অপটিমাইজেশন দারা ভাল র&zwnj;্যাঙ্কিং এর কারণে ওয়েবসাইটটি আরও ট্রাফিক পাওয়া যায়, উন্নত এক্সপোজার এবং উপার্জনের আরও সুযোগ তৈরি করতে পারা জায়।</p>\r\n<p>What are search engines?<br>সার্চ ইঞ্জিন অপ্টিমাইজেশন সম্পূর্ণরূপে সার্চ ইঞ্জিনের উপর নির্ভর করে। তাহলে আমাদের জান্তে হবে কি কি সার্চ ইঞ্জিন আছে ।</p>\r\n<p>সার্চ ইঞ্জিন সফ্টওয়্যারের নকশা করা হয়েছে ওয়ার্ল্ড ওয়াইড ওয়েবে তথ্য অনুসন্ধানের জন্য ।</p>\r\n<p>Google, Yahoo, Bing, Baidu, Ask, AOL Search, WOW, WebCrawler, MyWebSearch, Infospace, Info, Dogpile, DuckDuckGo, Blekko, and Contenko কয়েকটি সার্চ ইঞ্জিনের নাম।</p>\r\n<p>Google হল শীর্ষস্থানীয় সার্চ ইঞ্জিন এবং ৮০% &ndash; ৯০% লোক বিশ্বজুড়ে এটি ব্যবহার করে থাকে । বাকি ২০% &ndash; ১০% উল্লিখিত অন্যান্য সার্চ ইঞ্জিন ব্যবহার করে থাকে।</p>\r\n<p>How does search engine work?<br>সার্চ ইঞ্জিনের দুটি প্রধান কার্য রয়েছেঃ<br>ক্রলিং এবং ইনডেক্সিং এছাড়াও প্রাসঙ্গিক ফলাফল সরবরাহ করা।</p>\r\n<p>সার্চ ইঞ্জিনগুলি ওয়েবসাইটের সোর্স কোডটি পড়তে ক্রোলার বা স্পাইডার নামক প্রোগ্রামগুলি ব্যবহার করে থাকে এবং তাদের স্থানীয় সার্ভারে এই ডেটা সংরক্ষণ করে। এই কৌশলটিকে ওয়েবসাইটের ক্রলিং বলা হয়।</p>\r\n<p>একটি ওয়েবসাইট সাধারণত বছরে 3 থেকে 4 বার ক্রল করা হয়।</p>\r\n<p>এর পরে, ইনডেক্সার ক্রলারের স্থানীয় সার্ভার থেকে ডেটা নেয় এবং সেই ডেটা গুলিকে হোটেল, হাসপাতাল, স্কুল, রেস্তোঁরা ইত্যাদির বিভাগে ভাগ করে মূল ডাটাবেসে সংরক্ষণ করে থাকে ।</p>\r\n<p>রাঙ্ক অ্যালগরিদম এমন একটি প্রোগ্রাম যা ওয়েবসাইটের ডেটা অনুসারে ওয়েবসাইটকে স্থান দেয়, যখন কোন ব্যবহারকারী সার্চ ইঞ্জিনে কোনও ক্যোয়ারী টাইপ করে, সার্চ ইঞ্জিনটি তাদের ডাটাবেসের কীওয়ার্ডগুলির সাথে মিলিয়ে এবং র&zwnj;্যাঙ্ক অ্যালগরিদম দ্বারা নির্ধারিত র&zwnj;্যাঙ্ক অনুসারে কীওয়ার্ড যুক্ত ওয়েবসাইটটি উপস্থাপন করে।</p>', NULL, NULL, '2024-11-06 13:36:56', '2024-11-06 13:36:56'),
(3, 2, 'en', 'Type of SEO?', '<p>Type of SEO?</p>\r\n<p>সার্চ ইঞ্জিন অপটিমাইজেশন তিনটি ভাগে বিভক্ত।</p>\r\n<ol>\r\n<li>হোয়াইট হ্যাট এসইও (<strong>White Hat SEO</strong>)</li>\r\n<li>ব্ল্যাক হ্যাট এসইও (<strong>Black Hat SEO</strong>)</li>\r\n<li>গ্রে হ্যাট এসইও (<strong>Grey Hat SEO</strong>)</li>\r\n</ol>\r\n<p>White Hat SEO?</p>\r\n<p>হোয়াইট হ্যাট এসইও (<strong>White Hat SEO</strong>) হল সার্চ ইঞ্জিনের গাইডলাইন (প্রধানত Google) অনুযায়ী ওয়েবসাইটটিকে অপ্টিমাইজ করা।</p>\r\n<p><img class=\"wp-image-3133\" src=\"http://asifrakib.com/wp-content/uploads/2021/03/White-Hat-SEO-1-1.jpg\" alt=\"White Hat SEO\" width=\"100\" height=\"100\"></p>\r\n<ul>\r\n<li>এটি এথিকাল বা অরগানিক এসইও হিসাবে বিবেচিত হয়।</li>\r\n<li>ব্যবহৃত কৌশলগুলি হল অন পেইজ অপ্টিমাইজেশন এবং অফ পেইজ অপ্টিমাইজেশন।</li>\r\n<li>এই কৌশলটি সার্চ ইঞ্জিনগুলি গ্রহণ করে।</li>\r\n<li>সার্চ ইঞ্জিনগুলি দ্বারা নিষিদ্ধ হওয়ার ঝুঁকি হোয়াইট হ্যাট ব্যবহারকারী ওয়েবসাইটগুলির পক্ষে খুব কম থাকে।</li>\r\n<li>হোয়াইট হ্যাট এসইও ব্যবহার করা ওয়েবসাইটগুলির প্রভাব স্থির, ধীরে এবং দীর্ঘস্থায়ী আশা করতে পারা জায়।</li>\r\n</ul>\r\n<p>Black Hat SEO?</p>\r\n<p>ব্ল্যাক হ্যাট এসইও (<strong>Black Hat SEO</strong>) সার্চ ইঞ্জিনগুলির গাইডলাইনগুলোকে কাজে লাগায় এবং পেইজ এর র&zwnj;্যাঙ্কিং বাড়ানোর জন্য নেগেটিভ পদ্ধতিগুলি ব্যবহার করে।</p>\r\n<p><img class=\"wp-image-3134\" src=\"http://asifrakib.com/wp-content/uploads/2021/03/Black-Hat-SEO-1.jpg\" alt=\"Black Hat SEO\" width=\"100\" height=\"100\"></p>\r\n<ul>\r\n<li>এটি আনএথিকাল এসইও হিসাবে বিবেচিত হয়।</li>\r\n<li>লিঙ্ক স্প্যাম, কীওয়ার্ড স্টাফিং, ক্লোকিং, হিডেন লিঙ্ক এবং টেক্সট কয়েকটি ব্ল্যাক হ্যাট এসইও এর কৌশল।</li>\r\n<li>ব্ল্যাক হ্যাট এসইও এর অধীনে ব্যবহৃত কৌশলগুলি সার্চ ইঞ্জিনগুলির নির্দেশিকাগুলির পরিপন্থী এবং তাই এগুলো নিষিদ্ধ বা কালো তালিকাভুক্ত।</li>\r\n<li>ব্ল্যাক হ্যাট এসইও ব্যবহার করে ওয়েবসাইটগুলি র&zwnj;্যাঙ্কিংয়ে দ্রুত বৃদ্ধি লাভ করে তবে এই পরিবর্তনটি অনাকাঙ্ক্ষিত ।</li>\r\n</ul>\r\n<p>Grey Hat SEO?</p>\r\n<p>গ্রে হ্যাট এসইও (<strong>Grey Hat SEO</strong>) হ&rsquo;ল এসইও যা ঝুঁকি নেয় অর্থাত্ ব্ল্যাক হ্যাট এসইওর সীমানা নির্ধারণ করতে পারে এমন কৌশল ব্যবহার করে।</p>\r\n<p><img class=\"wp-image-3135\" src=\"http://asifrakib.com/wp-content/uploads/2021/03/Grey-Hat-SEO-1.jpg\" alt=\"Grey Hat SEO\" width=\"100\" height=\"100\"></p>\r\n<ul>\r\n<li>গ্রে হ্যাট এসইও কৌশলগুলির মধ্যে কিছু ক্ষেত্রে বৈধ এবং আবার কিছু অবৈধ।</li>\r\n<li>ডোরওয়ে পেইজএস, গেটওয়ে পেইজএস, ডুপলিকেট কন্টেন্ট এগুলো হ&rsquo;ল গ্রে হ্যাট এসইও।</li>\r\n</ul>\r\n<p>Keyword Research</p>\r\n<p>কীওয়ার্ড অনুসন্ধান হল (Keyword Research), ব্যবহারকারীর দ্বারা সার্চ ইঞ্জিনে তথ্য সন্ধানের জন্য যে ধরনের শব্দ ব্যাবহার করে থাকে তা খুঁজে বের করা।</p>\r\n<p>এই কীওয়ার্ডগুলি একক শব্দ বা দীর্ঘ-শব্দ পদ হতে পারে। কীওয়ার্ড গবেষণা একটি গুরুত্বপূর্ণ অংশ এসইও এঁর জন্য, কারণ এটির দ্বারা দর্শনার্থীদের ব্যবহৃত কীওয়ার্ড গুলো কে খুঁজে বের করা হয় জেন সেই দর্শনার্থীগুলো ওয়েবসাইট এ প্রবেশ করাতে পারে ।</p>', 'Type of SEO?', 'Type of SEO?', '2024-11-06 13:38:38', '2025-09-20 12:28:20'),
(4, 2, 'bn', 'Type of SEO?', '<h3 class=\"wp-block-heading\">Type of SEO?</h3>\r\n<p>সার্চ ইঞ্জিন অপটিমাইজেশন তিনটি ভাগে বিভক্ত।</p>\r\n<ol>\r\n<li>হোয়াইট হ্যাট এসইও (<strong>White Hat SEO</strong>)</li>\r\n<li>ব্ল্যাক হ্যাট এসইও (<strong>Black Hat SEO</strong>)</li>\r\n<li>গ্রে হ্যাট এসইও (<strong>Grey Hat SEO</strong>)</li>\r\n</ol>\r\n<h4 class=\"wp-block-heading\"><span id=\"White_Hat_SEO\" class=\"ez-toc-section\"></span>White Hat SEO?</h4>\r\n<p>হোয়াইট হ্যাট এসইও (<strong>White Hat SEO</strong>) হল সার্চ ইঞ্জিনের গাইডলাইন (প্রধানত Google) অনুযায়ী ওয়েবসাইটটিকে অপ্টিমাইজ করা।</p>\r\n<figure class=\"wp-block-image size-large\"><img class=\"wp-image-3133\" src=\"http://asifrakib.com/wp-content/uploads/2021/03/White-Hat-SEO-1-1.jpg\" alt=\"White Hat SEO\" width=\"100\" height=\"100\"></figure>\r\n<ul>\r\n<li>এটি এথিকাল বা অরগানিক এসইও হিসাবে বিবেচিত হয়।</li>\r\n<li>ব্যবহৃত কৌশলগুলি হল অন পেইজ অপ্টিমাইজেশন এবং অফ পেইজ অপ্টিমাইজেশন।</li>\r\n<li>এই কৌশলটি সার্চ ইঞ্জিনগুলি গ্রহণ করে।</li>\r\n<li>সার্চ ইঞ্জিনগুলি দ্বারা নিষিদ্ধ হওয়ার ঝুঁকি হোয়াইট হ্যাট ব্যবহারকারী ওয়েবসাইটগুলির পক্ষে খুব কম থাকে।</li>\r\n<li>হোয়াইট হ্যাট এসইও ব্যবহার করা ওয়েবসাইটগুলির প্রভাব স্থির, ধীরে এবং দীর্ঘস্থায়ী আশা করতে পারা জায়।</li>\r\n</ul>\r\n<h4 class=\"wp-block-heading\"><span id=\"Black_Hat_SEO\" class=\"ez-toc-section\"></span>Black Hat SEO?</h4>\r\n<p>ব্ল্যাক হ্যাট এসইও (<strong>Black Hat SEO</strong>) সার্চ ইঞ্জিনগুলির গাইডলাইনগুলোকে কাজে লাগায় এবং পেইজ এর র&zwnj;্যাঙ্কিং বাড়ানোর জন্য নেগেটিভ পদ্ধতিগুলি ব্যবহার করে।</p>\r\n<figure class=\"wp-block-image size-large\"><img class=\"wp-image-3134\" src=\"http://asifrakib.com/wp-content/uploads/2021/03/Black-Hat-SEO-1.jpg\" alt=\"Black Hat SEO\" width=\"100\" height=\"100\" loading=\"lazy\"></figure>\r\n<ul>\r\n<li>এটি আনএথিকাল এসইও হিসাবে বিবেচিত হয়।</li>\r\n<li>লিঙ্ক স্প্যাম, কীওয়ার্ড স্টাফিং, ক্লোকিং, হিডেন লিঙ্ক এবং টেক্সট কয়েকটি ব্ল্যাক হ্যাট এসইও এর কৌশল।</li>\r\n<li>ব্ল্যাক হ্যাট এসইও এর অধীনে ব্যবহৃত কৌশলগুলি সার্চ ইঞ্জিনগুলির নির্দেশিকাগুলির পরিপন্থী এবং তাই এগুলো নিষিদ্ধ বা কালো তালিকাভুক্ত।</li>\r\n<li>ব্ল্যাক হ্যাট এসইও ব্যবহার করে ওয়েবসাইটগুলি র&zwnj;্যাঙ্কিংয়ে দ্রুত বৃদ্ধি লাভ করে তবে এই পরিবর্তনটি অনাকাঙ্ক্ষিত ।</li>\r\n</ul>\r\n<h4 class=\"wp-block-heading\"><span id=\"Grey_Hat_SEO\" class=\"ez-toc-section\"></span>Grey Hat SEO?</h4>\r\n<p>গ্রে হ্যাট এসইও (<strong>Grey Hat SEO</strong>) হ&rsquo;ল এসইও যা ঝুঁকি নেয় অর্থাত্ ব্ল্যাক হ্যাট এসইওর সীমানা নির্ধারণ করতে পারে এমন কৌশল ব্যবহার করে।</p>\r\n<figure class=\"wp-block-image size-large\"><img class=\"wp-image-3135\" src=\"http://asifrakib.com/wp-content/uploads/2021/03/Grey-Hat-SEO-1.jpg\" alt=\"Grey Hat SEO\" width=\"100\" height=\"100\" loading=\"lazy\"></figure>\r\n<ul>\r\n<li>গ্রে হ্যাট এসইও কৌশলগুলির মধ্যে কিছু ক্ষেত্রে বৈধ এবং আবার কিছু অবৈধ।</li>\r\n<li>ডোরওয়ে পেইজএস, গেটওয়ে পেইজএস, ডুপলিকেট কন্টেন্ট এগুলো হ&rsquo;ল গ্রে হ্যাট এসইও।</li>\r\n</ul>\r\n<h3 class=\"wp-block-heading\"><span id=\"Keyword_Research\" class=\"ez-toc-section\"></span>Keyword Research</h3>\r\n<p>কীওয়ার্ড অনুসন্ধান হল (Keyword Research), ব্যবহারকারীর দ্বারা সার্চ ইঞ্জিনে তথ্য সন্ধানের জন্য যে ধরনের শব্দ ব্যাবহার করে থাকে তা খুঁজে বের করা।</p>\r\n<p>এই কীওয়ার্ডগুলি একক শব্দ বা দীর্ঘ-শব্দ পদ হতে পারে। কীওয়ার্ড গবেষণা একটি গুরুত্বপূর্ণ অংশ এসইও এঁর জন্য, কারণ এটির দ্বারা দর্শনার্থীদের ব্যবহৃত কীওয়ার্ড গুলো কে খুঁজে বের করা হয় জেন সেই দর্শনার্থীগুলো ওয়েবসাইট এ প্রবেশ করাতে পারে ।</p>', NULL, NULL, '2024-11-06 13:38:38', '2024-11-06 13:38:38'),
(5, 3, 'en', 'On Page SEO', '<p>On Page SEO</p>\r\n<p>অন পেইজ অপ্টিমাইজেশন (<strong>On Page SEO</strong>) হোয়াইট হ্যাট এসইওর একটি অংশ। এই অন পেইজ অপ্টিমাইজেশন ওয়েবসাইট এর ফলাফলকে সার্চ ইঞ্জিনে আসতে সাহায্য করে থাকে ।</p>\r\n<p>নিম্নলিখিত পয়েন্ট গুলো অন পেইজ অপ্টিমাইজেশনের জন্য ব্যাবহার করা হয়</p>\r\n<ul>\r\n<li>Keyword Analysis</li>\r\n<li>Competitor Analysis (Website)</li>\r\n<li>Title Optimization</li>\r\n<li>Meta Description Optimization</li>\r\n<li>Heading (H1, H2, H3, H4, H5, H6)</li>\r\n<li>Blod</li>\r\n<li>Hyperlink</li>\r\n<li>Alt Text</li>\r\n<li>Permalink/ Slug/ URL Optimization</li>\r\n<li>Image Optimization</li>\r\n<li>Css &amp; JavaScript Optimization</li>\r\n<li>Speed Optimization</li>\r\n<li>Internal Linking</li>\r\n<li>External Linking</li>\r\n<li>Sitemap</li>\r\n<li>Robots.txt</li>\r\n<li>Search Console Setup</li>\r\n<li>Google Analytics</li>\r\n</ul>\r\n<p>Content Optimization</p>\r\n<p>কন্টেন্ট অপ্টিমাইজেশন (<strong><a href=\"https://asifrakib.com/how-to-become-a-content-creator/\" target=\"_blank\" rel=\"noreferrer noopener\">Content Optimization</a></strong>) বলতে সাইটের পৃষ্ঠাগুলিকে আরও তথ্যবহুল এবং আকর্ষণীয় করে তোলার জন্য ব্যবহৃত কৌশলগুলিকে বোঝায় &ndash; এবং তা সার্চ ইঞ্জিন এবং দর্শনার্থীদের জন্য করা হয় । এই বিষয়বস্তুটির মধ্যে রয়েছে &ndash; Title, Meta Description, Image, Alt text, Tag etc.</p>\r\n<ul>\r\n<li>ওয়েবসাইটের কন্টেন্ট অবশ্যই জেনুইন হতে হবে, কোনও ওয়েবসাইট থেকে অনুলিপি করা যাবে না।</li>\r\n<li>বিষয়বস্তু অবশ্যই সাইটের সাথে প্রাসঙ্গিক এবং মূলশব্দ সমৃদ্ধ হতে হবে।</li>\r\n<li>ওয়েব পৃষ্ঠাগুলিতে উপস্থিত সামগ্রীগুলি একটি পেইজ এর সাথে অপরের সংযোগ স্থাপন করতে হবে যাতে ভিজিটর সাইটে আরও বেশি সময় ব্যয় করে।</li>\r\n<li>শিরোনামটি অবশ্যই পেইজ সাথে প্রাসঙ্গিক হতে হবে এবং প্রতিটি পৃষ্ঠার জন্য একই হবে না।</li>\r\n<li>সাইটে অবশ্যই কোনও ভাঙা লিঙ্ক থাকবে না।</li>\r\n<li>চিত্রগুলি এবং অ্যাঙ্কর ট্যাগটি অবশ্যই যথাযথভাবে অপ্টিমাইজ করা থাকতে হবে।</li>\r\n</ul>\r\n<p>Off Page SEO</p>\r\n<p>অফ পেইজ অপ্টিমাইজেশন (Off Page SEO) হ&rsquo;ল হোয়াইট হ্যাট এসইওর একটি গুরুত্বপূর্ণ অঙ্গ, এটি অন পেইজ এসইওর চেয়েও গুরুত্বপূর্ণ। কারণ লিঙ্ক বিল্ডিং অফ পেইজ এর প্রধান অংশ, যা যেকোনো সাইটকে র&zwnj;্যাঙ্ক করতে সাহায্য করে থাকে ।</p>\r\n<p>অফ পেইজ পেইজ এসইওর অধীনে ব্যবহৃত কৌশলগুলি হ&rsquo;ল &ndash;</p>\r\n<ul>\r\n<li>Back linking</li>\r\n<li>Directory Submission</li>\r\n<li>Blogging</li>\r\n<li>Social Bookmarking</li>\r\n<li>Forum Posting</li>\r\n<li>Blog Commenting</li>\r\n<li>Photo Sharing</li>\r\n<li>Video Marketing</li>\r\n<li>Local Listing</li>\r\n<li>Article/PDF Submission</li>\r\n<li>Question-answer site</li>\r\n<li>Business Reviews</li>\r\n<li>Press Release</li>\r\n<li>CSS Submission</li>\r\n</ul>\r\n<p>Google Search Console or Webmaster Tool</p>\r\n<p>গুগল ওয়েবমাস্টার অথবা সার্চ কনসোল (Google Search Console or Webmaster Tool) এর কাজ হল ওয়েবসাইট কে গুগলে ইনডেক্স করার জন্য রিকোয়েস্ট করা।</p>\r\n<p>যার দরুন গুগল এর বট ওয়েবসাইট এ এসে ভাল মত ওয়েবসাইট টিকে পর্যালোচনা করবে এবং গুগল এর নিয়ম যদি ঠিক মত মেনে ওয়েবসাইট এর কাজ করা হয় তাহলে গুগল সেই ওয়েবসাইট টিকে তার ডাটাবেসে সংযুক্ত করবে।</p>\r\n<p>নির্ধারিত সময় ৪ ঘণ্টা থেকে ৪ দিন পর্যন্ত নিতে পারে, কখনো এই সময় বেরে ১/২ সপ্তাহেও পরিণত হতে পারে।</p>\r\n<p>Google Analytics</p>\r\n<p>গুগল অ্যানালিটিক্স (গুগলে Analytics) এর মাধ্যমে ওয়েবসাইট এ কি রকম ভিজিটর আসছে, কতোখন থাকছে, কি কি করছে শব কিছু পর্যবেক্ষণ করা যাবে।</p>\r\n<p>পরিশংখান এর উপর বিশ্লেষণ করে ওয়েবসাইটটিকে ব্যাবহার কারিদের জন্য আরও উপযোগী করে তোলা যাবে এই অ্যানালিটিক্স এর মাধ্যমে।</p>\r\n<p><strong>Summery</strong></p>\r\n<p>এসইও জানতে হলে বা ভালো মত এঁর উপর কাজ করতে চাইলে উপরের পয়েন্ট গুলোকে ভালো করে আয়ত্ত করতে হবে, এবং তা ক্রমাগত করে যেতে হবে, সব সময় চেষ্টা করতে হবে হাতে কলমে কাজ করার ।</p>\r\n<p>তাহলেই একজন ভালো মানের এসইও এক্সপার্ট হিসেবে নিজেকে তৈরি করা যাবে ।</p>', 'On Page SEO', 'On Page SEO', '2024-11-06 13:40:55', '2025-09-20 12:27:37'),
(6, 3, 'bn', 'On Page SEO', '<h3 class=\"wp-block-heading\">On Page SEO</h3>\r\n<p>অন পেইজ অপ্টিমাইজেশন (<strong>On Page SEO</strong>) হোয়াইট হ্যাট এসইওর একটি অংশ। এই অন পেইজ অপ্টিমাইজেশন ওয়েবসাইট এর ফলাফলকে সার্চ ইঞ্জিনে আসতে সাহায্য করে থাকে ।</p>\r\n<p>নিম্নলিখিত পয়েন্ট গুলো অন পেইজ অপ্টিমাইজেশনের জন্য ব্যাবহার করা হয়</p>\r\n<ul>\r\n<li>Keyword Analysis</li>\r\n<li>Competitor Analysis (Website)</li>\r\n<li>Title Optimization</li>\r\n<li>Meta Description Optimization</li>\r\n<li>Heading (H1, H2, H3, H4, H5, H6)</li>\r\n<li>Blod</li>\r\n<li>Hyperlink</li>\r\n<li>Alt Text</li>\r\n<li>Permalink/ Slug/ URL Optimization</li>\r\n<li>Image Optimization</li>\r\n<li>Css &amp; JavaScript Optimization</li>\r\n<li>Speed Optimization</li>\r\n<li>Internal Linking</li>\r\n<li>External Linking</li>\r\n<li>Sitemap</li>\r\n<li>Robots.txt</li>\r\n<li>Search Console Setup</li>\r\n<li>Google Analytics</li>\r\n</ul>\r\n<h3 class=\"wp-block-heading\"><span id=\"Content_Optimization\" class=\"ez-toc-section\"></span>Content Optimization</h3>\r\n<p>কন্টেন্ট অপ্টিমাইজেশন (<strong><a href=\"https://asifrakib.com/how-to-become-a-content-creator/\" target=\"_blank\" rel=\"noreferrer noopener\">Content Optimization</a></strong>) বলতে সাইটের পৃষ্ঠাগুলিকে আরও তথ্যবহুল এবং আকর্ষণীয় করে তোলার জন্য ব্যবহৃত কৌশলগুলিকে বোঝায় &ndash; এবং তা সার্চ ইঞ্জিন এবং দর্শনার্থীদের জন্য করা হয় । এই বিষয়বস্তুটির মধ্যে রয়েছে &ndash; Title, Meta Description, Image, Alt text, Tag etc.</p>\r\n<ul>\r\n<li>ওয়েবসাইটের কন্টেন্ট অবশ্যই জেনুইন হতে হবে, কোনও ওয়েবসাইট থেকে অনুলিপি করা যাবে না।</li>\r\n<li>বিষয়বস্তু অবশ্যই সাইটের সাথে প্রাসঙ্গিক এবং মূলশব্দ সমৃদ্ধ হতে হবে।</li>\r\n<li>ওয়েব পৃষ্ঠাগুলিতে উপস্থিত সামগ্রীগুলি একটি পেইজ এর সাথে অপরের সংযোগ স্থাপন করতে হবে যাতে ভিজিটর সাইটে আরও বেশি সময় ব্যয় করে।</li>\r\n<li>শিরোনামটি অবশ্যই পেইজ সাথে প্রাসঙ্গিক হতে হবে এবং প্রতিটি পৃষ্ঠার জন্য একই হবে না।</li>\r\n<li>সাইটে অবশ্যই কোনও ভাঙা লিঙ্ক থাকবে না।</li>\r\n<li>চিত্রগুলি এবং অ্যাঙ্কর ট্যাগটি অবশ্যই যথাযথভাবে অপ্টিমাইজ করা থাকতে হবে।</li>\r\n</ul>\r\n<h3 class=\"wp-block-heading\"><span id=\"Off_Page_SEO\" class=\"ez-toc-section\"></span>Off Page SEO</h3>\r\n<p>অফ পেইজ অপ্টিমাইজেশন (Off Page SEO) হ&rsquo;ল হোয়াইট হ্যাট এসইওর একটি গুরুত্বপূর্ণ অঙ্গ, এটি অন পেইজ এসইওর চেয়েও গুরুত্বপূর্ণ। কারণ লিঙ্ক বিল্ডিং অফ পেইজ এর প্রধান অংশ, যা যেকোনো সাইটকে র&zwnj;্যাঙ্ক করতে সাহায্য করে থাকে ।</p>\r\n<p>অফ পেইজ পেইজ এসইওর অধীনে ব্যবহৃত কৌশলগুলি হ&rsquo;ল &ndash;</p>\r\n<ul>\r\n<li>Back linking</li>\r\n<li>Directory Submission</li>\r\n<li>Blogging</li>\r\n<li>Social Bookmarking</li>\r\n<li>Forum Posting</li>\r\n<li>Blog Commenting</li>\r\n<li>Photo Sharing</li>\r\n<li>Video Marketing</li>\r\n<li>Local Listing</li>\r\n<li>Article/PDF Submission</li>\r\n<li>Question-answer site</li>\r\n<li>Business Reviews</li>\r\n<li>Press Release</li>\r\n<li>CSS Submission</li>\r\n</ul>\r\n<h3 class=\"wp-block-heading\"><span id=\"Google_Search_Console_or_Webmaster_Tool\" class=\"ez-toc-section\"></span>Google Search Console or Webmaster Tool</h3>\r\n<p>গুগল ওয়েবমাস্টার অথবা সার্চ কনসোল (Google Search Console or Webmaster Tool) এর কাজ হল ওয়েবসাইট কে গুগলে ইনডেক্স করার জন্য রিকোয়েস্ট করা।</p>\r\n<p>যার দরুন গুগল এর বট ওয়েবসাইট এ এসে ভাল মত ওয়েবসাইট টিকে পর্যালোচনা করবে এবং গুগল এর নিয়ম যদি ঠিক মত মেনে ওয়েবসাইট এর কাজ করা হয় তাহলে গুগল সেই ওয়েবসাইট টিকে তার ডাটাবেসে সংযুক্ত করবে।</p>\r\n<p>নির্ধারিত সময় ৪ ঘণ্টা থেকে ৪ দিন পর্যন্ত নিতে পারে, কখনো এই সময় বেরে ১/২ সপ্তাহেও পরিণত হতে পারে।</p>\r\n<h3 class=\"wp-block-heading\"><span id=\"Google_Analytics\" class=\"ez-toc-section\"></span>Google Analytics</h3>\r\n<p>গুগল অ্যানালিটিক্স (গুগলে Analytics) এর মাধ্যমে ওয়েবসাইট এ কি রকম ভিজিটর আসছে, কতোখন থাকছে, কি কি করছে শব কিছু পর্যবেক্ষণ করা যাবে।</p>\r\n<p>পরিশংখান এর উপর বিশ্লেষণ করে ওয়েবসাইটটিকে ব্যাবহার কারিদের জন্য আরও উপযোগী করে তোলা যাবে এই অ্যানালিটিক্স এর মাধ্যমে।</p>\r\n<h4 class=\"wp-block-heading\"><span id=\"Summery\" class=\"ez-toc-section\"></span><strong>Summery</strong></h4>\r\n<p>এসইও জানতে হলে বা ভালো মত এঁর উপর কাজ করতে চাইলে উপরের পয়েন্ট গুলোকে ভালো করে আয়ত্ত করতে হবে, এবং তা ক্রমাগত করে যেতে হবে, সব সময় চেষ্টা করতে হবে হাতে কলমে কাজ করার ।</p>\r\n<p>তাহলেই একজন ভালো মানের এসইও এক্সপার্ট হিসেবে নিজেকে তৈরি করা যাবে ।</p>', NULL, NULL, '2024-11-06 13:40:55', '2024-11-06 13:40:55'),
(9, 5, 'en', 'netwrok diagram', '<p>some text</p>', 'Advance Web Development with PHP & Laravel 🚀 Online Live Course!', 'Advance Web Development with PHP & Laravel 🚀 Online Live Course!', '2025-09-20 09:29:18', '2025-09-20 12:25:33'),
(10, 5, 'bn', 'netwrok diagram', '<p>some text</p>', NULL, NULL, '2025-09-20 09:29:18', '2025-09-20 09:29:18'),
(11, 6, 'en', 'Why SEO Required for Website?', '<p>What is SEO?</p>\r\n<p>&nbsp;</p>\r\n<p>What is SEO?<br>এসইও (SEO) এর অর্থ সার্চ ইঞ্জিন অপটিমাইজেশন (Search Engine Optimization)।<br>এটি একটি মাধ্যম যার দাড়া সার্চ ইঞ্জিনের ফলাফল পৃষ্ঠায় কোনও ওয়েবসাইটের দৃশ্যমানতা বাড়াতে সাহায্য করে।</p>\r\n<p>Why we use SEO?<br>এসইও ফল পৃষ্ঠায় ওয়েবসাইটকে আরও ভাল র&zwnj;্যাঙ্ক করতে সহায়তা করে।</p>\r\n<p>তাই সার্চ ইঞ্জিন অপটিমাইজেশন দারা ভাল র&zwnj;্যাঙ্কিং এর কারণে ওয়েবসাইটটি আরও ট্রাফিক পাওয়া যায়, উন্নত এক্সপোজার এবং উপার্জনের আরও সুযোগ তৈরি করতে পারা জায়।</p>\r\n<p>What are search engines?<br>সার্চ ইঞ্জিন অপ্টিমাইজেশন সম্পূর্ণরূপে সার্চ ইঞ্জিনের উপর নির্ভর করে। তাহলে আমাদের জান্তে হবে কি কি সার্চ ইঞ্জিন আছে ।</p>\r\n<p>সার্চ ইঞ্জিন সফ্টওয়্যারের নকশা করা হয়েছে ওয়ার্ল্ড ওয়াইড ওয়েবে তথ্য অনুসন্ধানের জন্য ।</p>\r\n<p>Google, Yahoo, Bing, Baidu, Ask, AOL Search, WOW, WebCrawler, MyWebSearch, Infospace, Info, Dogpile, DuckDuckGo, Blekko, and Contenko কয়েকটি সার্চ ইঞ্জিনের নাম।</p>\r\n<p>Google হল শীর্ষস্থানীয় সার্চ ইঞ্জিন এবং ৮০% &ndash; ৯০% লোক বিশ্বজুড়ে এটি ব্যবহার করে থাকে । বাকি ২০% &ndash; ১০% উল্লিখিত অন্যান্য সার্চ ইঞ্জিন ব্যবহার করে থাকে।</p>\r\n<p>How does search engine work?<br>সার্চ ইঞ্জিনের দুটি প্রধান কার্য রয়েছেঃ<br>ক্রলিং এবং ইনডেক্সিং এছাড়াও প্রাসঙ্গিক ফলাফল সরবরাহ করা।</p>\r\n<p>সার্চ ইঞ্জিনগুলি ওয়েবসাইটের সোর্স কোডটি পড়তে ক্রোলার বা স্পাইডার নামক প্রোগ্রামগুলি ব্যবহার করে থাকে এবং তাদের স্থানীয় সার্ভারে এই ডেটা সংরক্ষণ করে। এই কৌশলটিকে ওয়েবসাইটের ক্রলিং বলা হয়।</p>\r\n<p>একটি ওয়েবসাইট সাধারণত বছরে 3 থেকে 4 বার ক্রল করা হয়।</p>\r\n<p>এর পরে, ইনডেক্সার ক্রলারের স্থানীয় সার্ভার থেকে ডেটা নেয় এবং সেই ডেটা গুলিকে হোটেল, হাসপাতাল, স্কুল, রেস্তোঁরা ইত্যাদির বিভাগে ভাগ করে মূল ডাটাবেসে সংরক্ষণ করে থাকে ।</p>\r\n<p>রাঙ্ক অ্যালগরিদম এমন একটি প্রোগ্রাম যা ওয়েবসাইটের ডেটা অনুসারে ওয়েবসাইটকে স্থান দেয়, যখন কোন ব্যবহারকারী সার্চ ইঞ্জিনে কোনও ক্যোয়ারী টাইপ করে, সার্চ ইঞ্জিনটি তাদের ডাটাবেসের কীওয়ার্ডগুলির সাথে মিলিয়ে এবং র&zwnj;্যাঙ্ক অ্যালগরিদম দ্বারা নির্ধারিত র&zwnj;্যাঙ্ক অনুসারে কীওয়ার্ড যুক্ত ওয়েবসাইটটি উপস্থাপন করে।</p>', NULL, NULL, '2025-10-11 05:41:13', '2025-10-11 05:42:26'),
(12, 6, 'bn', 'Why SEO Required for Website?', '<h3 class=\"title\">What is SEO?</h3>\r\n<p>&nbsp;</p>\r\n<p>What is SEO?<br>এসইও (SEO) এর অর্থ সার্চ ইঞ্জিন অপটিমাইজেশন (Search Engine Optimization)।<br>এটি একটি মাধ্যম যার দাড়া সার্চ ইঞ্জিনের ফলাফল পৃষ্ঠায় কোনও ওয়েবসাইটের দৃশ্যমানতা বাড়াতে সাহায্য করে।</p>\r\n<p>Why we use SEO?<br>এসইও ফল পৃষ্ঠায় ওয়েবসাইটকে আরও ভাল র&zwnj;্যাঙ্ক করতে সহায়তা করে।</p>\r\n<p>তাই সার্চ ইঞ্জিন অপটিমাইজেশন দারা ভাল র&zwnj;্যাঙ্কিং এর কারণে ওয়েবসাইটটি আরও ট্রাফিক পাওয়া যায়, উন্নত এক্সপোজার এবং উপার্জনের আরও সুযোগ তৈরি করতে পারা জায়।</p>\r\n<p>What are search engines?<br>সার্চ ইঞ্জিন অপ্টিমাইজেশন সম্পূর্ণরূপে সার্চ ইঞ্জিনের উপর নির্ভর করে। তাহলে আমাদের জান্তে হবে কি কি সার্চ ইঞ্জিন আছে ।</p>\r\n<p>সার্চ ইঞ্জিন সফ্টওয়্যারের নকশা করা হয়েছে ওয়ার্ল্ড ওয়াইড ওয়েবে তথ্য অনুসন্ধানের জন্য ।</p>\r\n<p>Google, Yahoo, Bing, Baidu, Ask, AOL Search, WOW, WebCrawler, MyWebSearch, Infospace, Info, Dogpile, DuckDuckGo, Blekko, and Contenko কয়েকটি সার্চ ইঞ্জিনের নাম।</p>\r\n<p>Google হল শীর্ষস্থানীয় সার্চ ইঞ্জিন এবং ৮০% &ndash; ৯০% লোক বিশ্বজুড়ে এটি ব্যবহার করে থাকে । বাকি ২০% &ndash; ১০% উল্লিখিত অন্যান্য সার্চ ইঞ্জিন ব্যবহার করে থাকে।</p>\r\n<p>How does search engine work?<br>সার্চ ইঞ্জিনের দুটি প্রধান কার্য রয়েছেঃ<br>ক্রলিং এবং ইনডেক্সিং এছাড়াও প্রাসঙ্গিক ফলাফল সরবরাহ করা।</p>\r\n<p>সার্চ ইঞ্জিনগুলি ওয়েবসাইটের সোর্স কোডটি পড়তে ক্রোলার বা স্পাইডার নামক প্রোগ্রামগুলি ব্যবহার করে থাকে এবং তাদের স্থানীয় সার্ভারে এই ডেটা সংরক্ষণ করে। এই কৌশলটিকে ওয়েবসাইটের ক্রলিং বলা হয়।</p>\r\n<p>একটি ওয়েবসাইট সাধারণত বছরে 3 থেকে 4 বার ক্রল করা হয়।</p>\r\n<p>এর পরে, ইনডেক্সার ক্রলারের স্থানীয় সার্ভার থেকে ডেটা নেয় এবং সেই ডেটা গুলিকে হোটেল, হাসপাতাল, স্কুল, রেস্তোঁরা ইত্যাদির বিভাগে ভাগ করে মূল ডাটাবেসে সংরক্ষণ করে থাকে ।</p>\r\n<p>রাঙ্ক অ্যালগরিদম এমন একটি প্রোগ্রাম যা ওয়েবসাইটের ডেটা অনুসারে ওয়েবসাইটকে স্থান দেয়, যখন কোন ব্যবহারকারী সার্চ ইঞ্জিনে কোনও ক্যোয়ারী টাইপ করে, সার্চ ইঞ্জিনটি তাদের ডাটাবেসের কীওয়ার্ডগুলির সাথে মিলিয়ে এবং র&zwnj;্যাঙ্ক অ্যালগরিদম দ্বারা নির্ধারিত র&zwnj;্যাঙ্ক অনুসারে কীওয়ার্ড যুক্ত ওয়েবসাইটটি উপস্থাপন করে।</p>', NULL, NULL, '2025-10-11 05:41:13', '2025-10-11 05:41:13');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `url` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `image`, `url`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Laravel', 'uploads/custom-images/wsus-img-2024-10-30-09-43-44-2300.png', 'https://laravel.com/', 1, '2024-10-31 04:43:45', '2024-10-31 04:43:45'),
(2, 'Facebook', 'uploads/custom-images/wsus-img-2024-11-05-10-30-19-1847.png', 'https://facebook.com', 1, '2024-11-05 22:30:19', '2024-11-05 22:30:19'),
(3, 'Google', 'uploads/custom-images/wsus-img-2024-11-05-10-34-04-2882.png', 'https://google.com', 1, '2024-11-05 22:34:04', '2024-11-05 22:34:04'),
(4, 'Adobe', 'uploads/custom-images/wsus-img-2024-11-05-10-36-15-6133.png', 'https://www.adobe.com', 1, '2024-11-05 22:36:15', '2024-11-05 22:36:15'),
(5, 'Namecheap', 'uploads/custom-images/wsus-img-2024-11-05-10-39-19-7413.png', 'https://namecheap.com', 1, '2024-11-05 22:39:19', '2024-11-05 22:39:19'),
(6, 'Godady', 'uploads/custom-images/wsus-img-2024-11-05-10-45-00-9670.png', 'https://www.godaddy.com/pt-pt', 1, '2024-11-05 22:45:00', '2024-11-05 22:45:00'),
(7, 'Freelancher', 'uploads/custom-images/wsus-img-2024-11-06-09-33-10-1081.png', 'https://freelancher.com', 1, '2024-11-06 09:33:10', '2024-11-06 09:33:10'),
(8, 'Upwork', 'uploads/custom-images/wsus-img-2024-11-06-09-35-10-6016.png', 'https://upwork.com', 1, '2024-11-06 09:35:10', '2024-11-06 09:35:10'),
(9, 'Fiverr', 'uploads/custom-images/wsus-img-2024-11-06-09-37-55-3261.png', 'https://fiverr.com', 1, '2024-11-06 09:37:55', '2024-11-06 09:37:55');

-- --------------------------------------------------------

--
-- Table structure for table `certificate_builders`
--

CREATE TABLE `certificate_builders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `background` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `sub_title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `signature` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `certificate_builders`
--

INSERT INTO `certificate_builders` (`id`, `background`, `title`, `sub_title`, `description`, `signature`, `created_at`, `updated_at`) VALUES
(1, 'uploads/website-images/certificate.png', 'Awarded to [student_name]', 'For completing [course]', 'This certificate is awarded to recognize the successful completion of the course [course] offered on the platform [platform_name] by [instructor_name]. The recipient,[student_name], has demonstrated commendable dedication and proficiency and has successfully completed the course on \r\n[date].', 'uploads/custom-images/wsus-img-2025-10-11-03-40-18-6079.png', '2024-05-15 21:56:38', '2025-10-11 09:40:18');

-- --------------------------------------------------------

--
-- Table structure for table `certificate_builder_items`
--

CREATE TABLE `certificate_builder_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `element_id` varchar(255) DEFAULT NULL,
  `x_position` varchar(255) DEFAULT NULL,
  `y_position` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `certificate_builder_items`
--

INSERT INTO `certificate_builder_items` (`id`, `element_id`, `x_position`, `y_position`, `created_at`, `updated_at`) VALUES
(1, 'title', '326.99993896484375', '208', NULL, '2024-05-15 23:00:14'),
(2, 'sub_title', '377.00006103515625', '249', NULL, '2024-05-16 04:05:19'),
(3, 'description', '25', '306', NULL, '2024-05-16 04:45:02'),
(4, 'signature', '401', '412.99998474121094', NULL, '2024-05-16 04:14:05');

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `state_id` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `configurations`
--

CREATE TABLE `configurations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `config` varchar(255) NOT NULL,
  `value` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `configurations`
--

INSERT INTO `configurations` (`id`, `config`, `value`, `created_at`, `updated_at`) VALUES
(1, 'setup_complete', '1', '2024-08-10 18:13:31', '2024-10-30 02:17:20'),
(2, 'setup_stage', '5', '2024-08-10 18:13:31', '2024-10-30 02:17:20');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `phone`, `subject`, `message`, `created_at`, `updated_at`) VALUES
(1, 'Azim Hossain', 'azim.hossainit@gmail.com', NULL, 'Test', 'Hello,', '2025-10-11 06:47:37', '2025-10-11 06:47:37'),
(2, 'Azim Hossain', 'azim.hossainit@gmail.com', NULL, 'Test', 'Hello', '2025-10-11 06:53:48', '2025-10-11 06:53:48');

-- --------------------------------------------------------

--
-- Table structure for table `contact_sections`
--

CREATE TABLE `contact_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone_one` varchar(255) DEFAULT NULL,
  `phone_two` varchar(255) DEFAULT NULL,
  `email_one` varchar(255) DEFAULT NULL,
  `email_two` varchar(255) DEFAULT NULL,
  `map` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_sections`
--

INSERT INTO `contact_sections` (`id`, `address`, `phone_one`, `phone_two`, `email_one`, `email_two`, `map`, `created_at`, `updated_at`) VALUES
(1, 'Address: Holding# 927, Manikpur, Munshiganj Sadar, Munshiganj', '+8801624965170', '+8801345569068', 'info@atsskill.com', 'azim.hossainit@gmail.com', 'https://www.google.com/maps/place/%E0%A6%AE%E0%A6%BE%E0%A6%A8%E0%A6%BF%E0%A6%95%E0%A6%AA%E0%A7%81%E0%A6%B0/@23.5531767,90.5299232,17.58z/data=!4m14!1m7!3m6!1s0x3755ad0065011ead:0x21ef3687fc84af8b!2z4Kaq4KeH4KafICYg4Kat4KeH4KafIOCmruCngeCmqOCnjeCmuOCngOCml-CmnuCnjeCmnA!8m2!3d23.5532616!4d90.5304531!16s%2Fg%2F11y3rtzy1t!3m5!1s0x3755ade1625c99a7:0xeefb91c6c964a238!8m2!3d23.5540072!4d90.5289153!16s%2Fg%2F1hc28_dw9?entry=ttu&g_ep=EgoyMDI1MTAwOC4wIKXMDSoASAFQAw%3D%3D', '2024-11-06 11:13:28', '2025-10-11 10:17:36');

-- --------------------------------------------------------

--
-- Table structure for table `counter_sections`
--

CREATE TABLE `counter_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `total_student_count` int(11) DEFAULT NULL,
  `total_instructor_count` int(11) DEFAULT NULL,
  `total_courses_count` int(11) DEFAULT NULL,
  `total_awards_count` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `counter_section_translations`
--

CREATE TABLE `counter_section_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `counter_section_id` bigint(20) UNSIGNED NOT NULL,
  `lang_code` varchar(255) NOT NULL,
  `section_title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `author_id` int(11) NOT NULL DEFAULT 0,
  `coupon_code` varchar(255) NOT NULL,
  `offer_percentage` decimal(8,2) NOT NULL,
  `expired_date` varchar(255) NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `min_price` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupon_histories`
--

CREATE TABLE `coupon_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `author_id` int(11) NOT NULL DEFAULT 0,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `coupon_code` varchar(255) NOT NULL,
  `coupon_id` int(11) NOT NULL,
  `discount_amount` decimal(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `instructor_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` enum('course','webinar') NOT NULL DEFAULT 'course',
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `seo_description` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `duration` int(11) DEFAULT NULL,
  `timezone` varchar(255) DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `demo_video_storage` enum('upload','youtube','vimeo','external_link','aws') NOT NULL DEFAULT 'upload',
  `demo_video_source` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `capacity` int(11) DEFAULT NULL,
  `price` double NOT NULL DEFAULT 0,
  `discount` double DEFAULT NULL,
  `certificate` tinyint(1) NOT NULL DEFAULT 0,
  `downloadable` tinyint(1) NOT NULL DEFAULT 0,
  `partner_instructor` tinyint(1) NOT NULL DEFAULT 0,
  `qna` tinyint(1) NOT NULL DEFAULT 0,
  `message_for_reviewer` text DEFAULT NULL,
  `status` enum('active','is_draft','inactive') NOT NULL DEFAULT 'is_draft',
  `is_approved` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `instructor_id`, `category_id`, `type`, `title`, `slug`, `seo_description`, `start_date`, `duration`, `timezone`, `thumbnail`, `demo_video_storage`, `demo_video_source`, `description`, `capacity`, `price`, `discount`, `certificate`, `downloadable`, `partner_instructor`, `qna`, `message_for_reviewer`, `status`, `is_approved`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1004, 10, 'course', 'Web Design', 'web-design-2', 'Have you ever wondered who created the layouts of the websites that you usually visit?', NULL, 600, NULL, '/uploads/store/photos/1/Web-Thumbnail.jpg', 'youtube', 'https://youtu.be/5FzN9iOGeeg?si=c82QRb_wCTwcnQiN', '<p>In this course we gonna learn laravel from basic to advance and create a real life news portal project from scratch. If you are new to laravel, first you need to learn laravel. Then making a project for strong building your laravel knowledge. We are try to show here how the laravel actually work, How MVC pattern working on project. I hope you got good knowledge about laravel and know how to make a project from scratch.</p>', 10000, 6000, 1000, 1, 0, 0, 1, 'আপনি আপনার কোর্সের এর অভিজ্ঞতা লিখুন', 'active', 'approved', '2024-11-06 12:08:13', '2025-10-10 14:40:02', NULL),
(2, 1002, 9, 'course', 'Larvel Ecommerce Build Short A to Z Course', 'larvel-ecommerce-build-short-a-to-z-course', NULL, NULL, 12000, NULL, '/uploads/store/photos/1/create-website-using-php-laravel-livewire-saas-tailwind-css.jpg', 'youtube', 'https://youtu.be/jdCMFkGo6nY?si=dXPsxkVMsRsb4YGL', '<p>In this course we gonna learn how to make a full dynamic ecommerce website from scratch by laravel ajax jquery.</p>\r\n<p>I hope this course are really help you to stablish your knowledge about laravel framework. In this course we gonna make a single vendor ecommerce with various payment gateway like stripe,2checkout,paypal and most important ssl commerze for Bangladeshi payment gateway. So guy’s i hope you love this course and rating this.</p>', 10000, 1, 0, 1, 0, 0, 1, 'কোর্স এর অভিজ্ঞতা লিখুন', 'active', 'approved', '2024-11-06 12:28:41', '2025-09-26 10:34:47', NULL),
(3, 1006, 8, 'course', 'Passive Income From Marketplace By Laravel Script', 'passive-income-from-marketplace-by-laravel-script', NULL, NULL, 30, NULL, '/uploads/store/photos/1/laravel.dde3472dab6e8ba7e665.jpg', 'youtube', 'https://www.youtube.com/watch?v=SqcY0GlETPk', '<p>In this course we gonna learn how to make a php laravel script for script selling marketplace from scratch. I hope you got a better knowledge about this course cause. We all are know that codecanyon is one of the best marketplace for selling your script. In this course we are try to upload our developing script on codecanyon or other marketplace. I teach you how to write standard code, how to design your preview image and thumbnail. How to write a well documentation for your script and many more. so i hope you enjoyed this course very well.</p>', 10000, 1, 1, 1, 0, 0, 1, 'wire your review', 'active', 'approved', '2024-11-06 12:38:49', '2025-09-09 10:18:23', NULL),
(4, 1004, 8, 'course', 'Web Design', 'web-design-1', 'Have you ever wondered who created the layouts of the websites that you usually visit?', NULL, 600, NULL, '/uploads/store/photos/1/Web-Thumbnail.jpg', 'youtube', 'https://youtu.be/5FzN9iOGeeg?si=c82QRb_wCTwcnQiN', '<p>In this course we gonna learn laravel from basic to advance and create a real life news portal project from scratch. If you are new to laravel, first you need to learn laravel. Then making a project for strong building your laravel knowledge. We are try to show here how the laravel actually work, How MVC pattern working on project. I hope you got good knowledge about laravel and know how to make a project from scratch.</p>', 10000, 6000, 1000, 1, 0, 0, 1, 'আপনি আপনার কোর্সের এর অভিজ্ঞতা লিখুন', 'active', 'approved', '2024-11-06 12:08:13', '2025-09-03 01:59:22', NULL),
(5, 1004, 8, 'course', 'Web Design', 'web-design', 'Have you ever wondered who created the layouts of the websites that you usually visit?', NULL, 600, NULL, '/uploads/store/photos/1/Web-Thumbnail.jpg', 'youtube', 'https://youtu.be/5FzN9iOGeeg?si=c82QRb_wCTwcnQiN', '<p>In this course we gonna learn laravel from basic to advance and create a real life news portal project from scratch. If you are new to laravel, first you need to learn laravel. Then making a project for strong building your laravel knowledge. We are try to show here how the laravel actually work, How MVC pattern working on project. I hope you got good knowledge about laravel and know how to make a project from scratch.</p>', 10000, 6000, 1000, 1, 0, 0, 1, 'আপনি আপনার কোর্সের এর অভিজ্ঞতা লিখুন', 'active', 'approved', '2024-11-06 12:08:13', '2025-09-03 01:59:22', NULL),
(6, 1004, 2, 'course', 'test course', 'test-course', 'test desc', NULL, 30, NULL, '/uploads/store/photos/2/Screenshot_4.png', 'youtube', 'https://www.youtube.com/watch?v=SqcY0GlETPk', '<p>someting rq</p>', 10000, 1, 1, 1, 0, 1, 1, 'hello', 'active', 'approved', '2025-09-26 09:41:18', '2025-09-26 09:43:05', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `course_categories`
--

CREATE TABLE `course_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `order` int(11) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `show_at_trending` tinyint(1) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course_categories`
--

INSERT INTO `course_categories` (`id`, `slug`, `order`, `icon`, `parent_id`, `show_at_trending`, `status`, `created_at`, `updated_at`) VALUES
(1, 'laravel-learning', NULL, 'uploads/custom-images/wsus-img-2024-11-05-10-15-37-2055.png', 1, 1, 1, '2024-11-05 22:15:37', '2025-09-26 11:02:13'),
(2, 'learn-seo', NULL, 'uploads/custom-images/wsus-img-2025-10-11-11-06-53-8926.png', NULL, 1, 1, '2024-11-05 22:16:42', '2025-10-11 05:06:53'),
(3, 'graphics-design', NULL, 'uploads/custom-images/wsus-img-2025-10-11-09-26-39-6343.jpg', NULL, 1, 1, '2024-11-05 22:17:25', '2025-10-11 03:26:39'),
(5, 'digital-marketing', NULL, 'uploads/custom-images/wsus-img-2024-11-05-10-23-48-1222.png', NULL, 1, 1, '2024-11-05 22:19:20', '2024-11-05 22:23:48'),
(7, 'ecommerce', NULL, 'uploads/custom-images/wsus-img-2025-10-11-09-02-39-7945.png', NULL, 1, 1, '2024-11-06 12:14:08', '2025-10-11 03:02:39'),
(8, 'custom-design', NULL, NULL, 1, 1, 1, '2024-11-06 12:14:33', '2024-11-06 12:14:33'),
(9, 'web-design-development', NULL, 'uploads/custom-images/wsus-img-2025-09-03-03-55-22-3817.png', 1, 1, 1, '2025-09-03 01:55:22', '2025-09-03 01:58:24'),
(10, 'design-and-development', NULL, 'uploads/custom-images/wsus-img-2025-09-20-04-37-23-2475.png', 1, 1, 1, '2025-09-20 10:37:23', '2025-09-20 10:37:23'),
(12, 'motion-graphics', NULL, 'uploads/custom-images/wsus-img-2025-10-11-09-19-30-1294.jpg', NULL, 1, 1, '2025-10-11 03:19:30', '2025-10-11 03:19:30'),
(13, 'microsoft-office-', NULL, 'uploads/custom-images/wsus-img-2025-10-11-11-22-16-1452.png', NULL, 1, 1, '2025-10-11 05:15:28', '2025-10-11 05:22:16'),
(14, 'web-development', NULL, 'uploads/custom-images/wsus-img-2025-10-11-11-31-29-7158.png', NULL, 1, 1, '2025-10-11 05:31:29', '2025-10-11 05:31:29');

-- --------------------------------------------------------

--
-- Table structure for table `course_category_translations`
--

CREATE TABLE `course_category_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_category_id` bigint(20) UNSIGNED NOT NULL,
  `lang_code` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course_category_translations`
--

INSERT INTO `course_category_translations` (`id`, `course_category_id`, `lang_code`, `name`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'Laravel Learning', '2024-11-05 22:15:37', '2024-11-05 22:15:37'),
(2, 1, 'bn', 'লারাভেল শিখুন', '2024-11-05 22:15:38', '2024-11-05 22:16:08'),
(3, 2, 'en', 'Learn SEO', '2024-11-05 22:16:42', '2024-11-05 22:16:42'),
(4, 2, 'bn', 'এসইও শিখুন', '2024-11-05 22:16:42', '2024-11-05 22:25:36'),
(5, 3, 'en', 'Graphics Design', '2024-11-05 22:17:25', '2024-11-05 22:17:25'),
(6, 3, 'bn', 'গ্রাফিক্স ডিজাইন', '2024-11-05 22:17:25', '2024-11-05 22:24:52'),
(9, 5, 'en', 'Digital Marketing', '2024-11-05 22:19:20', '2024-11-05 22:19:20'),
(10, 5, 'bn', 'ডিজিটাল মার্কেটিং', '2024-11-05 22:19:20', '2024-11-05 22:24:15'),
(13, 7, 'en', 'Ecommerce', '2024-11-06 12:14:08', '2024-11-06 12:14:08'),
(14, 7, 'bn', 'Ecommerce', '2024-11-06 12:14:08', '2024-11-06 12:14:08'),
(15, 8, 'en', 'Custom Design', '2024-11-06 12:14:33', '2024-11-06 12:14:33'),
(16, 8, 'bn', 'Custom Design', '2024-11-06 12:14:33', '2024-11-06 12:14:33'),
(17, 9, 'en', 'Web Design & Development', '2025-09-03 01:55:22', '2025-09-03 01:55:22'),
(18, 9, 'bn', 'Web Design & Development', '2025-09-03 01:55:22', '2025-09-03 01:55:22'),
(19, 10, 'en', 'Design And Development', '2025-09-20 10:37:23', '2025-09-20 10:37:23'),
(20, 10, 'bn', 'Design And Development', '2025-09-20 10:37:23', '2025-09-20 10:37:23'),
(23, 12, 'en', 'Motion Graphics', '2025-10-11 03:19:30', '2025-10-11 03:19:30'),
(24, 12, 'bn', 'Motion Graphics', '2025-10-11 03:19:30', '2025-10-11 03:19:30'),
(25, 13, 'en', 'Microsoft Office', '2025-10-11 05:15:28', '2025-10-11 05:15:28'),
(26, 13, 'bn', 'Microsoft Office', '2025-10-11 05:15:28', '2025-10-11 05:15:28'),
(27, 14, 'en', 'Web Development', '2025-10-11 05:31:29', '2025-10-11 05:31:29'),
(28, 14, 'bn', 'Web Development', '2025-10-11 05:31:29', '2025-10-11 05:31:29');

-- --------------------------------------------------------

--
-- Table structure for table `course_chapters`
--

CREATE TABLE `course_chapters` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `instructor_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `order` int(11) NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course_chapters`
--

INSERT INTO `course_chapters` (`id`, `title`, `instructor_id`, `course_id`, `order`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Introduction', 1002, 1, 1, 'active', '2024-11-06 12:16:26', '2025-09-03 01:59:45'),
(2, 'Request Lifecycle', 1002, 1, 2, 'active', '2024-11-06 12:17:01', '2024-11-06 12:17:01'),
(3, 'Service Container', 1002, 1, 3, 'active', '2024-11-06 12:17:11', '2024-11-06 12:17:11'),
(4, 'Service Provider', 1002, 1, 4, 'active', '2024-11-06 12:17:18', '2024-11-06 12:17:18'),
(5, 'Facades', 1002, 1, 5, 'active', '2024-11-06 12:17:28', '2024-11-06 12:17:28'),
(6, 'Routing,middleware,controller,model,error handling,etc', 1002, 1, 6, 'active', '2024-11-06 12:17:37', '2024-11-06 12:17:37'),
(7, 'Multiple authentication', 1002, 1, 7, 'active', '2024-11-06 12:18:23', '2024-11-06 12:18:23'),
(8, 'What you will learn from this course:', 1002, 2, 1, 'active', '2024-11-06 12:29:46', '2024-11-06 12:29:46'),
(9, 'Category ,Subcategory , Childcategory', 1002, 2, 2, 'active', '2024-11-06 12:29:56', '2024-11-06 12:29:56'),
(10, 'Bkash Rocket Nagad ,bd payment gateway', 1002, 2, 3, 'active', '2024-11-06 12:30:06', '2024-11-06 12:30:06'),
(11, 'User Role Management', 1002, 2, 4, 'active', '2024-11-06 12:30:15', '2024-11-06 12:30:15'),
(12, 'Image intervention package', 1002, 2, 5, 'active', '2024-11-06 12:30:29', '2024-11-06 12:30:29'),
(13, '1. How to develop a full project from scratch.', 1002, 3, 1, 'active', '2024-11-06 12:39:31', '2024-11-06 12:39:31'),
(14, '2. Standard laravel coding.', 1002, 3, 2, 'active', '2024-11-06 12:39:38', '2024-11-06 12:39:38'),
(15, '3. Which types of script are accept on marketplace.', 1002, 3, 3, 'active', '2024-11-06 12:39:47', '2024-11-06 12:39:47'),
(16, '4. How to write a proper documentation for any script.', 1002, 3, 4, 'active', '2024-11-06 12:39:54', '2024-11-06 12:39:54'),
(17, 'test', 1004, 6, 1, 'active', '2025-09-26 09:42:03', '2025-09-26 09:42:03');

-- --------------------------------------------------------

--
-- Table structure for table `course_chapter_items`
--

CREATE TABLE `course_chapter_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `instructor_id` bigint(20) UNSIGNED NOT NULL,
  `chapter_id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('lesson','quiz','document','live') DEFAULT 'lesson',
  `order` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_chapter_lessons`
--

CREATE TABLE `course_chapter_lessons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `instructor_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `chapter_id` bigint(20) UNSIGNED NOT NULL,
  `chapter_item_id` bigint(20) UNSIGNED NOT NULL,
  `file_path` text DEFAULT NULL,
  `storage` enum('upload','youtube','vimeo','external_link','google_drive','iframe','aws','live') DEFAULT 'upload',
  `volume` varchar(255) DEFAULT NULL,
  `duration` varchar(255) DEFAULT NULL,
  `file_type` enum('video','audio','pdf','txt','docx','iframe','image','file','live','other') DEFAULT 'video',
  `downloadable` tinyint(1) NOT NULL DEFAULT 1,
  `order` int(11) DEFAULT NULL,
  `is_free` tinyint(1) DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_delete_requests`
--

CREATE TABLE `course_delete_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `message` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_languages`
--

CREATE TABLE `course_languages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_levels`
--

CREATE TABLE `course_levels` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course_levels`
--

INSERT INTO `course_levels` (`id`, `slug`, `status`, `created_at`, `updated_at`) VALUES
(1, 'begainer', 1, '2024-11-05 22:54:06', '2024-11-05 22:54:06'),
(2, 'expert', 1, '2024-11-05 22:54:58', '2024-11-05 22:54:58');

-- --------------------------------------------------------

--
-- Table structure for table `course_level_translations`
--

CREATE TABLE `course_level_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_level_id` bigint(20) UNSIGNED NOT NULL,
  `lang_code` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course_level_translations`
--

INSERT INTO `course_level_translations` (`id`, `course_level_id`, `lang_code`, `name`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'Beginner', '2024-11-05 22:54:07', '2025-10-11 09:35:58'),
(2, 1, 'bn', 'Begainer', '2024-11-05 22:54:07', '2024-11-05 22:54:07'),
(3, 2, 'en', 'Expert', '2024-11-05 22:54:58', '2024-11-05 22:54:58'),
(4, 2, 'bn', 'এক্সপার্ট', '2024-11-05 22:54:58', '2024-11-05 22:55:21');

-- --------------------------------------------------------

--
-- Table structure for table `course_live_classes`
--

CREATE TABLE `course_live_classes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `lesson_id` bigint(20) UNSIGNED NOT NULL,
  `start_time` varchar(255) DEFAULT NULL,
  `type` enum('zoom','jitsi') NOT NULL DEFAULT 'zoom',
  `meeting_id` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `join_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_partner_instructors`
--

CREATE TABLE `course_partner_instructors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `instructor_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_progress`
--

CREATE TABLE `course_progress` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED DEFAULT NULL,
  `chapter_id` bigint(20) UNSIGNED DEFAULT NULL,
  `lesson_id` bigint(20) UNSIGNED DEFAULT NULL,
  `watched` tinyint(1) NOT NULL DEFAULT 0,
  `current` tinyint(1) NOT NULL DEFAULT 0,
  `type` enum('lesson','quiz','document','live') NOT NULL DEFAULT 'lesson',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_reviews`
--

CREATE TABLE `course_reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `rating` int(11) NOT NULL,
  `review` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_selected_filter_options`
--

CREATE TABLE `course_selected_filter_options` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `filter_id` bigint(20) UNSIGNED NOT NULL,
  `filter_option_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_selected_languages`
--

CREATE TABLE `course_selected_languages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `language_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_selected_levels`
--

CREATE TABLE `course_selected_levels` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `level_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course_selected_levels`
--

INSERT INTO `course_selected_levels` (`id`, `course_id`, `level_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2024-11-06 12:15:17', '2024-11-06 12:15:17'),
(2, 2, 1, '2024-11-06 12:29:12', '2024-11-06 12:29:12'),
(3, 3, 1, '2024-11-06 12:39:10', '2024-11-06 12:39:10'),
(4, 1, 2, '2025-09-03 01:59:22', '2025-09-03 01:59:22'),
(5, 2, 2, '2025-09-03 02:09:49', '2025-09-03 02:09:49'),
(6, 3, 2, '2025-09-03 02:14:15', '2025-09-03 02:14:15'),
(7, 6, 1, '2025-09-26 09:41:49', '2025-09-26 09:41:49'),
(8, 6, 2, '2025-09-26 09:41:49', '2025-09-26 09:41:49');

-- --------------------------------------------------------

--
-- Table structure for table `custom_codes`
--

CREATE TABLE `custom_codes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `css` text DEFAULT NULL,
  `javascript` text DEFAULT NULL,
  `header_javascript` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `custom_codes`
--

INSERT INTO `custom_codes` (`id`, `css`, `javascript`, `header_javascript`, `created_at`, `updated_at`) VALUES
(1, '/* write your css code here without the style tag *\\', '//write your javascript here without the script tag', '//write your javascript here without the script tag', '2025-09-08 16:07:39', '2025-09-08 16:07:39');

-- --------------------------------------------------------

--
-- Table structure for table `custom_pages`
--

CREATE TABLE `custom_pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `custom_pages`
--

INSERT INTO `custom_pages` (`id`, `slug`, `status`, `created_at`, `updated_at`) VALUES
(1, 'terms-condition', 1, '2024-11-08 23:09:28', '2024-11-08 23:09:28');

-- --------------------------------------------------------

--
-- Table structure for table `custom_page_translations`
--

CREATE TABLE `custom_page_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `custom_page_id` bigint(20) UNSIGNED NOT NULL,
  `lang_code` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `custom_page_translations`
--

INSERT INTO `custom_page_translations` (`id`, `custom_page_id`, `lang_code`, `name`, `content`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'Terms & Condition', '<p>privacy</p>', '2024-11-08 23:09:28', '2024-11-08 23:09:28'),
(2, 1, 'bn', 'Terms & Condition', '<p>privacy</p>', '2024-11-08 23:09:28', '2024-11-08 23:09:28'),
(3, 2, 'en', 'Advance Web Development with PHP & Laravel 🚀 Online Live Course!', '<h1 style=\"text-align: center;\">Advance Web Development with PHP &amp; Laravel 🚀 Online Live Course!</h1>\r\n<p style=\"text-align: center;\">স্ট্যাটিক থেকে ডাইনামিক&mdash;শিখুন ফুল ফাংশনাল ওয়েবসাইট বানানো!</p>\r\n<p style=\"text-align: center;\">&nbsp;</p>', '2025-09-20 09:18:31', '2025-09-20 09:18:31'),
(4, 2, 'bn', 'Advance Web Development with PHP & Laravel 🚀 Online Live Course!', '<h1 style=\"text-align: center;\">Advance Web Development with PHP &amp; Laravel 🚀 Online Live Course!</h1>\r\n<p style=\"text-align: center;\">স্ট্যাটিক থেকে ডাইনামিক&mdash;শিখুন ফুল ফাংশনাল ওয়েবসাইট বানানো!</p>\r\n<p style=\"text-align: center;\">&nbsp;</p>', '2025-09-20 09:18:31', '2025-09-20 09:18:31');

-- --------------------------------------------------------

--
-- Table structure for table `custom_paginations`
--

CREATE TABLE `custom_paginations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `section_name` varchar(255) NOT NULL,
  `item_qty` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `custom_paginations`
--

INSERT INTO `custom_paginations` (`id`, `section_name`, `item_qty`, `created_at`, `updated_at`) VALUES
(1, 'Blog List', 10, '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(2, 'Blog Comment', 10, '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(3, 'Media List', 10, '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(4, 'Language List', 50, '2024-08-14 21:23:17', '2024-08-14 21:23:17');

-- --------------------------------------------------------

--
-- Table structure for table `email_templates`
--

CREATE TABLE `email_templates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` longtext NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `email_templates`
--

INSERT INTO `email_templates` (`id`, `name`, `subject`, `message`, `created_at`, `updated_at`) VALUES
(1, 'password_reset', 'Password Reset', '<p>Dear {{user_name}},</p>\n                <p>Do you want to reset your password? Please Click the following link and Reset Your Password.</p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(2, 'contact_mail', 'Contact Email', '<p>Hello there,</p>\n                <p>&nbsp;Mr. {{name}} has sent a new message. you can see the message details below.&nbsp;</p>\n                <p>Email: {{email}}</p>\n                <p>Phone: {{phone}}</p>\n                <p>Subject: {{subject}}</p>\n                <p>Message: {{message}}</p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(3, 'subscribe_notification', 'Subscribe Notification', '<p>Hi there, Congratulations! Your Subscription has been created successfully. Please Click the following link and Verified Your Subscription. If you will not approve this link, you can not get any newsletter from us.</p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(4, 'user_verification', 'User Verification', '<p>Dear {{user_name}},</p>\n                <p>Congratulations! Your Account has been created successfully. Please Click the following link and Active your Account.</p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(5, 'approved_refund', 'Refund Request Approval', '<p>Dear {{user_name}},</p>\n                <p>We are happy to say that, we have send {{refund_amount}} USD to your provided bank information. </p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(6, 'new_refund', 'New Refund Request', '<p>Hello websolutionus, </p>\n\n                <p>Mr. {{user_name}} has send a new refund request to you.</p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(7, 'pending_wallet_payment', 'Wallet Payment Approval', '<p>Hello {{user_name}},</p>\n                <p>We have received your wallet payment request. we find your payment to our bank account.</p>\n                <p>Thanks &amp; Regards</p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(8, 'approved_withdraw', 'Withdraw Request Approval', '<p>Dear {{user_name}},</p>\n                <p>We are happy to say that, we have send a withdraw amount to your provided bank information.</p>\n                <p>Thanks &amp; Regards</p>\n                <p>WebSolutionUs</p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(9, 'rejected_withdraw', 'Withdraw Request Rejected', '<p>Dear {{user_name}},</p>\n                <p> your withdraw request has been rejected.</p>\n                <p>Thanks &amp; Regards</p>\n                <p>WebSolutionUs</p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(10, 'pending_withdraw', 'Withdraw Request Pending', '<p>Dear {{user_name}},</p>\n                <p> your withdraw request is waiting for approval.</p>\n                <p>Thanks &amp; Regards</p>\n                <p>WebSolutionUs</p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(11, 'instructor_request_approved', 'Instructor Request Approval', '<p>Dear {{user_name}},</p>\n                <p>you are now approved as an instructor.</p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(12, 'instructor_request_rejected', 'Instructor Request Rejected', '<p>Dear {{user_name}},</p>\n                <p>your request has been rejected. please resubmit your request with proper document. or contact us.</p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(13, 'instructor_request_pending', 'Instructor Request is waiting for approval', '<p>Dear {{user_name}},</p>\n                <p>your request for become an instructor is waiting for approval. please wait. we will send you an email when your request is approved.</p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(14, 'instructor_quick_contact', 'Mail for instructor contact form', '<p>Name: {{name}}</p>\n                <p>Email: {{email}}</p>\n                <p>Subject: {{subject}}</p>\n                <p>{{message}}</p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(15, 'order_completed', 'Your order has been placed', '<p>HI, {{name}}</p>\n                <p>product id: {{order_id}}</p>\n                <p>paid amount: {{paid_amount}}</p>\n                <p>payment method: {{payment_method}}</p>', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(16, 'qna_reply_mail', 'QNA Replay mail', '<p>Hi {{user_name}}, your instructor has replied to your question. Please see the answer below:</p>\r\n<p>Course: {{course}}</p>\r\n<p>Lesson: {{lesson}}</p>\r\n<p>Question: {{question}}</p>', '2024-08-25 03:36:19', '2024-08-25 03:36:19'),
(17, 'live_class_mail', 'Live class notification mail', '<p>Hi {{user_name}},</p>\r\n                <p>Your live class is starting at {{start_time}}. Please see the details below:</p>\r\n                <p><strong>Course:</strong> {{course}}</p>\r\n                <p><strong>Lesson:</strong> {{lesson}}</p>\r\n                <p><strong>Meeting Link:</strong> <a href=\"{{join_url}}\">{{join_url}}</a></p>', '2024-09-03 13:01:51', '2024-09-03 13:01:51');

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `has_access` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`id`, `order_id`, `user_id`, `course_id`, `has_access`, `created_at`, `updated_at`) VALUES
(1, 1, 2239, 2, 1, '2025-09-10 00:01:18', '2025-09-10 00:01:18');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faq_sections`
--

CREATE TABLE `faq_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faq_sections`
--

INSERT INTO `faq_sections` (`id`, `image`, `created_at`, `updated_at`) VALUES
(1, NULL, '2024-08-14 21:23:21', '2024-08-14 21:23:21');

-- --------------------------------------------------------

--
-- Table structure for table `faq_section_translations`
--

CREATE TABLE `faq_section_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `faq_section_id` bigint(20) UNSIGNED NOT NULL DEFAULT 1,
  `lang_code` varchar(255) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `sub_title` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faq_translations`
--

CREATE TABLE `faq_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `faq_id` bigint(20) UNSIGNED NOT NULL,
  `lang_code` varchar(255) NOT NULL,
  `question` varchar(255) DEFAULT NULL,
  `answer` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `featured_course_sections`
--

CREATE TABLE `featured_course_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `all_category` int(11) DEFAULT NULL,
  `all_category_ids` text DEFAULT NULL,
  `all_category_status` tinyint(1) NOT NULL DEFAULT 1,
  `category_one` int(11) DEFAULT NULL,
  `category_one_ids` text DEFAULT NULL,
  `category_one_status` tinyint(1) NOT NULL DEFAULT 1,
  `category_two` int(11) DEFAULT NULL,
  `category_two_ids` text DEFAULT NULL,
  `category_two_status` tinyint(1) NOT NULL DEFAULT 1,
  `category_three` int(11) DEFAULT NULL,
  `category_three_ids` text DEFAULT NULL,
  `category_three_status` tinyint(1) NOT NULL DEFAULT 1,
  `category_four` int(11) DEFAULT NULL,
  `category_four_ids` text DEFAULT NULL,
  `category_four_status` tinyint(1) NOT NULL DEFAULT 1,
  `category_five` int(11) DEFAULT NULL,
  `category_five_ids` text DEFAULT NULL,
  `category_five_status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `featured_course_sections`
--

INSERT INTO `featured_course_sections` (`id`, `all_category`, `all_category_ids`, `all_category_status`, `category_one`, `category_one_ids`, `category_one_status`, `category_two`, `category_two_ids`, `category_two_status`, `category_three`, `category_three_ids`, `category_three_status`, `category_four`, `category_four_ids`, `category_four_status`, `category_five`, `category_five_ids`, `category_five_status`, `created_at`, `updated_at`) VALUES
(1, 0, '[\"1\",\"2\",\"3\",\"5\"]', 1, NULL, '[]', 1, NULL, '[]', 0, NULL, '[]', 0, NULL, '[]', 0, NULL, '[]', 0, '2024-11-06 12:21:04', '2025-10-10 14:41:58');

-- --------------------------------------------------------

--
-- Table structure for table `featured_instructors`
--

CREATE TABLE `featured_instructors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `button_url` varchar(255) DEFAULT NULL,
  `instructor_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `featured_instructors`
--

INSERT INTO `featured_instructors` (`id`, `button_url`, `instructor_ids`, `created_at`, `updated_at`) VALUES
(1, '/all-instructors', '[\"1002\",\"1004\",\"1005\",\"1006\"]', '2024-08-14 21:23:21', '2024-11-06 09:07:36');

-- --------------------------------------------------------

--
-- Table structure for table `featured_instructor_translations`
--

CREATE TABLE `featured_instructor_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `featured_instructor_section_id` bigint(20) UNSIGNED NOT NULL DEFAULT 1,
  `lang_code` varchar(255) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `sub_title` varchar(255) DEFAULT NULL,
  `button_text` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `featured_instructor_translations`
--

INSERT INTO `featured_instructor_translations` (`id`, `featured_instructor_section_id`, `lang_code`, `title`, `sub_title`, `button_text`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'Our Expert Instructors in ATS Advance Tech Skill', 'Combines the ideas of empowered learning and top-tier instruction for students. Emphasizes both instructor expertise', 'See All Instructors', '2024-11-05 23:30:34', '2025-10-11 10:16:07'),
(2, 1, 'bn', 'আমাদের টপ ক্লাস এবং এক্সপার্ট প্রশিক্ষকগন', 'শিক্ষার্থীদের জন্য ক্ষমতাপ্রাপ্ত শিক্ষা এবং শীর্ষ-স্তরের নির্দেশনার ধারণাগুলিকে একত্রিত করে। উভয় প্রশিক্ষকের দক্ষতার উপর জোর দেয়', 'সকল ট্রেইনারগন', '2024-11-05 23:30:34', '2024-11-06 09:24:20');

-- --------------------------------------------------------

--
-- Table structure for table `footer_settings`
--

CREATE TABLE `footer_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `footer_text` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `get_in_touch_text` varchar(255) DEFAULT NULL,
  `google_play_link` varchar(255) DEFAULT NULL,
  `apple_store_link` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `footer_settings`
--

INSERT INTO `footer_settings` (`id`, `logo`, `footer_text`, `address`, `phone`, `get_in_touch_text`, `google_play_link`, `apple_store_link`, `created_at`, `updated_at`) VALUES
(1, 'uploads/custom-images/wsus-img-2025-09-03-02-35-09-5109.png', 'We offer a wide range of courses in various subjects, from business and technology to develop your tech skills', 'Address: Holdng # 927, Manikpur, Munshiganj Sadar, Munshiganj-1500, Dhaka, Bangladesh', 'Cell: +8801624965170,+8801345569068', 'If you need any kind of help you can know us on socials or mail us', '#', '#', '2024-10-31 04:34:50', '2025-10-11 13:03:16');

-- --------------------------------------------------------

--
-- Table structure for table `hero_sections`
--

CREATE TABLE `hero_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `action_button_url` text DEFAULT NULL,
  `video_button_url` text DEFAULT NULL,
  `banner_image` varchar(255) DEFAULT NULL,
  `banner_background` varchar(255) DEFAULT NULL,
  `hero_background` varchar(255) DEFAULT NULL,
  `enroll_students_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hero_sections`
--

INSERT INTO `hero_sections` (`id`, `action_button_url`, `video_button_url`, `banner_image`, `banner_background`, `hero_background`, `enroll_students_image`, `created_at`, `updated_at`) VALUES
(1, '/courses', 'https://www.youtube.com/watch?v=pMzGDBP6Bic', 'uploads/custom-images/wsus-img-2025-09-20-05-03-44-5221.png', 'uploads/custom-images/wsus-img-2024-10-29-07-21-01-6672.png', 'uploads/custom-images/wsus-img-2025-09-20-05-09-24-9467.png', 'uploads/custom-images/wsus-img-2024-10-29-07-21-01-6689.png', '2024-08-14 21:23:20', '2025-09-20 11:09:24');

-- --------------------------------------------------------

--
-- Table structure for table `hero_section_translations`
--

CREATE TABLE `hero_section_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `hero_section_id` bigint(20) UNSIGNED NOT NULL,
  `lang_code` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `sub_title` varchar(255) NOT NULL,
  `action_button_text` varchar(255) DEFAULT NULL,
  `video_button_text` varchar(255) DEFAULT NULL,
  `total_student` varchar(255) DEFAULT NULL,
  `total_instructor` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hero_section_translations`
--

INSERT INTO `hero_section_translations` (`id`, `hero_section_id`, `lang_code`, `title`, `sub_title`, `action_button_text`, `video_button_text`, `total_student`, `total_instructor`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'Convert your skill to {Cash} in just 90 [days]', 'Learn Laravel and build your own career', 'Check Our Courses', 'Watch Our\\Class Demo', '50K', '100', '2024-10-30 02:18:08', '2025-10-11 10:08:59'),
(2, 1, 'en', '1', '1', 'gffffffffd', 'Watch Our\\Class Demo', '50K', '10K', '2024-10-30 02:18:08', '2024-10-30 02:18:08'),
(7, 1, 'bn', 'মাত্র ৩০ [দিনে] স্কিলকে ক্যাশে {কনভার্ট} করুন', 'লারাভেল শিখুন এবং নিজের ক্যারিয়ার নিজেই গড়ুন', 'কোর্স গুল দেখুন', 'লাইভ / ডেমো ক্লাশ দেখুন', '৫০০০০+', '৩০০০+', '2024-10-31 01:29:52', '2024-10-31 03:18:08'),
(8, 1, 'bn', '1', '1', 'gffffffffd', 'Watch Our\\Class Demo', '50K', '10K', '2024-10-31 01:29:52', '2024-10-31 01:29:52');

-- --------------------------------------------------------

--
-- Table structure for table `instructor_requests`
--

CREATE TABLE `instructor_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `certificate` text DEFAULT NULL,
  `identity_scan` text DEFAULT NULL,
  `payout_account` varchar(255) DEFAULT NULL,
  `payout_information` text DEFAULT NULL,
  `extra_information` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `instructor_requests`
--

INSERT INTO `instructor_requests` (`id`, `user_id`, `status`, `certificate`, `identity_scan`, `payout_account`, `payout_information`, `extra_information`, `created_at`, `updated_at`) VALUES
(1, 1002, 'approved', NULL, NULL, 'Bikash Personal', '01775457008', 'This is My Bikash Personal Number', '2024-11-05 23:25:15', '2024-11-05 23:26:14'),
(2, 1004, 'approved', NULL, NULL, 'Bikash Personal', '01775457008', 'Bikash personal', '2024-11-06 08:39:38', '2024-11-06 08:40:06'),
(3, 1005, 'approved', NULL, NULL, 'Bikash Personal', '01775457008', 'Bikash personal', '2024-11-06 08:51:45', '2024-11-06 08:52:06'),
(4, 1006, 'approved', NULL, NULL, 'Bikash Personal', '01775457008', 'Personal', '2024-11-06 09:06:33', '2024-11-06 09:07:02');

-- --------------------------------------------------------

--
-- Table structure for table `instructor_request_settings`
--

CREATE TABLE `instructor_request_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `need_certificate` tinyint(1) NOT NULL DEFAULT 1,
  `need_identity_scan` tinyint(1) NOT NULL DEFAULT 1,
  `bank_information` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `instructor_request_setting_translations`
--

CREATE TABLE `instructor_request_setting_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `instructor_request_setting_id` bigint(20) UNSIGNED NOT NULL,
  `lang_code` varchar(255) NOT NULL,
  `instructions` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jitsi_settings`
--

CREATE TABLE `jitsi_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `instructor_id` bigint(20) UNSIGNED NOT NULL,
  `api_key` varchar(255) NOT NULL,
  `app_id` varchar(255) NOT NULL,
  `permissions` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(1, 'default', '{\"uuid\":\"108687bc-29a8-42f8-9665-c091adc4a6c5\",\"displayName\":\"App\\\\Jobs\\\\SendVerifyMailToUser\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendVerifyMailToUser\",\"command\":\"O:29:\\\"App\\\\Jobs\\\\SendVerifyMailToUser\\\":2:{s:40:\\\"\\u0000App\\\\Jobs\\\\SendVerifyMailToUser\\u0000user_type\\\";s:11:\\\"single_user\\\";s:40:\\\"\\u0000App\\\\Jobs\\\\SendVerifyMailToUser\\u0000user_info\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:2241;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}\"}}', 0, NULL, 1760174637, 1760174637);

-- --------------------------------------------------------

--
-- Table structure for table `landing_pages`
--

CREATE TABLE `landing_pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`content`)),
  `seo_title` varchar(255) DEFAULT NULL,
  `seo_description` varchar(255) DEFAULT NULL,
  `status` enum('active','draft','inactive') NOT NULL DEFAULT 'draft',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `landing_pages`
--

INSERT INTO `landing_pages` (`id`, `title`, `slug`, `content`, `seo_title`, `seo_description`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Advance Web Development with PHP & Laravel 🚀 Online Live Course!', 'advance-web-development-with-php-laravel', '{\"hero\":{\"title\":\"Advance Web Development with PHP & Laravel \\ud83d\\ude80 Online Live Course!\",\"subtitle\":\"\\u09b8\\u09cd\\u099f\\u09cd\\u09af\\u09be\\u099f\\u09bf\\u0995 \\u09a5\\u09c7\\u0995\\u09c7 \\u09a1\\u09be\\u0987\\u09a8\\u09be\\u09ae\\u09bf\\u0995\\u2014\\u09b6\\u09bf\\u0996\\u09c1\\u09a8 \\u09ab\\u09c1\\u09b2 \\u09ab\\u09be\\u0982\\u09b6\\u09a8\\u09be\\u09b2 \\u0993\\u09df\\u09c7\\u09ac\\u09b8\\u09be\\u0987\\u099f \\u09ac\\u09be\\u09a8\\u09be\\u09a8\\u09cb!\",\"button_text\":\"\\u09ac\\u09cd\\u09af\\u09be\\u099a\\u09c7 \\u09ad\\u09b0\\u09cd\\u09a4\\u09bf \\u09b9\\u09cb\\u09a8 \\u09f3399 Only\",\"button_link\":\"https:\\/\\/facebook.com\",\"video_url\":\"<iframe width=\\\"560\\\" height=\\\"315\\\" src=\\\"https:\\/\\/www.youtube.com\\/embed\\/lAF5PhrRU9E?si=LbzYRGophEkPA7nW\\\" title=\\\"YouTube video player\\\" frameborder=\\\"0\\\" allow=\\\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\\\" referrerpolicy=\\\"strict-origin-when-cross-origin\\\" allowfullscreen><\\/iframe>\",\"custom_thumbnail\":\"images\\/thumbnails\\/1758102760_PHp-laravel-thumbnail2.png\",\"reviews\":[{\"name\":\"student 1\",\"message\":\"review 1\",\"rating\":\"5\"},{\"name\":\"student 2\",\"message\":\"review 2\",\"rating\":\"5\"},{\"name\":\"student 3\",\"message\":\"review 3\",\"rating\":\"5\"},{\"name\":\"student 4\",\"message\":\"review 4\",\"rating\":\"5\"},{\"name\":\"student 5\",\"message\":\"review 5\",\"rating\":\"5\"},{\"name\":\"student 6\",\"message\":\"review 6\",\"rating\":\"5\"}]},\"features\":[{\"icon\":\"arrow-right-circle-fill\",\"text\":\"\\u09ee\\u09e6\\u09e6\\u09e6\\u09e6+ \\u09b6\\u09bf\\u0995\\u09cd\\u09b7\\u09be\\u09b0\\u09cd\\u09a5\\u09c0 \\u0987\\u09a4\\u09bf\\u09ae\\u09a7\\u09cd\\u09af\\u09c7\\u0987 \\u0986\\u09ae\\u09be\\u09a6\\u09c7\\u09b0 \\u09b8\\u09be\\u09a5\\u09c7 \\u09af\\u09c1\\u0995\\u09cd\\u09a4\"},{\"icon\":\"arrow-right-circle-fill\",\"text\":\"Google Meet-\\u098f\\u09b0 \\u09ae\\u09be\\u09a7\\u09cd\\u09af\\u09ae\\u09c7 \\u09b8\\u09b0\\u09be\\u09b8\\u09b0\\u09bf \\u0985\\u09a8\\u09b2\\u09be\\u0987\\u09a8 \\u0995\\u09cd\\u09b2\\u09be\\u09b8\"},{\"icon\":\"arrow-right-circle-fill\",\"text\":\"\\u0995\\u09cb\\u09a8\\u09cb \\u09aa\\u09c2\\u09b0\\u09cd\\u09ac \\u0985\\u09ad\\u09bf\\u099c\\u09cd\\u099e\\u09a4\\u09be \\u09ac\\u09be \\u09a6\\u0995\\u09cd\\u09b7\\u09a4\\u09be\\u09b0 \\u09aa\\u09cd\\u09b0\\u09df\\u09cb\\u099c\\u09a8 \\u09a8\\u09c7\\u0987\"},{\"icon\":\"arrow-right-circle-fill\",\"text\":\"\\u09aa\\u09cd\\u09b0\\u09be\\u0995\\u099f\\u09bf\\u0995\\u09cd\\u09af\\u09be\\u09b2 \\u09b2\\u09be\\u0987\\u09ad \\u09aa\\u09cd\\u09b0\\u099c\\u09c7\\u0995\\u09cd\\u099f\"},{\"icon\":\"arrow-right-circle-fill\",\"text\":\"\\u09ac\\u09bf\\u0997\\u09bf\\u09a8\\u09be\\u09b0 \\u09ab\\u09cd\\u09b0\\u09c7\\u09a8\\u09cd\\u09a1\\u09b2\\u09bf \\u0995\\u09cb\\u09b0\\u09cd\\u09b8 \\u09ae\\u09a1\\u09bf\\u0989\\u09b2\"},{\"icon\":\"arrow-right-circle-fill\",\"text\":\"\\u0987\\u09a8\\u09cd\\u099f\\u09be\\u09b0\\u09cd\\u09a8\\u09b6\\u09bf\\u09aa \\u0993 \\u099c\\u09ac\\u09aa\\u09cd\\u09b2\\u09c7\\u09b8\\u09ae\\u09c7\\u09a8\\u09cd\\u099f \\u09b8\\u09c1\\u09ac\\u09bf\\u09a7\\u09be \\u09aa\\u09cd\\u09b0\\u09a6\\u09be\\u09a8\"}],\"overview\":{\"title\":\"Overview 1\",\"description\":\"Overview Description 1\"},\"instructor\":{\"name\":\"Shaon Chandra Ghosh\",\"bio\":\"Do Your bease\",\"image\":\"https:\\/\\/uylab.org\\/offer\\/wp-content\\/uploads\\/2025\\/06\\/rasel-sir-website-3.jpg\"},\"curriculum\":[{\"title\":\"Curriculem 1\",\"content\":\"Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries\"},{\"title\":\"Curriculem 2\",\"content\":\"Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries\"},{\"title\":\"Curriculem 3\",\"content\":\"Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries\"},{\"title\":\"Curriculem 4\",\"content\":\"Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries\"},{\"title\":\"Curriculem 5\",\"content\":\"Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries\"},{\"title\":\"Curriculem 6\",\"content\":\"Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries\"}],\"why_choose\":[{\"text\":\"\\u0995\\u09cb\\u09b0\\u09cd\\u09b8\\u09c7 \\u0986\\u09aa\\u09a8\\u09bf \\u09aa\\u09be\\u099a\\u09cd\\u099b\\u09c7\\u09a8\"},{\"text\":\"\\u0995\\u09cb\\u09b0\\u09cd\\u09b8\\u09c7 \\u0986\\u09aa\\u09a8\\u09bf \\u09aa\\u09be\\u099a\\u09cd\\u099b\\u09c7\\u09a8\"},{\"text\":\"\\u0995\\u09cb\\u09b0\\u09cd\\u09b8\\u09c7 \\u0986\\u09aa\\u09a8\\u09bf \\u09aa\\u09be\\u099a\\u09cd\\u099b\\u09c7\\u09a8\"},{\"text\":\"\\u0995\\u09cb\\u09b0\\u09cd\\u09b8\\u09c7 \\u0986\\u09aa\\u09a8\\u09bf \\u09aa\\u09be\\u099a\\u09cd\\u099b\\u09c7\\u09a8\"},{\"text\":\"\\u0995\\u09cb\\u09b0\\u09cd\\u09b8\\u09c7 \\u0986\\u09aa\\u09a8\\u09bf \\u09aa\\u09be\\u099a\\u09cd\\u099b\\u09c7\\u09a8\"}],\"pricing\":{\"price\":\"1500\",\"discount_price\":\"50\",\"button_text\":\"Buy Now only 100\",\"button_link\":\"https:\\/\\/localhost:800\"},\"testimonials\":[{\"name\":\"Shaon\",\"message\":\"Onek Valo akta couse\"},{\"name\":\"Akash\",\"message\":\"Course ta onek valo legeche\"},{\"name\":\"Rahul\",\"message\":\"Amon Course aro onek chai\"},{\"name\":\"shorif\",\"message\":\"sondor hoyeche\"}],\"faq\":[{\"question\":\"qutions 1\",\"answer\":\"Answer 1\"},{\"question\":\"qutions 2\",\"answer\":\"Answer 2\"},{\"question\":\"qutions 3\",\"answer\":\"Answer 3\"},{\"question\":\"qutions 4\",\"answer\":\"Answer 4\"},{\"question\":\"qutions 5\",\"answer\":\"Answer 5\"}],\"final_cta\":{\"title\":\"Buy Course Now\",\"button_text\":\"Buy now 199\",\"button_link\":\"https:\\/\\/youtube.com\"}}', 'Advance Web Development with PHP & Laravel 🚀 Online Live Course!', '৮০০০০+ শিক্ষার্থী ইতিমধ্যেই আমাদের সাথে যুক্ত\r\nকোনো পূর্ব অভিজ্ঞতা বা দক্ষতার প্রয়োজন নেই\r\nবিগিনার ফ্রেন্ডলি কোর্স মডিউল\r\nGoogle Meet-এর মাধ্যমে সরাসরি অনলাইন ক্লাস\r\nপ্রাকটিক্যাল লাইভ প্রজেক্ট\r\nইন্টার্নশিপ ও জবপ্লেসমেন্ট সুবিধা প্রদান', 'draft', '2025-09-17 09:37:06', '2025-10-09 14:53:32');

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

CREATE TABLE `languages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `direction` varchar(255) NOT NULL DEFAULT 'ltr',
  `status` varchar(255) NOT NULL DEFAULT '1',
  `is_default` varchar(255) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id`, `name`, `code`, `icon`, `direction`, `status`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 'English', 'en', NULL, 'ltr', '1', '1', '2024-08-14 21:23:17', '2025-10-11 02:42:14'),
(4, 'বাংলা', 'bn', NULL, 'ltr', '1', '0', '2024-10-31 01:29:52', '2025-10-11 02:42:14');

-- --------------------------------------------------------

--
-- Table structure for table `lesson_questions`
--

CREATE TABLE `lesson_questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `lesson_id` bigint(20) UNSIGNED NOT NULL,
  `question_title` varchar(255) NOT NULL,
  `question_description` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `seen` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lesson_replies`
--

CREATE TABLE `lesson_replies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `reply` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `marketing_settings`
--

CREATE TABLE `marketing_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `marketing_settings`
--

INSERT INTO `marketing_settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'register', '1', '2024-06-02 20:02:30', '2024-06-24 18:17:45'),
(2, 'course_details', '1', '2024-06-02 20:02:30', '2024-06-02 20:02:30'),
(3, 'add_to_cart', '1', '2024-06-02 20:02:30', '2024-06-04 00:28:37'),
(4, 'remove_from_cart', '1', '2024-06-02 20:02:30', '2024-06-04 00:28:37'),
(5, 'checkout', '1', '2024-06-02 20:02:30', '2024-06-24 18:17:45'),
(6, 'order_success', '1', '2024-06-02 20:02:30', '2024-06-04 00:28:37'),
(7, 'order_failed', '1', '2024-06-02 20:02:30', '2024-06-13 02:02:21'),
(8, 'contact_page', '1', '2024-06-02 20:02:30', '2024-06-13 02:02:21'),
(9, 'instructor_contact', '1', '2024-06-02 20:02:30', '2024-06-13 02:02:21');

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(9, 'Nav Menu', 'nav-menu', '2024-05-23 06:10:20', '2024-10-30 02:22:09'),
(10, 'Footer Col One', 'footer-col-one', '2024-05-26 00:25:04', '2024-10-31 04:37:07'),
(13, 'Footer Col Two', 'footer-col-two-1PiTN', '2024-05-26 00:25:37', '2024-10-31 04:38:38'),
(14, 'Footer Col Three', 'footer-col-three', '2024-05-26 00:32:09', '2024-10-31 04:40:24');

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

CREATE TABLE `menu_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `label` varchar(255) NOT NULL,
  `link` varchar(255) NOT NULL,
  `parent_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `sort` int(11) NOT NULL DEFAULT 0,
  `class` varchar(255) DEFAULT NULL,
  `menu_id` bigint(20) UNSIGNED NOT NULL,
  `depth` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role_id` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_items`
--

INSERT INTO `menu_items` (`id`, `label`, `link`, `parent_id`, `sort`, `class`, `menu_id`, `depth`, `created_at`, `updated_at`, `role_id`) VALUES
(1, 'Home', '/', 0, 0, NULL, 9, 0, '2024-10-30 02:22:09', '2025-09-03 00:21:30', 0),
(3, 'Courses', '/courses', 0, 2, NULL, 9, 0, '2024-10-30 02:22:23', '2025-10-11 10:20:34', 0),
(4, 'Blog', '/blog', 0, 4, NULL, 9, 0, '2024-10-30 02:22:30', '2025-10-11 10:20:21', 0),
(5, 'About Us', '/about-us', 0, 1, NULL, 9, 0, '2024-10-30 02:22:38', '2025-10-11 10:21:17', 0),
(7, 'Contact', '/contact', 0, 5, NULL, 9, 0, '2024-10-30 02:22:46', '2025-10-11 12:40:23', 0),
(9, 'Instructors', '/all-instructors', 0, 3, NULL, 9, 0, '2024-10-30 02:22:55', '2025-10-11 10:20:21', 0),
(12, 'Our Services', '#', 0, 6, NULL, 9, 0, '2024-10-31 02:37:29', '2025-10-11 12:41:09', 0),
(13, 'IT Consultancy', '#', 0, 7, NULL, 9, 0, '2024-10-31 02:37:40', '2025-10-11 12:41:09', 0),
(14, 'Home', '/', 0, 0, NULL, 10, 0, '2024-10-31 04:37:07', '2024-10-31 04:37:11', 0),
(15, 'Courses', '/courses', 0, 1, NULL, 10, 0, '2024-10-31 04:37:16', '2024-10-31 04:37:16', 0),
(16, 'Blog', '/blog', 0, 2, NULL, 10, 0, '2024-10-31 04:37:24', '2024-10-31 04:37:24', 0),
(17, 'About Us', '/about-us', 0, 3, NULL, 10, 0, '2024-10-31 04:37:41', '2024-10-31 04:37:41', 0),
(18, 'Contact', '/contact', 0, 4, NULL, 10, 0, '2024-10-31 04:37:48', '2024-10-31 04:37:48', 0),
(19, 'Contact', '/contact', 0, 0, NULL, 13, 0, '2024-10-31 04:38:38', '2024-10-31 04:38:57', 0),
(20, 'Terms & Condition', '#', 0, 1, NULL, 13, 0, '2024-10-31 04:38:57', '2024-10-31 04:39:16', 0),
(21, 'Privacy & Policy', '#', 0, 2, NULL, 13, 0, '2024-10-31 04:39:16', '2024-10-31 04:39:37', 0),
(22, 'Be come a Trainer', '#', 0, 3, NULL, 13, 0, '2024-10-31 04:39:37', '2024-10-31 04:39:46', 0),
(23, 'All Instructors', '#', 0, 4, NULL, 13, 0, '2024-10-31 04:39:46', '2024-10-31 04:39:51', 0),
(24, 'Terms & Condition', '#', 0, 0, NULL, 14, 0, '2024-10-31 04:40:24', '2024-10-31 04:40:43', 0),
(25, 'Privacy & Policy', '#', 0, 1, NULL, 14, 0, '2024-10-31 04:40:42', '2024-10-31 04:40:55', 0);

-- --------------------------------------------------------

--
-- Table structure for table `menu_item_translations`
--

CREATE TABLE `menu_item_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `menu_item_id` bigint(20) UNSIGNED NOT NULL,
  `lang_code` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_item_translations`
--

INSERT INTO `menu_item_translations` (`id`, `menu_item_id`, `lang_code`, `label`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'Home', '2024-10-30 02:22:09', '2024-10-30 02:22:09'),
(7, 3, 'en', 'Courses', '2024-10-30 02:22:23', '2024-10-30 02:22:23'),
(10, 4, 'en', 'Blog', '2024-10-30 02:22:30', '2024-10-30 02:22:30'),
(13, 5, 'en', 'About Us', '2024-10-30 02:22:38', '2024-10-30 02:22:38'),
(19, 7, 'en', 'Contact', '2024-10-30 02:22:46', '2024-10-30 02:22:46'),
(25, 9, 'en', 'Instructors', '2024-10-30 02:22:55', '2024-10-30 02:22:55'),
(28, 1, 'bn', 'হোম', '2024-10-31 01:29:52', '2024-10-31 02:38:50'),
(29, 3, 'bn', 'কোর্স সমূহ', '2024-10-31 01:29:52', '2024-10-31 02:39:25'),
(30, 4, 'bn', 'ব্লগ', '2024-10-31 01:29:52', '2024-10-31 02:39:38'),
(31, 5, 'bn', 'আমাদের সম্পর্কে', '2024-10-31 01:29:52', '2024-10-31 02:39:56'),
(32, 7, 'bn', 'যোগাযোগ', '2024-10-31 01:29:52', '2024-10-31 02:40:19'),
(33, 9, 'bn', 'ট্রেইনার', '2024-10-31 01:29:52', '2024-10-31 02:40:05'),
(38, 12, 'en', 'Our Services', '2024-10-31 02:37:29', '2025-10-11 10:51:15'),
(39, 12, 'bn', 'টুলস অ্যান্ড সফটওয়্যার', '2024-10-31 02:37:29', '2024-10-31 02:41:12'),
(40, 13, 'en', 'IT Consultancy', '2024-10-31 02:37:40', '2025-10-11 10:24:27'),
(41, 13, 'bn', 'উইন্ডোজ', '2024-10-31 02:37:40', '2024-10-31 02:41:32'),
(42, 14, 'en', 'Home', '2024-10-31 04:37:07', '2024-10-31 04:37:07'),
(43, 14, 'bn', 'Home', '2024-10-31 04:37:07', '2024-10-31 04:37:07'),
(44, 15, 'en', 'Courses', '2024-10-31 04:37:16', '2024-10-31 04:37:16'),
(45, 15, 'bn', 'Courses', '2024-10-31 04:37:16', '2024-10-31 04:37:16'),
(46, 16, 'en', 'Blog', '2024-10-31 04:37:24', '2024-10-31 04:37:24'),
(47, 16, 'bn', 'Blog', '2024-10-31 04:37:24', '2024-10-31 04:37:24'),
(48, 17, 'en', 'About Us', '2024-10-31 04:37:41', '2024-10-31 04:37:41'),
(49, 17, 'bn', 'About Us', '2024-10-31 04:37:41', '2024-10-31 04:37:41'),
(50, 18, 'en', 'Contact', '2024-10-31 04:37:48', '2024-10-31 04:37:48'),
(51, 18, 'bn', 'Contact', '2024-10-31 04:37:48', '2024-10-31 04:37:48'),
(52, 19, 'en', 'Contact', '2024-10-31 04:38:38', '2024-10-31 04:38:38'),
(53, 19, 'bn', 'Contact', '2024-10-31 04:38:38', '2024-10-31 04:38:38'),
(54, 20, 'en', 'Terms & Condition', '2024-10-31 04:38:57', '2024-10-31 04:38:57'),
(55, 20, 'bn', 'Terms & Condition', '2024-10-31 04:38:57', '2024-10-31 04:38:57'),
(56, 21, 'en', 'Privacy & Policy', '2024-10-31 04:39:16', '2024-10-31 04:39:16'),
(57, 21, 'bn', 'Privacy & Policy', '2024-10-31 04:39:16', '2024-10-31 04:39:16'),
(58, 22, 'en', 'Be come a Trainer', '2024-10-31 04:39:37', '2024-10-31 04:39:37'),
(59, 22, 'bn', 'Be come a Trainer', '2024-10-31 04:39:37', '2024-10-31 04:39:37'),
(60, 23, 'en', 'All Instructors', '2024-10-31 04:39:46', '2024-10-31 04:39:46'),
(61, 23, 'bn', 'All Instructors', '2024-10-31 04:39:46', '2024-10-31 04:39:46'),
(62, 24, 'en', 'Terms & Condition', '2024-10-31 04:40:24', '2024-10-31 04:40:24'),
(63, 24, 'bn', 'Terms & Condition', '2024-10-31 04:40:24', '2024-10-31 04:40:24'),
(64, 25, 'en', 'Privacy & Policy', '2024-10-31 04:40:43', '2024-10-31 04:40:43'),
(65, 25, 'bn', 'Privacy & Policy', '2024-10-31 04:40:43', '2024-10-31 04:40:43');

-- --------------------------------------------------------

--
-- Table structure for table `menu_translations`
--

CREATE TABLE `menu_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `menu_id` bigint(20) UNSIGNED NOT NULL,
  `lang_code` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_translations`
--

INSERT INTO `menu_translations` (`id`, `menu_id`, `lang_code`, `name`, `created_at`, `updated_at`) VALUES
(7, 9, 'en', 'Nav Menu', '2024-05-23 06:10:20', '2024-10-30 02:22:09'),
(9, 10, 'en', 'Footer Col One', '2024-05-26 00:25:04', '2024-10-31 04:37:07'),
(15, 13, 'en', 'Footer Col Two', '2024-05-26 00:25:37', '2024-10-31 04:38:38'),
(17, 14, 'en', 'Footer Col Three', '2024-05-26 00:32:09', '2024-10-31 04:40:24'),
(23, 9, 'bn', 'Nav Menu', '2024-05-31 11:14:54', '2024-10-31 02:38:50'),
(24, 10, 'bn', 'footer_col_one', '2024-05-31 11:14:54', '2024-05-31 11:14:54'),
(25, 13, 'bn', 'footer_col_two', '2024-05-31 11:14:54', '2024-05-31 11:14:54'),
(26, 14, 'bn', 'footer_col_three', '2024-05-31 11:14:54', '2024-05-31 11:14:54'),
(31, 9, 'bn', 'Nav Menu', '2024-10-31 01:29:52', '2024-10-31 01:29:52'),
(32, 10, 'bn', 'footer_col_one', '2024-10-31 01:29:52', '2024-10-31 01:29:52'),
(33, 13, 'bn', 'footer_col_two', '2024-10-31 01:29:52', '2024-10-31 01:29:52'),
(34, 14, 'bn', 'footer_col_three', '2024-10-31 01:29:52', '2024-10-31 01:29:52');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2023_11_05_045432_create_admins_table', 1),
(6, '2023_11_05_114814_create_languages_table', 1),
(7, '2023_11_06_043247_create_settings_table', 1),
(8, '2023_11_06_054251_create_seo_settings_table', 1),
(9, '2023_11_06_094842_create_custom_paginations_table', 1),
(10, '2023_11_06_115856_create_email_templates_table', 1),
(11, '2023_11_07_051924_create_multi_currencies_table', 1),
(12, '2023_11_07_103108_create_basic_payments_table', 1),
(13, '2023_11_07_104315_create_blog_categories_table', 1),
(14, '2023_11_07_104328_create_blog_category_translations_table', 1),
(15, '2023_11_07_104336_create_blogs_table', 1),
(16, '2023_11_07_104343_create_blog_translations_table', 1),
(17, '2023_11_07_104546_create_blog_comments_table', 1),
(18, '2023_11_09_035236_create_payment_gateways_table', 1),
(19, '2023_11_09_100621_create_jobs_table', 1),
(20, '2023_11_16_035458_add_user_info_to_users', 1),
(21, '2023_11_16_061508_add_forget_info_to_users', 1),
(22, '2023_11_16_063639_add_phone_to_users', 1),
(23, '2023_11_19_055229_add_image_to_users', 1),
(24, '2023_11_19_064341_create_banned_histories_table', 1),
(25, '2023_11_21_043030_create_news_letters_table', 1),
(26, '2023_11_21_094702_create_contact_messages_table', 1),
(27, '2023_11_22_105539_create_permission_tables', 1),
(28, '2023_11_29_055540_create_orders_table', 1),
(29, '2023_11_29_095126_create_coupons_table', 1),
(30, '2023_11_29_104658_create_testimonials_table', 1),
(31, '2023_11_29_104704_create_testimonial_translations_table', 1),
(32, '2023_11_29_105234_create_coupon_histories_table', 1),
(33, '2023_11_29_113632_add_min_price_to_coupon', 1),
(34, '2023_11_30_044838_create_faqs_table', 1),
(35, '2023_11_30_044844_create_faq_translations_table', 1),
(36, '2023_11_30_095404_add_wallet_balance_to_users', 1),
(37, '2023_12_04_071839_create_withraw_methods_table', 1),
(38, '2023_12_04_095319_create_withdraw_requests_table', 1),
(39, '2024_01_01_054644_create_socialite_credentials_table', 1),
(40, '2024_01_03_092007_create_custom_codes_table', 1),
(41, '2024_02_28_064128_add_forgot_info_to_admins', 1),
(42, '2024_03_28_095207_create_menus_wp_table', 1),
(43, '2024_03_28_095208_create_menu_translations_table', 1),
(44, '2024_03_28_095209_create_menu_items_wp_table', 1),
(45, '2024_03_28_095210_create_menu_item_translations_table', 1),
(46, '2024_03_28_095211_add-role-id-to-menu-items-table', 1),
(47, '2024_04_03_042331_add_new_columns_to_users', 1),
(48, '2024_04_03_044043_create_user_education_table', 1),
(49, '2024_04_03_044103_create_user_experiences_table', 1),
(50, '2024_04_03_044134_create_user_skill_topics_table', 1),
(51, '2024_04_05_060046_create_countries_table', 1),
(52, '2024_04_05_060133_create_states_table', 1),
(53, '2024_04_05_060149_create_cities_table', 1),
(54, '2024_04_08_041719_create_instructor_requests_table', 1),
(55, '2024_04_08_042513_create_instructor_request_settings_table', 1),
(56, '2024_04_15_103628_create_course_categories_table', 1),
(57, '2024_04_15_112656_create_course_category_translations_table', 1),
(58, '2024_04_18_031942_create_course_languages_table', 1),
(59, '2024_04_18_044110_create_course_levels_table', 1),
(60, '2024_04_18_044125_create_course_level_translations_table', 1),
(61, '2024_04_18_070749_create_courses_table', 1),
(62, '2024_04_21_093245_create_course_partner_instructors_table', 1),
(63, '2024_04_21_094654_create_course_selected_levels_table', 1),
(64, '2024_04_21_094841_create_course_selected_languages_table', 1),
(65, '2024_04_21_095342_create_course_selected_filter_options_table', 1),
(66, '2024_04_22_114039_create_course_chapters_table', 1),
(67, '2024_04_23_090340_create_course_chapter_items_table', 1),
(68, '2024_04_23_090700_create_course_chapter_lessons_table', 1),
(69, '2024_04_24_093046_create_quizzes_table', 1),
(70, '2024_04_24_114441_create_quiz_questions_table', 1),
(71, '2024_04_28_034905_create_quiz_question_answers_table', 1),
(72, '2024_05_06_094927_create_order_items_table', 1),
(73, '2024_05_06_094946_create_enrollments_table', 1),
(74, '2024_05_12_035535_create_course_progress_table', 1),
(75, '2024_05_13_041532_create_quiz_results_table', 1),
(76, '2024_05_13_101033_create_lesson_questions_table', 1),
(77, '2024_05_13_101258_create_lesson_replies_table', 1),
(78, '2024_05_14_095807_create_announcements_table', 1),
(79, '2024_05_14_114640_create_course_reviews_table', 1),
(80, '2024_05_16_034644_create_certificate_builders_table', 1),
(81, '2024_05_16_041919_create_certificate_builder_items_table', 1),
(82, '2024_05_16_110701_create_badges_table', 1),
(83, '2024_05_19_045947_create_hero_sections_table', 1),
(84, '2024_05_19_050000_create_hero_section_translations_table', 1),
(85, '2024_05_20_052819_create_brands_table', 1),
(86, '2024_05_20_063713_create_about_sections_table', 1),
(87, '2024_05_20_063844_create_about_section_translations_table', 1),
(88, '2024_05_20_094331_create_featured_course_sections_table', 1),
(89, '2024_05_21_050808_create_newsletter_sections_table', 1),
(90, '2024_05_21_060612_create_featured_instructors_table', 1),
(91, '2024_05_21_060634_create_featured_instructor_translations_table', 1),
(92, '2024_05_21_091423_create_counter_sections_table', 1),
(93, '2024_05_21_094646_create_faq_sections_table', 1),
(94, '2024_05_21_094700_create_faq_section_translations_table', 1),
(95, '2024_05_21_111253_create_our_features_sections_table', 1),
(96, '2024_05_21_111306_create_our_features_section_translations_table', 1),
(97, '2024_05_22_034753_create_banner_sections_table', 1),
(98, '2024_05_26_032547_create_section_settings_table', 1),
(99, '2024_05_26_052359_create_footer_settings_table', 1),
(100, '2024_05_26_065953_create_social_links_table', 1),
(101, '2024_05_26_164008_create_contact_sections_table', 1),
(102, '2024_05_27_045919_create_custom_pages_table', 1),
(103, '2024_05_27_050016_create_custom_page_translations_table', 1),
(104, '2024_06_02_045115_add_softdelete_to_courses_table', 1),
(105, '2024_06_02_080423_create_course_delete_requests_table', 1),
(106, '2024_02_10_060044_create_configurations_table', 1),
(107, '2024_09_01_042120_create_course_live_classes_table', 1),
(108, '2024_09_01_042119_create_zoom_credentials_table', 1),
(109, '2024_09_04_122554_create_jitsi_settings_table', 1),
(110, '2024_09_10_103347_create_marketing_settings_table', 1),
(111, '2024_09_28_042505_create_counter_section_translations_table', 2),
(113, '2025_09_11_131721_create_landing_pages_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\Admin', 1),
(1, 'App\\Models\\Admin', 2);

-- --------------------------------------------------------

--
-- Table structure for table `multi_currencies`
--

CREATE TABLE `multi_currencies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `currency_name` varchar(255) NOT NULL,
  `country_code` varchar(255) NOT NULL,
  `currency_code` varchar(255) NOT NULL,
  `currency_icon` varchar(255) NOT NULL,
  `is_default` varchar(255) NOT NULL,
  `currency_rate` float NOT NULL,
  `currency_position` varchar(255) NOT NULL DEFAULT 'before_price',
  `status` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `multi_currencies`
--

INSERT INTO `multi_currencies` (`id`, `currency_name`, `country_code`, `currency_code`, `currency_icon`, `is_default`, `currency_rate`, `currency_position`, `status`, `created_at`, `updated_at`) VALUES
(1, '৳-Taka', 'BDT', 'BDT', '৳', 'yes', 1, 'before_price', 'active', '2024-08-14 21:23:17', '2024-10-31 01:25:52'),
(7, '$- USD', 'USD', 'USD', '$', 'no', 130, 'before_price', 'active', '2024-10-31 01:27:21', '2024-10-31 01:27:21');

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_sections`
--

CREATE TABLE `newsletter_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `newsletter_sections`
--

INSERT INTO `newsletter_sections` (`id`, `image`, `created_at`, `updated_at`) VALUES
(1, 'uploads/custom-images/wsus-img-2025-09-20-04-58-28-2210.png', '2024-11-06 10:09:51', '2025-09-20 10:58:28');

-- --------------------------------------------------------

--
-- Table structure for table `news_letters`
--

CREATE TABLE `news_letters` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'not_verified',
  `verify_token` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `news_letters`
--

INSERT INTO `news_letters` (`id`, `email`, `status`, `verify_token`, `created_at`, `updated_at`) VALUES
(1, 'azim.hossainit@gmail.com', 'not_verified', 'EuT9huwZhVbhg8pSjJLt3awhFNOmsYFbYnqRsIWmhFVBGpp3IeloQmRTojrSYl786ThktFaYszbJB33kZ3vbUm03zTqt59ldFtsF', '2025-10-11 05:03:22', '2025-10-11 05:03:22');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `invoice_id` text DEFAULT NULL,
  `buyer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `seller_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('pending','processing','completed','declined') NOT NULL DEFAULT 'pending',
  `has_coupon` tinyint(1) NOT NULL DEFAULT 0,
  `coupon_code` varchar(255) DEFAULT NULL,
  `coupon_discount_percent` int(11) DEFAULT NULL,
  `coupon_discount_amount` double DEFAULT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `payment_status` varchar(255) DEFAULT NULL,
  `payable_amount` double DEFAULT NULL,
  `gateway_charge` double DEFAULT NULL,
  `payable_with_charge` double DEFAULT NULL,
  `paid_amount` double DEFAULT NULL,
  `conversion_rate` double DEFAULT NULL,
  `payable_currency` varchar(255) DEFAULT NULL,
  `payment_details` text DEFAULT NULL,
  `transaction_id` varchar(255) DEFAULT NULL,
  `commission_rate` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `invoice_id`, `buyer_id`, `seller_id`, `status`, `has_coupon`, `coupon_code`, `coupon_discount_percent`, `coupon_discount_amount`, `payment_method`, `payment_status`, `payable_amount`, `gateway_charge`, `payable_with_charge`, `paid_amount`, `conversion_rate`, `payable_currency`, `payment_details`, `transaction_id`, `commission_rate`, `created_at`, `updated_at`) VALUES
(1, 'cVF2uPwP2B', 2239, NULL, 'completed', 0, NULL, NULL, NULL, 'Bkash', 'paid', 1, 0, 1, 1, 1, 'BDT', '{\"trxID\":\"CIA5A1LGJN\",\"paymentID\":\"TR0011gMs3baO1757448049474\",\"payerReference\":\"68c0876feb377\",\"customerMsisdn\":\"01721431126\"}', 'CIA5A1LGJN', 10, '2025-09-10 00:01:18', '2025-09-10 00:01:18');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `qty` int(11) NOT NULL DEFAULT 1,
  `price` double NOT NULL,
  `item_type` enum('course','product') NOT NULL DEFAULT 'course',
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `commission_rate` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `qty`, `price`, `item_type`, `product_id`, `course_id`, `commission_rate`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 'course', NULL, 2, 10, '2025-09-10 00:01:18', '2025-09-10 00:01:18');

-- --------------------------------------------------------

--
-- Table structure for table `our_features_sections`
--

CREATE TABLE `our_features_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image_one` varchar(255) DEFAULT NULL,
  `image_two` varchar(255) DEFAULT NULL,
  `image_three` varchar(255) DEFAULT NULL,
  `image_four` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `our_features_sections`
--

INSERT INTO `our_features_sections` (`id`, `image_one`, `image_two`, `image_three`, `image_four`, `created_at`, `updated_at`) VALUES
(1, 'uploads/custom-images/wsus-img-2024-10-30-09-03-52-9287.png', 'uploads/custom-images/wsus-img-2024-10-30-09-07-54-6197.png', 'uploads/custom-images/wsus-img-2024-10-30-09-14-03-7760.png', 'uploads/custom-images/wsus-img-2024-10-30-09-21-32-2575.png', '2024-10-31 04:03:52', '2024-10-31 04:21:32');

-- --------------------------------------------------------

--
-- Table structure for table `our_features_section_translations`
--

CREATE TABLE `our_features_section_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `our_features_section_id` bigint(20) UNSIGNED NOT NULL DEFAULT 1,
  `lang_code` varchar(255) NOT NULL,
  `title_one` varchar(255) DEFAULT NULL,
  `sub_title_one` varchar(255) DEFAULT NULL,
  `title_two` varchar(255) DEFAULT NULL,
  `sub_title_two` varchar(255) DEFAULT NULL,
  `title_three` varchar(255) DEFAULT NULL,
  `sub_title_three` varchar(255) DEFAULT NULL,
  `title_four` varchar(255) DEFAULT NULL,
  `sub_title_four` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `our_features_section_translations`
--

INSERT INTO `our_features_section_translations` (`id`, `our_features_section_id`, `lang_code`, `title_one`, `sub_title_one`, `title_two`, `sub_title_two`, `title_three`, `sub_title_three`, `title_four`, `sub_title_four`, `created_at`, `updated_at`) VALUES
(1, 1, 'en', 'Laern Larvel', 'Become an expert in Laravel in just 30 days', 'Learn CPA', 'Become an expert in CPA in just 10 days', 'Learn Graphics', 'Become an expert in Graphics in just 10 days', 'Laern SEO', 'Become an expert in SEO in just 10 days', '2024-10-31 04:03:52', '2024-10-31 04:22:06'),
(2, 1, 'bn', 'লারভেল শিখুন', 'মাত্র ৩০ দিনে লারভেল এ এক্সপার্ট হন', 'সিপিএ শিখুন', 'মাত্র ১০ দিনে সিপিএ এ এক্সপার্ট হন', 'গ্রাফিক্স শিখুন', 'মাত্র ১০ দিনে গ্রাফিক্স  এ এক্সপার্ট হন', 'এসইও শিখুন', 'মাত্র ১০ দিনে এসইও এ এক্সপার্ট হন', '2024-10-31 04:03:52', '2024-10-31 04:23:00');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_gateways`
--

CREATE TABLE `payment_gateways` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment_gateways`
--

INSERT INTO `payment_gateways` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'razorpay_key', 'razorpay_key', '2024-08-14 21:23:17', '2025-09-08 16:22:37'),
(2, 'razorpay_secret', 'razorpay_secret', '2024-08-14 21:23:17', '2025-09-08 16:22:37'),
(3, 'razorpay_name', 'WebSolutionUs', '2024-08-14 21:23:17', '2025-09-08 16:22:37'),
(4, 'razorpay_description', 'This is test payment window', '2024-08-14 21:23:17', '2025-09-08 16:22:37'),
(5, 'razorpay_charge', '0', '2024-08-14 21:23:17', '2025-09-08 16:22:37'),
(6, 'razorpay_theme_color', '#6d0ce4', '2024-08-14 21:23:17', '2025-09-08 16:22:37'),
(7, 'razorpay_status', 'inactive', '2024-08-14 21:23:17', '2025-09-08 16:22:37'),
(8, 'razorpay_currency_id', '3', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(9, 'razorpay_image', 'uploads/website-images/razorpay.jpeg', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(10, 'flutterwave_public_key', 'flutterwave_public_key', '2024-08-14 21:23:17', '2025-09-08 16:22:45'),
(11, 'flutterwave_secret_key', 'flutterwave_secret_key', '2024-08-14 21:23:17', '2025-09-08 16:22:45'),
(12, 'flutterwave_app_name', 'WebSolutionUs', '2024-08-14 21:23:17', '2025-09-08 16:22:45'),
(13, 'flutterwave_charge', '0', '2024-08-14 21:23:17', '2025-09-08 16:22:45'),
(14, 'flutterwave_currency_id', '2', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(15, 'flutterwave_status', 'inactive', '2024-08-14 21:23:17', '2025-09-08 16:22:45'),
(16, 'flutterwave_image', 'uploads/website-images/flutterwave.jpg', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(17, 'paystack_public_key', 'paystack_public_key', '2024-08-14 21:23:17', '2025-09-08 16:17:21'),
(18, 'paystack_secret_key', 'paystack_secret_key', '2024-08-14 21:23:17', '2025-09-08 16:17:21'),
(19, 'paystack_status', 'inactive', '2024-08-14 21:23:17', '2025-09-08 16:17:21'),
(20, 'paystack_charge', '0', '2024-08-14 21:23:17', '2025-09-08 16:17:21'),
(21, 'paystack_image', 'uploads/website-images/paystack.png', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(22, 'paystack_currency_id', '2', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(23, 'mollie_key', 'mollie_key', '2024-08-14 21:23:17', '2025-09-08 16:17:12'),
(24, 'mollie_charge', '0', '2024-08-14 21:23:17', '2025-09-08 16:17:12'),
(25, 'mollie_image', 'uploads/website-images/mollie.png', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(26, 'mollie_status', 'inactive', '2024-08-14 21:23:17', '2025-09-08 16:17:12'),
(27, 'mollie_currency_id', '5', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(28, 'instamojo_account_mode', 'Sandbox', '2024-08-14 21:23:17', '2025-09-08 16:17:01'),
(29, 'instamojo_api_key', 'instamojo_api_key', '2024-08-14 21:23:17', '2025-09-08 16:17:01'),
(30, 'instamojo_auth_token', 'instamojo_auth_token', '2024-08-14 21:23:17', '2025-09-08 16:17:01'),
(31, 'instamojo_charge', '0', '2024-08-14 21:23:17', '2025-09-08 16:17:01'),
(32, 'instamojo_image', 'uploads/website-images/instamojo.png', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(33, 'instamojo_currency_id', '3', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(34, 'instamojo_status', 'inactive', '2024-08-14 21:23:17', '2025-09-08 16:17:01');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `group_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `group_name`, `created_at`, `updated_at`) VALUES
(1, 'dashboard.view', 'admin', 'dashboard', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(2, 'admin.profile.view', 'admin', 'admin profile', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(3, 'admin.profile.update', 'admin', 'admin profile', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(4, 'admin.view', 'admin', 'admin', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(5, 'admin.create', 'admin', 'admin', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(6, 'admin.store', 'admin', 'admin', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(7, 'admin.edit', 'admin', 'admin', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(8, 'admin.update', 'admin', 'admin', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(9, 'admin.delete', 'admin', 'admin', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(10, 'blog.category.view', 'admin', 'blog category', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(11, 'blog.category.create', 'admin', 'blog category', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(12, 'blog.category.translate', 'admin', 'blog category', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(13, 'blog.category.store', 'admin', 'blog category', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(14, 'blog.category.edit', 'admin', 'blog category', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(15, 'blog.category.update', 'admin', 'blog category', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(16, 'blog.category.delete', 'admin', 'blog category', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(17, 'blog.view', 'admin', 'blog', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(18, 'blog.create', 'admin', 'blog', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(19, 'blog.translate', 'admin', 'blog', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(20, 'blog.store', 'admin', 'blog', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(21, 'blog.edit', 'admin', 'blog', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(22, 'blog.update', 'admin', 'blog', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(23, 'blog.delete', 'admin', 'blog', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(24, 'blog.comment.view', 'admin', 'blog comment', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(25, 'blog.comment.update', 'admin', 'blog comment', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(26, 'blog.comment.delete', 'admin', 'blog comment', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(27, 'role.view', 'admin', 'role', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(28, 'role.create', 'admin', 'role', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(29, 'role.store', 'admin', 'role', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(30, 'role.assign', 'admin', 'role', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(31, 'role.edit', 'admin', 'role', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(32, 'role.update', 'admin', 'role', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(33, 'role.delete', 'admin', 'role', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(34, 'setting.view', 'admin', 'setting', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(35, 'setting.update', 'admin', 'setting', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(36, 'basic.payment.view', 'admin', 'basic payment', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(37, 'basic.payment.update', 'admin', 'basic payment', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(38, 'contect.message.view', 'admin', 'contect message', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(39, 'contect.message.delete', 'admin', 'contect message', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(40, 'currency.view', 'admin', 'currency', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(41, 'currency.create', 'admin', 'currency', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(42, 'currency.store', 'admin', 'currency', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(43, 'currency.edit', 'admin', 'currency', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(44, 'currency.update', 'admin', 'currency', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(45, 'currency.delete', 'admin', 'currency', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(46, 'customer.view', 'admin', 'customer', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(47, 'customer.bulk.mail', 'admin', 'customer', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(48, 'customer.create', 'admin', 'customer', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(49, 'customer.store', 'admin', 'customer', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(50, 'customer.edit', 'admin', 'customer', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(51, 'customer.update', 'admin', 'customer', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(52, 'customer.delete', 'admin', 'customer', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(53, 'language.view', 'admin', 'language', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(54, 'language.create', 'admin', 'language', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(55, 'language.store', 'admin', 'language', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(56, 'language.edit', 'admin', 'language', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(57, 'language.update', 'admin', 'language', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(58, 'language.delete', 'admin', 'language', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(59, 'language.translate', 'admin', 'language', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(60, 'language.single.translate', 'admin', 'language', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(61, 'menu.view', 'admin', 'menu builder', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(62, 'menu.create', 'admin', 'menu builder', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(63, 'menu.store', 'admin', 'menu builder', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(64, 'menu.edit', 'admin', 'menu builder', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(65, 'menu.update', 'admin', 'menu builder', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(66, 'menu.delete', 'admin', 'menu builder', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(67, 'page.management', 'admin', 'page builder', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(68, 'payment.view', 'admin', 'payment', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(69, 'payment.update', 'admin', 'payment', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(70, 'newsletter.view', 'admin', 'newsletter', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(71, 'newsletter.mail', 'admin', 'newsletter', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(72, 'newsletter.delete', 'admin', 'newsletter', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(73, 'testimonial.view', 'admin', 'testimonial', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(74, 'testimonial.create', 'admin', 'testimonial', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(75, 'testimonial.translate', 'admin', 'testimonial', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(76, 'testimonial.store', 'admin', 'testimonial', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(77, 'testimonial.edit', 'admin', 'testimonial', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(78, 'testimonial.update', 'admin', 'testimonial', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(79, 'testimonial.delete', 'admin', 'testimonial', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(80, 'faq.view', 'admin', 'faq', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(81, 'faq.create', 'admin', 'faq', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(82, 'faq.translate', 'admin', 'faq', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(83, 'faq.store', 'admin', 'faq', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(84, 'faq.edit', 'admin', 'faq', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(85, 'faq.update', 'admin', 'faq', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(86, 'faq.delete', 'admin', 'faq', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(87, 'location.view', 'admin', 'locations', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(88, 'location.create', 'admin', 'locations', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(89, 'location.store', 'admin', 'locations', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(90, 'location.edit', 'admin', 'locations', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(91, 'location.update', 'admin', 'locations', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(92, 'location.delete', 'admin', 'locations', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(93, 'instructor.request.list', 'admin', 'instructor request', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(94, 'instructor.request.setting', 'admin', 'instructor request', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(95, 'course.management', 'admin', 'courses', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(96, 'course.certificate.management', 'admin', 'course certificate management', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(97, 'badge.management', 'admin', 'Badges', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(98, 'order.management', 'admin', 'order management', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(99, 'coupon.management', 'admin', 'coupon management', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(100, 'withdraw.management', 'admin', 'withdraw management', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(101, 'appearance.management', 'admin', 'site appearance management', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(102, 'section.management', 'admin', 'site appearance management', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(103, 'brand.management', 'admin', 'brand management', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(104, 'footer.management', 'admin', 'footer management', '2024-08-14 21:23:19', '2024-08-14 21:23:19'),
(105, 'social.link.management', 'admin', 'social link management', '2024-08-14 21:23:19', '2024-08-14 21:23:19');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quizzes`
--

CREATE TABLE `quizzes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `chapter_item_id` bigint(20) UNSIGNED NOT NULL,
  `instructor_id` bigint(20) UNSIGNED NOT NULL,
  `chapter_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `time` varchar(255) DEFAULT NULL,
  `attempt` varchar(255) DEFAULT NULL,
  `pass_mark` varchar(255) DEFAULT NULL,
  `total_mark` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quiz_questions`
--

CREATE TABLE `quiz_questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `type` enum('descriptive','multiple') NOT NULL DEFAULT 'multiple',
  `grade` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quiz_question_answers`
--

CREATE TABLE `quiz_question_answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `correct` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quiz_results`
--

CREATE TABLE `quiz_results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `result` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `user_grade` int(11) DEFAULT NULL,
  `status` enum('pass','failed') DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'admin', '2024-08-14 21:23:18', '2024-08-14 21:23:18');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 1),
(39, 1),
(40, 1),
(41, 1),
(42, 1),
(43, 1),
(44, 1),
(45, 1),
(46, 1),
(47, 1),
(48, 1),
(49, 1),
(50, 1),
(51, 1),
(52, 1),
(53, 1),
(54, 1),
(55, 1),
(56, 1),
(57, 1),
(58, 1),
(59, 1),
(60, 1),
(61, 1),
(62, 1),
(63, 1),
(64, 1),
(65, 1),
(66, 1),
(67, 1),
(68, 1),
(69, 1),
(70, 1),
(71, 1),
(72, 1),
(73, 1),
(74, 1),
(75, 1),
(76, 1),
(77, 1),
(78, 1),
(79, 1),
(80, 1),
(81, 1),
(82, 1),
(83, 1),
(84, 1),
(85, 1),
(86, 1),
(87, 1),
(88, 1),
(89, 1),
(90, 1),
(91, 1),
(92, 1),
(93, 1),
(94, 1),
(95, 1),
(96, 1),
(97, 1),
(98, 1),
(99, 1),
(100, 1),
(101, 1),
(102, 1),
(103, 1),
(104, 1),
(105, 1);

-- --------------------------------------------------------

--
-- Table structure for table `section_settings`
--

CREATE TABLE `section_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `hero_section` tinyint(1) NOT NULL DEFAULT 0,
  `top_category_section` tinyint(1) NOT NULL DEFAULT 0,
  `brands_section` tinyint(1) NOT NULL DEFAULT 0,
  `about_section` tinyint(1) NOT NULL DEFAULT 0,
  `featured_course_section` tinyint(1) NOT NULL DEFAULT 0,
  `news_letter_section` tinyint(1) NOT NULL DEFAULT 0,
  `featured_instructor_section` tinyint(1) NOT NULL DEFAULT 0,
  `counter_section` tinyint(1) NOT NULL DEFAULT 0,
  `faq_section` tinyint(1) NOT NULL DEFAULT 0,
  `our_features_section` tinyint(1) NOT NULL DEFAULT 0,
  `testimonial_section` tinyint(1) NOT NULL DEFAULT 0,
  `banner_section` tinyint(1) NOT NULL DEFAULT 0,
  `latest_blog_section` tinyint(1) NOT NULL DEFAULT 0,
  `blog_page` tinyint(1) NOT NULL DEFAULT 0,
  `about_page` tinyint(1) NOT NULL DEFAULT 0,
  `contact_page` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `section_settings`
--

INSERT INTO `section_settings` (`id`, `hero_section`, `top_category_section`, `brands_section`, `about_section`, `featured_course_section`, `news_letter_section`, `featured_instructor_section`, `counter_section`, `faq_section`, `our_features_section`, `testimonial_section`, `banner_section`, `latest_blog_section`, `blog_page`, `about_page`, `contact_page`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, '2024-10-30 02:18:44', '2024-11-06 11:56:51');

-- --------------------------------------------------------

--
-- Table structure for table `seo_settings`
--

CREATE TABLE `seo_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `page_name` varchar(255) NOT NULL,
  `seo_title` text NOT NULL,
  `seo_description` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seo_settings`
--

INSERT INTO `seo_settings` (`id`, `page_name`, `seo_title`, `seo_description`, `created_at`, `updated_at`) VALUES
(1, 'home_page', 'ATS Skill', 'Online Learning Solution — 25 lakh students access quality education everyday through 10MS to boost their learning. From academics to skills, start your journey to success with ATS Skill.', '2024-08-14 21:23:18', '2024-10-31 02:35:14'),
(2, 'about_page', 'About || ATS Skill', 'About || ATS Skill', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(3, 'course_page', 'Course || ATS Skill', 'Course || ATS Skill', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(4, 'blog_page', 'Blog || ATS Skill', 'Blog || ATS Skill', '2024-08-14 21:23:18', '2024-08-14 21:23:18'),
(5, 'contact_page', 'ATS Skill', 'Contact || ATS Skill', '2024-08-14 21:23:18', '2024-08-14 21:23:18');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'app_name', 'ATS Skill', '2024-06-03 02:02:30', '2025-10-11 08:56:10'),
(2, 'version', '1.5.0', '2024-06-03 02:02:30', '2024-06-03 02:02:30'),
(3, 'logo', 'uploads/custom-images/wsus-img-2025-09-20-04-31-24-6064.png', '2024-06-03 02:02:30', '2025-09-20 10:31:24'),
(4, 'timezone', 'Asia/Dhaka', '2024-06-03 02:02:30', '2025-10-11 08:56:10'),
(5, 'favicon', 'uploads/custom-images/wsus-img-2025-09-03-01-08-58-1022.png', '2024-06-03 02:02:30', '2025-09-02 23:08:58'),
(6, 'cookie_status', 'active', '2024-08-14 21:23:17', '2025-10-11 08:58:02'),
(7, 'border', 'normal', '2024-08-14 21:23:17', '2025-10-11 08:58:02'),
(8, 'corners', 'none', '2024-08-14 21:23:17', '2025-10-11 08:58:02'),
(9, 'background_color', '#3bec18', '2024-08-14 21:23:17', '2025-10-11 08:58:02'),
(10, 'text_color', '#fafafa', '2024-08-14 21:23:17', '2025-10-11 08:58:02'),
(11, 'border_color', '#850ad6', '2024-08-14 21:23:17', '2025-10-11 08:58:02'),
(12, 'btn_bg_color', '#fffceb', '2024-08-14 21:23:17', '2025-10-11 08:58:02'),
(13, 'btn_text_color', '#4455ee', '2024-08-14 21:23:17', '2025-10-11 08:58:02'),
(14, 'link_text', 'More Info', '2024-08-14 21:23:17', '2025-10-11 08:58:02'),
(15, 'link', '/', '2024-08-14 21:23:17', '2025-10-11 08:58:02'),
(16, 'btn_text', 'Yes', '2024-08-14 21:23:17', '2025-10-11 08:58:02'),
(17, 'message', 'This website uses essential cookies to ensure its proper operation and tracking cookies to understand how you interact with it. The latter will be set only upon approval.', '2024-08-14 21:23:17', '2025-10-11 08:58:02'),
(18, 'copyright_text', 'All Rights Reserved BY: ATS Skill | Powered By: ATS Skill', '2024-08-14 21:23:17', '2025-10-11 08:58:49'),
(19, 'recaptcha_site_key', 'recaptcha_site_key', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(20, 'recaptcha_secret_key', 'recaptcha_secret_key', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(21, 'recaptcha_status', 'inactive', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(22, 'tawk_status', 'inactive', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(23, 'tawk_chat_link', 'tawk_chat_link', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(24, 'google_tagmanager_status', 'inactive', '2024-08-14 21:23:17', '2025-09-02 23:22:10'),
(25, 'google_tagmanager_id', 'G-XNM9KKMRMGfhfh', '2024-08-14 21:23:17', '2025-09-02 23:22:10'),
(26, 'pixel_status', 'inactive', '2024-08-14 21:23:17', '2025-09-02 23:22:34'),
(27, 'pixel_app_id', '4229413008245', '2024-08-14 21:23:17', '2025-09-02 23:22:34'),
(28, 'facebook_login_status', 'inactive', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(29, 'facebook_app_id', 'facebook_app_id', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(30, 'facebook_app_secret', 'facebook_app_secret', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(31, 'facebook_redirect_url', 'facebook_redirect_url', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(32, 'google_login_status', 'inactive', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(33, 'gmail_client_id', 'gmail_client_id', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(34, 'gmail_secret_id', 'gmail_secret_id', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(35, 'gmail_redirect_url', 'gmail_redirect_url', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(36, 'default_avatar', 'uploads/website-images/default-avatar.png', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(37, 'breadcrumb_image', 'uploads/website-images/breadcrumb-image.jpg', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(38, 'mail_host', 'smtp.gmail.com', '2024-08-14 21:23:17', '2025-09-02 23:25:07'),
(39, 'mail_sender_email', 'info@atsskill.com', '2024-08-14 21:23:17', '2025-09-02 23:25:07'),
(40, 'mail_username', 'info.atsskill@gmail.com', '2024-08-14 21:23:17', '2025-09-02 23:25:07'),
(41, 'mail_password', 'vccv cdmq vxgi qqnn', '2024-08-14 21:23:17', '2025-09-02 23:25:07'),
(42, 'mail_port', '587', '2024-08-14 21:23:17', '2025-09-02 23:25:07'),
(43, 'mail_encryption', 'tls', '2024-08-14 21:23:17', '2025-09-02 23:25:07'),
(44, 'mail_sender_name', 'ATS Skill', '2024-08-14 21:23:17', '2025-09-02 23:25:07'),
(45, 'contact_message_receiver_mail', 'info@atskillbd.com', '2024-08-14 21:23:17', '2025-09-02 23:25:07'),
(46, 'pusher_app_id', 'pusher_app_id', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(47, 'pusher_app_key', 'pusher_app_key', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(48, 'pusher_app_secret', 'pusher_app_secret', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(49, 'pusher_app_cluster', 'pusher_app_cluster', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(50, 'pusher_status', 'inactive', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(51, 'club_point_rate', '1', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(52, 'club_point_status', 'active', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(53, 'maintenance_mode', '0', '2024-08-14 21:23:17', '2025-09-02 23:20:17'),
(54, 'maintenance_title', 'Website Under maintenance', '2024-08-14 21:23:17', '2025-10-11 09:00:38'),
(55, 'maintenance_description', '<p>We are currently performing maintenance on our website to<br>improve your experience. Please check back later.</p>\r\n<p><strong>ATS Skill</strong></p>\r\n<p style=\"line-height: 1;\">Azim Hossain</p>\r\n<p style=\"line-height: 1;\">Founder &amp; CEO</p>', '2024-08-14 21:23:17', '2025-10-11 09:00:38'),
(56, 'last_update_date', '2024-08-15 03:23:17', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(57, 'is_queable', 'active', '2024-08-14 21:23:17', '2025-10-11 08:56:10'),
(58, 'commission_rate', '10', '2024-08-14 21:23:17', '2025-09-02 23:27:25'),
(59, 'site_address', 'Holding # 927, Manikpur, Munshiganj Sadar, Munshiganj', '2024-08-14 21:23:17', '2025-10-11 08:56:10'),
(60, 'site_email', 'info@atsskill.com', '2024-08-14 21:23:17', '2025-10-11 08:56:10'),
(61, 'site_theme', 'theme-one', '2024-08-14 21:23:17', '2025-10-11 09:55:09'),
(62, 'preloader', 'uploads/custom-images/wsus-img-2025-09-03-01-08-58-6692.png', '2024-08-14 21:23:17', '2025-09-02 23:08:58'),
(63, 'primary_color', '#5751e1', '2024-08-14 21:23:17', '2024-11-06 12:02:17'),
(64, 'secondary_color', '#ffc224', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(65, 'common_color_one', '#050071', '2024-08-14 21:23:17', '2024-11-06 12:00:00'),
(66, 'common_color_two', '#282568', '2024-08-14 21:23:17', '2024-11-06 12:00:00'),
(67, 'common_color_three', '#1c1a4a', '2024-08-14 21:23:17', '2024-11-06 12:00:00'),
(68, 'common_color_four', '#06042e', '2024-08-14 21:23:17', '2024-11-06 12:00:00'),
(69, 'common_color_five', '#4a44d1', '2024-08-14 21:23:17', '2024-11-06 11:58:57'),
(70, 'show_all_homepage', '1', '2024-08-14 21:23:17', '2025-09-20 09:31:30'),
(71, 'google_analytic_status', 'inactive', '2024-08-14 21:23:17', '2025-09-02 23:22:22'),
(72, 'google_analytic_id', 'G-XNM9KKMRMGhggghhhhf', '2024-08-14 21:23:17', '2025-09-02 23:22:22'),
(73, 'preloader_status', '0', '2024-08-14 21:23:17', '2025-10-11 08:56:10'),
(74, 'maintenance_image', '', '2024-08-14 21:23:17', '2024-08-14 21:23:17'),
(75, 'live_mail_send', '5', '2024-09-03 13:02:14', '2025-10-11 08:56:10'),
(80, 'wasabi_access_id', 'wasabi_access_id', '2024-10-03 12:52:13', '2024-10-03 12:52:13'),
(81, 'wasabi_secret_key', 'wasabi_secret_key', '2024-10-03 12:52:13', '2024-10-03 12:52:13'),
(82, 'wasabi_bucket', 'wasabi_bucket', '2024-10-03 12:52:13', '2024-10-03 12:52:13'),
(83, 'wasabi_region', 'us-east-1', '2024-10-03 12:52:13', '2024-10-03 12:52:13'),
(84, 'wasabi_status', 'inactive', '2024-10-03 12:52:13', '2024-10-03 12:52:13'),
(85, 'aws_access_id', 'aws_access_id', '2024-10-03 12:52:13', '2024-10-03 12:52:13'),
(86, 'aws_secret_key', 'aws_secret_key', '2024-10-03 12:52:13', '2024-10-03 12:52:13'),
(87, 'aws_bucket', 'aws_bucket', '2024-10-03 12:52:13', '2024-10-03 12:52:13'),
(88, 'aws_region', 'us-east-1', '2024-10-03 12:52:13', '2024-10-03 12:52:13'),
(89, 'aws_status', 'inactive', '2024-10-03 12:52:13', '2024-10-03 12:52:13'),
(90, 'header_topbar_status', 'active', '2024-10-03 12:52:13', '2025-10-11 08:56:10'),
(91, 'cursor_dot_status', 'active', '2024-10-03 12:52:13', '2025-10-11 08:56:10'),
(92, 'header_social_status', 'active', '2024-10-03 12:52:13', '2025-10-11 08:56:10');

-- --------------------------------------------------------

--
-- Table structure for table `socialite_credentials`
--

CREATE TABLE `socialite_credentials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `provider_name` varchar(255) NOT NULL,
  `provider_id` varchar(255) DEFAULT NULL,
  `access_token` varchar(255) DEFAULT NULL,
  `refresh_token` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `social_links`
--

CREATE TABLE `social_links` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `social_links`
--

INSERT INTO `social_links` (`id`, `link`, `icon`, `status`, `created_at`, `updated_at`) VALUES
(1, 'https://www.facebook.com/AzimTechSolutions/', 'uploads/custom-images/wsus-img-2024-10-30-07-29-35-4545.png', 1, '2024-10-31 02:29:35', '2025-10-11 15:23:11'),
(2, 'https://wa.me/+8801624965170', 'uploads/custom-images/wsus-img-2024-10-30-07-30-12-2055.png', 1, '2024-10-31 02:30:12', '2025-09-03 00:14:17'),
(3, 'https://www.youtube.com/@azimtechsolutions', 'uploads/custom-images/wsus-img-2024-10-30-07-30-33-6062.png', 1, '2024-10-31 02:30:33', '2025-10-11 15:25:04');

-- --------------------------------------------------------

--
-- Table structure for table `states`
--

CREATE TABLE `states` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `country_id` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `rating` varchar(255) DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `image`, `rating`, `status`, `created_at`, `updated_at`) VALUES
(2, 'uploads/custom-images/wsus-img-2025-09-03-02-49-13-4648.png', '5', 1, '2024-11-06 10:05:28', '2025-09-03 00:49:13'),
(3, 'uploads/custom-images/wsus-img-2025-09-03-02-51-00-9729.jpg', '5', 1, '2025-09-03 00:47:32', '2025-09-03 00:51:00');

-- --------------------------------------------------------

--
-- Table structure for table `testimonial_translations`
--

CREATE TABLE `testimonial_translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `testimonial_id` bigint(20) UNSIGNED NOT NULL,
  `lang_code` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `designation` varchar(255) NOT NULL,
  `comment` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `testimonial_translations`
--

INSERT INTO `testimonial_translations` (`id`, `testimonial_id`, `lang_code`, `name`, `designation`, `comment`, `created_at`, `updated_at`) VALUES
(3, 2, 'en', 'Mahadi Hasan', 'Marketing Expert', 'I took the \'Excel for Beginners\' course and was amazed at how much I learned in such a short time. The instructor explained everything clearly', '2024-11-06 10:05:28', '2025-09-03 00:49:13'),
(4, 2, 'bn', 'Md Khaledur Rahman', 'Manager', 'I took the \'Excel for Beginners\' course and was amazed at how much I learned in such a short time. The instructor explained everything clearly', '2024-11-06 10:05:28', '2024-11-06 10:05:28'),
(5, 3, 'en', 'Rifah Hasan', 'Graphysic Designer', 'Beast Patform For Larn', '2025-09-03 00:47:32', '2025-09-03 00:47:32'),
(6, 3, 'bn', 'Rifah Hasan', 'Graphysic Designer', 'Beast Patform For Larn', '2025-09-03 00:47:32', '2025-09-03 00:47:32');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `role` enum('instructor','student') NOT NULL DEFAULT 'student',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `is_banned` varchar(255) NOT NULL DEFAULT 'no',
  `verification_token` varchar(255) DEFAULT NULL,
  `forget_password_token` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `image` varchar(255) NOT NULL DEFAULT '/uploads/website-images/frontend-avatar.png',
  `cover` varchar(255) NOT NULL DEFAULT '/uploads/website-images/frontend-cover.png',
  `wallet_balance` decimal(8,2) NOT NULL DEFAULT 0.00,
  `bio` text DEFAULT NULL,
  `short_bio` text DEFAULT NULL,
  `job_title` varchar(255) DEFAULT NULL,
  `gender` enum('male','female') DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `country_id` bigint(20) UNSIGNED DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `facebook` varchar(255) DEFAULT NULL,
  `twitter` varchar(255) DEFAULT NULL,
  `linkedin` varchar(255) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `github` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `role`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `status`, `is_banned`, `verification_token`, `forget_password_token`, `phone`, `address`, `image`, `cover`, `wallet_balance`, `bio`, `short_bio`, `job_title`, `gender`, `age`, `country_id`, `state`, `city`, `facebook`, `twitter`, `linkedin`, `website`, `github`) VALUES
(1002, 'Azim Hossain', 'azim.hossain@gmail.com', 'instructor', '2024-11-05 23:07:15', '$2y$10$A1bmpl2p.PxPtiyZWKaww.50h7Y7hi8vHmYiP4awFlHSVXMm/6Jyi', NULL, '2024-11-05 23:06:42', '2025-09-04 20:02:42', 'active', 'no', NULL, NULL, '01624965170', NULL, 'uploads/custom-images/AzimPhoto.png', '/uploads/website-images/frontend-cover.png', 1350.00, 'Sr Web Developer', 'Sr Web Developer', 'Sr Web Developer', 'male', 28, NULL, NULL, NULL, 'https://facebook.com', 'https://linkedin.com', 'https://twitter.com', 'https://www.atsskill.com', 'https://twitter.com'),
(1004, 'Shaon Chandra Ghosh', 'mr.shaon0@gmail.com', 'instructor', '2024-11-06 08:36:38', '$2y$10$99dt22Y1J3hdyE9MxqTi4OdNrKS27U7IKVkFfcznYgxCWXxuxohJm', NULL, '2024-11-06 08:36:18', '2025-09-04 16:33:14', 'active', 'no', NULL, NULL, '01721431126', NULL, 'uploads/custom-images/ShaonPhoto.png', '/uploads/website-images/frontend-cover.png', 900.00, 'Digital Marketer', 'Digital Marketer', 'Digital Marketer', 'male', 25, NULL, NULL, NULL, 'https://facebook.com', 'https://linkedin.com', 'https://twitter.com', 'https://www.shebaonline.top', 'https://www.shebaonline.top'),
(1005, 'Mehedi Hasan', 'mehedihasan@gmail.com', 'instructor', '2024-11-06 08:49:43', '$2y$10$jXProW7p5azsIyUPO7su3..gP2Sgmekfe6L6/5Ze.OeKxX3pwXEGe', NULL, '2024-11-06 08:44:41', '2024-11-06 09:20:36', 'active', 'no', NULL, NULL, '01318812549', NULL, 'uploads/custom-images/mehedi.jpg', '/uploads/website-images/frontend-cover.png', 0.00, 'Graphics Designer', 'Graphics Designer', 'Graphics Designer', 'male', 26, NULL, NULL, NULL, 'https://facebook.com', 'https://facebook.com', 'https://facebook.com', 'https://facebook.com', 'https://facebook.com'),
(1006, 'Md. Samiul Tareq', 'samiultareq@gmail.com', 'instructor', '2024-11-06 09:04:28', '$2y$10$9I6SJF5KddpnFidB0CrCj.9u7n07yI0uPuVkHw9YHf/ftF7U4HtWW', NULL, '2024-11-06 08:55:54', '2025-10-11 06:05:35', 'active', 'no', NULL, NULL, '01759424946', NULL, 'uploads/custom-images/tareq.jpg', '/uploads/website-images/frontend-cover.png', 0.00, 'SEO Expert', 'SEO Expert', 'SEO Expert', 'male', 27, NULL, NULL, NULL, 'https://facebook.com', 'https://facebook.com', 'https://facebook.com', 'https://facebook.com', 'https://facebook.com'),
(2239, 'Shaon Chandra Ghosh', 'shaonbnet@gmail.com', 'student', '2024-11-06 09:04:28', '$2y$10$BHBDuIpjza/bGwPZ/P6ON..mOEcDVfzsb74AB2md/akBP5Q2kVyPO', NULL, '2025-09-03 01:01:51', '2025-09-03 02:25:46', 'active', 'no', NULL, NULL, NULL, NULL, '/uploads/website-images/frontend-avatar.png', '/uploads/website-images/frontend-cover.png', 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2240, 'Kanika', 'kanaikaranigush@gmail.com', 'student', '2024-11-06 09:04:29', '$2y$12$KgZ0D1DOOHddSif/C4.82uMZ9.Dp/gzkmlDYo90ODfFSJll54bxZ2', NULL, '2025-09-03 22:27:03', '2025-09-08 16:03:53', 'active', 'no', NULL, NULL, NULL, NULL, '/uploads/website-images/frontend-avatar.png', '/uploads/website-images/frontend-cover.png', 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2241, 'Azim Hossain', 'azim.hossainit@gmail.com', 'student', NULL, '$2y$12$qkBvLmcVqIxj2pq3uN3nCOWyDYE3zlPu580U19AxVYeCpSId9noW2', NULL, '2025-10-11 09:23:57', '2025-10-11 09:23:57', 'active', 'no', 'dzQfmPGsAGNGwSA1djS7dPme90JKLHLoVsRBJB1fBaebynxcSRwfdxNtcjHUxprwCNoz7ED7vUf8mH6yc1lxsWeXzitCpgLp4rTf', NULL, NULL, NULL, '/uploads/website-images/frontend-avatar.png', '/uploads/website-images/frontend-cover.png', 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_education`
--

CREATE TABLE `user_education` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `organization` varchar(255) DEFAULT NULL,
  `degree` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `current` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_experiences`
--

CREATE TABLE `user_experiences` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `company` varchar(255) DEFAULT NULL,
  `position` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `current` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_skill_topics`
--

CREATE TABLE `user_skill_topics` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `withdraw_methods`
--

CREATE TABLE `withdraw_methods` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `min_amount` decimal(8,2) NOT NULL DEFAULT 0.00,
  `max_amount` decimal(8,2) NOT NULL DEFAULT 0.00,
  `description` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `withdraw_methods`
--

INSERT INTO `withdraw_methods` (`id`, `name`, `min_amount`, `max_amount`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Bikash Personal', 500.00, 10000.00, '<p>Enter Your Bikash Personal Number</p>', 'active', '2024-11-05 23:23:37', '2024-11-05 23:23:37'),
(2, 'Nagod Personal', 500.00, 10000.00, '<p>Enter Your Nagod Personal</p>', 'active', '2024-11-05 23:24:06', '2024-11-05 23:24:06'),
(3, 'Rocket Personal', 500.00, 10000.00, '<p>Enter Rocket Personal Number</p>', 'active', '2024-11-05 23:24:35', '2024-11-05 23:24:35');

-- --------------------------------------------------------

--
-- Table structure for table `withdraw_requests`
--

CREATE TABLE `withdraw_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL,
  `method` varchar(255) NOT NULL,
  `current_amount` decimal(8,2) NOT NULL DEFAULT 0.00,
  `withdraw_amount` decimal(8,2) NOT NULL DEFAULT 0.00,
  `account_info` text NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `approved_date` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `zoom_credentials`
--

CREATE TABLE `zoom_credentials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `instructor_id` bigint(20) UNSIGNED NOT NULL,
  `client_id` varchar(255) NOT NULL,
  `client_secret` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_sections`
--
ALTER TABLE `about_sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_section_translations`
--
ALTER TABLE `about_section_translations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `badges`
--
ALTER TABLE `badges`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banned_histories`
--
ALTER TABLE `banned_histories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banner_sections`
--
ALTER TABLE `banner_sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `basic_payments`
--
ALTER TABLE `basic_payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blog_categories`
--
ALTER TABLE `blog_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blog_category_translations`
--
ALTER TABLE `blog_category_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `blog_category_translations_blog_category_id_foreign` (`blog_category_id`);

--
-- Indexes for table `blog_comments`
--
ALTER TABLE `blog_comments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blog_translations`
--
ALTER TABLE `blog_translations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `certificate_builders`
--
ALTER TABLE `certificate_builders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `certificate_builder_items`
--
ALTER TABLE `certificate_builder_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cities_state_id_foreign` (`state_id`);

--
-- Indexes for table `configurations`
--
ALTER TABLE `configurations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_sections`
--
ALTER TABLE `contact_sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `counter_sections`
--
ALTER TABLE `counter_sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `counter_section_translations`
--
ALTER TABLE `counter_section_translations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coupon_histories`
--
ALTER TABLE `coupon_histories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course_categories`
--
ALTER TABLE `course_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course_category_translations`
--
ALTER TABLE `course_category_translations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course_chapters`
--
ALTER TABLE `course_chapters`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_chapters_course_id_foreign` (`course_id`);

--
-- Indexes for table `course_chapter_items`
--
ALTER TABLE `course_chapter_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_chapter_items_instructor_id_foreign` (`instructor_id`),
  ADD KEY `course_chapter_items_chapter_id_foreign` (`chapter_id`);

--
-- Indexes for table `course_chapter_lessons`
--
ALTER TABLE `course_chapter_lessons`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_chapter_lessons_instructor_id_foreign` (`instructor_id`),
  ADD KEY `course_chapter_lessons_chapter_id_foreign` (`chapter_id`),
  ADD KEY `course_chapter_lessons_chapter_item_id_foreign` (`chapter_item_id`);

--
-- Indexes for table `course_delete_requests`
--
ALTER TABLE `course_delete_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course_languages`
--
ALTER TABLE `course_languages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course_levels`
--
ALTER TABLE `course_levels`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course_level_translations`
--
ALTER TABLE `course_level_translations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course_live_classes`
--
ALTER TABLE `course_live_classes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_live_classes_lesson_id_foreign` (`lesson_id`);

--
-- Indexes for table `course_partner_instructors`
--
ALTER TABLE `course_partner_instructors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course_progress`
--
ALTER TABLE `course_progress`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course_reviews`
--
ALTER TABLE `course_reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course_selected_filter_options`
--
ALTER TABLE `course_selected_filter_options`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course_selected_languages`
--
ALTER TABLE `course_selected_languages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course_selected_levels`
--
ALTER TABLE `course_selected_levels`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `custom_codes`
--
ALTER TABLE `custom_codes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `custom_pages`
--
ALTER TABLE `custom_pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `custom_page_translations`
--
ALTER TABLE `custom_page_translations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `custom_paginations`
--
ALTER TABLE `custom_paginations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `email_templates`
--
ALTER TABLE `email_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `enrollments_order_id_foreign` (`order_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `faq_sections`
--
ALTER TABLE `faq_sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `faq_section_translations`
--
ALTER TABLE `faq_section_translations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `faq_translations`
--
ALTER TABLE `faq_translations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `featured_course_sections`
--
ALTER TABLE `featured_course_sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `featured_instructors`
--
ALTER TABLE `featured_instructors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `featured_instructor_translations`
--
ALTER TABLE `featured_instructor_translations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `footer_settings`
--
ALTER TABLE `footer_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hero_sections`
--
ALTER TABLE `hero_sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hero_section_translations`
--
ALTER TABLE `hero_section_translations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `instructor_requests`
--
ALTER TABLE `instructor_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `instructor_request_settings`
--
ALTER TABLE `instructor_request_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `instructor_request_setting_translations`
--
ALTER TABLE `instructor_request_setting_translations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jitsi_settings`
--
ALTER TABLE `jitsi_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jitsi_settings_instructor_id_foreign` (`instructor_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `landing_pages`
--
ALTER TABLE `landing_pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `landing_pages_slug_unique` (`slug`);

--
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `languages_name_unique` (`name`),
  ADD UNIQUE KEY `languages_code_unique` (`code`);

--
-- Indexes for table `lesson_questions`
--
ALTER TABLE `lesson_questions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lesson_replies`
--
ALTER TABLE `lesson_replies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lesson_replies_question_id_foreign` (`question_id`);

--
-- Indexes for table `marketing_settings`
--
ALTER TABLE `marketing_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_items_menu_id_foreign` (`menu_id`);

--
-- Indexes for table `menu_item_translations`
--
ALTER TABLE `menu_item_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_item_translations_menu_item_id_foreign` (`menu_item_id`);

--
-- Indexes for table `menu_translations`
--
ALTER TABLE `menu_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_translations_menu_id_foreign` (`menu_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `multi_currencies`
--
ALTER TABLE `multi_currencies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `newsletter_sections`
--
ALTER TABLE `newsletter_sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news_letters`
--
ALTER TABLE `news_letters`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`);

--
-- Indexes for table `our_features_sections`
--
ALTER TABLE `our_features_sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `our_features_section_translations`
--
ALTER TABLE `our_features_section_translations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payment_gateways`
--
ALTER TABLE `payment_gateways`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quiz_questions_quiz_id_foreign` (`quiz_id`);

--
-- Indexes for table `quiz_question_answers`
--
ALTER TABLE `quiz_question_answers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `quiz_results`
--
ALTER TABLE `quiz_results`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `section_settings`
--
ALTER TABLE `section_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `seo_settings`
--
ALTER TABLE `seo_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `socialite_credentials`
--
ALTER TABLE `socialite_credentials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_links`
--
ALTER TABLE `social_links`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `states`
--
ALTER TABLE `states`
  ADD PRIMARY KEY (`id`),
  ADD KEY `states_country_id_foreign` (`country_id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonial_translations`
--
ALTER TABLE `testimonial_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `testimonial_translations_lang_code_index` (`lang_code`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `user_education`
--
ALTER TABLE `user_education`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_experiences`
--
ALTER TABLE `user_experiences`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_skill_topics`
--
ALTER TABLE `user_skill_topics`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `withdraw_methods`
--
ALTER TABLE `withdraw_methods`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `withdraw_requests`
--
ALTER TABLE `withdraw_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `zoom_credentials`
--
ALTER TABLE `zoom_credentials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zoom_credentials_instructor_id_foreign` (`instructor_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_sections`
--
ALTER TABLE `about_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `about_section_translations`
--
ALTER TABLE `about_section_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `badges`
--
ALTER TABLE `badges`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `banned_histories`
--
ALTER TABLE `banned_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `banner_sections`
--
ALTER TABLE `banner_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `basic_payments`
--
ALTER TABLE `basic_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `blog_categories`
--
ALTER TABLE `blog_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `blog_category_translations`
--
ALTER TABLE `blog_category_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `blog_comments`
--
ALTER TABLE `blog_comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blog_translations`
--
ALTER TABLE `blog_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `certificate_builders`
--
ALTER TABLE `certificate_builders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `certificate_builder_items`
--
ALTER TABLE `certificate_builder_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `configurations`
--
ALTER TABLE `configurations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `contact_sections`
--
ALTER TABLE `contact_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `counter_sections`
--
ALTER TABLE `counter_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `counter_section_translations`
--
ALTER TABLE `counter_section_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `coupon_histories`
--
ALTER TABLE `coupon_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `course_categories`
--
ALTER TABLE `course_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `course_category_translations`
--
ALTER TABLE `course_category_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `course_chapters`
--
ALTER TABLE `course_chapters`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `course_chapter_items`
--
ALTER TABLE `course_chapter_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2451;

--
-- AUTO_INCREMENT for table `course_chapter_lessons`
--
ALTER TABLE `course_chapter_lessons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `course_delete_requests`
--
ALTER TABLE `course_delete_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `course_languages`
--
ALTER TABLE `course_languages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `course_levels`
--
ALTER TABLE `course_levels`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `course_level_translations`
--
ALTER TABLE `course_level_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `course_live_classes`
--
ALTER TABLE `course_live_classes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `course_partner_instructors`
--
ALTER TABLE `course_partner_instructors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `course_progress`
--
ALTER TABLE `course_progress`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `course_reviews`
--
ALTER TABLE `course_reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `course_selected_filter_options`
--
ALTER TABLE `course_selected_filter_options`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `course_selected_languages`
--
ALTER TABLE `course_selected_languages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `course_selected_levels`
--
ALTER TABLE `course_selected_levels`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `custom_codes`
--
ALTER TABLE `custom_codes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `custom_pages`
--
ALTER TABLE `custom_pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `custom_page_translations`
--
ALTER TABLE `custom_page_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `custom_paginations`
--
ALTER TABLE `custom_paginations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `email_templates`
--
ALTER TABLE `email_templates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faq_sections`
--
ALTER TABLE `faq_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `faq_section_translations`
--
ALTER TABLE `faq_section_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faq_translations`
--
ALTER TABLE `faq_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `featured_course_sections`
--
ALTER TABLE `featured_course_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `featured_instructors`
--
ALTER TABLE `featured_instructors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `featured_instructor_translations`
--
ALTER TABLE `featured_instructor_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `footer_settings`
--
ALTER TABLE `footer_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hero_sections`
--
ALTER TABLE `hero_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hero_section_translations`
--
ALTER TABLE `hero_section_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `instructor_requests`
--
ALTER TABLE `instructor_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `instructor_request_settings`
--
ALTER TABLE `instructor_request_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `instructor_request_setting_translations`
--
ALTER TABLE `instructor_request_setting_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `jitsi_settings`
--
ALTER TABLE `jitsi_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `landing_pages`
--
ALTER TABLE `landing_pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `lesson_questions`
--
ALTER TABLE `lesson_questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `lesson_replies`
--
ALTER TABLE `lesson_replies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `marketing_settings`
--
ALTER TABLE `marketing_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `menu_item_translations`
--
ALTER TABLE `menu_item_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `menu_translations`
--
ALTER TABLE `menu_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=114;

--
-- AUTO_INCREMENT for table `multi_currencies`
--
ALTER TABLE `multi_currencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `newsletter_sections`
--
ALTER TABLE `newsletter_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `news_letters`
--
ALTER TABLE `news_letters`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `our_features_sections`
--
ALTER TABLE `our_features_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `our_features_section_translations`
--
ALTER TABLE `our_features_section_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `payment_gateways`
--
ALTER TABLE `payment_gateways`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=106;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quizzes`
--
ALTER TABLE `quizzes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quiz_question_answers`
--
ALTER TABLE `quiz_question_answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quiz_results`
--
ALTER TABLE `quiz_results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `section_settings`
--
ALTER TABLE `section_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `seo_settings`
--
ALTER TABLE `seo_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT for table `socialite_credentials`
--
ALTER TABLE `socialite_credentials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `social_links`
--
ALTER TABLE `social_links`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `states`
--
ALTER TABLE `states`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `testimonial_translations`
--
ALTER TABLE `testimonial_translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2242;

--
-- AUTO_INCREMENT for table `user_education`
--
ALTER TABLE `user_education`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_experiences`
--
ALTER TABLE `user_experiences`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_skill_topics`
--
ALTER TABLE `user_skill_topics`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `withdraw_methods`
--
ALTER TABLE `withdraw_methods`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `withdraw_requests`
--
ALTER TABLE `withdraw_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `zoom_credentials`
--
ALTER TABLE `zoom_credentials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `blog_category_translations`
--
ALTER TABLE `blog_category_translations`
  ADD CONSTRAINT `blog_category_translations_blog_category_id_foreign` FOREIGN KEY (`blog_category_id`) REFERENCES `blog_categories` (`id`);

--
-- Constraints for table `cities`
--
ALTER TABLE `cities`
  ADD CONSTRAINT `cities_state_id_foreign` FOREIGN KEY (`state_id`) REFERENCES `states` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `course_chapters`
--
ALTER TABLE `course_chapters`
  ADD CONSTRAINT `course_chapters_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `course_chapter_items`
--
ALTER TABLE `course_chapter_items`
  ADD CONSTRAINT `course_chapter_items_chapter_id_foreign` FOREIGN KEY (`chapter_id`) REFERENCES `course_chapters` (`id`),
  ADD CONSTRAINT `course_chapter_items_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `course_chapter_lessons`
--
ALTER TABLE `course_chapter_lessons`
  ADD CONSTRAINT `course_chapter_lessons_chapter_id_foreign` FOREIGN KEY (`chapter_id`) REFERENCES `course_chapters` (`id`),
  ADD CONSTRAINT `course_chapter_lessons_chapter_item_id_foreign` FOREIGN KEY (`chapter_item_id`) REFERENCES `course_chapter_items` (`id`),
  ADD CONSTRAINT `course_chapter_lessons_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `course_live_classes`
--
ALTER TABLE `course_live_classes`
  ADD CONSTRAINT `course_live_classes_lesson_id_foreign` FOREIGN KEY (`lesson_id`) REFERENCES `course_chapter_lessons` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD CONSTRAINT `enrollments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `jitsi_settings`
--
ALTER TABLE `jitsi_settings`
  ADD CONSTRAINT `jitsi_settings_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `lesson_replies`
--
ALTER TABLE `lesson_replies`
  ADD CONSTRAINT `lesson_replies_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `lesson_questions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD CONSTRAINT `menu_items_menu_id_foreign` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `menu_item_translations`
--
ALTER TABLE `menu_item_translations`
  ADD CONSTRAINT `menu_item_translations_menu_item_id_foreign` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menu_translations`
--
ALTER TABLE `menu_translations`
  ADD CONSTRAINT `menu_translations_menu_id_foreign` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD CONSTRAINT `quiz_questions_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `states`
--
ALTER TABLE `states`
  ADD CONSTRAINT `states_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `zoom_credentials`
--
ALTER TABLE `zoom_credentials`
  ADD CONSTRAINT `zoom_credentials_instructor_id_foreign` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
