-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1
-- Час створення: Квт 01 2026 р., 16:33
-- Версія сервера: 10.4.32-MariaDB
-- Версія PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База даних: `selfassesment`
--

-- --------------------------------------------------------

--
-- Структура таблиці `life_areas`
--

CREATE TABLE `life_areas` (
  `id_areas` int(11) NOT NULL,
  `area` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `life_areas`
--

INSERT INTO `life_areas` (`id_areas`, `area`) VALUES
(1, 'Career'),
(2, 'Finances'),
(3, 'Family'),
(4, 'Environment'),
(5, 'Self Development'),
(6, 'Travelling'),
(7, 'Rest'),
(9, 'Entertainment');

-- --------------------------------------------------------

--
-- Дублююча структура для представлення `life_balance_view_1`
-- (Див. нижче для фактичного подання)
--
CREATE TABLE `life_balance_view_1` (
`area` text
,`dream_description` text
,`points` int(11)
);

-- --------------------------------------------------------

--
-- Структура таблиці `life_circle`
--

CREATE TABLE `life_circle` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `life_areas_id_areas` int(11) NOT NULL,
  `dream_description` text NOT NULL,
  `points` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `life_circle`
--

INSERT INTO `life_circle` (`id`, `user_id`, `life_areas_id_areas`, `dream_description`, `points`) VALUES
(1, 1, 1, 'Successful career in economics, own business, leadership position', 2),
(2, 1, 2, 'Assets 500,000 USD, stable income 10,000 USD monthly', 0),
(3, 1, 3, 'Happy family, strong relationships, time with family', 8),
(4, 1, 4, 'Supportive and motivated people, positive environment', 7),
(5, 1, 5, 'C1 English, C1 German, professional courses', 6),
(6, 1, 6, 'Travel to different countries, learn new skills', 5),
(7, 1, 7, 'Enough sleep, time for hobbies, 1 hour daily rest', 5),
(8, 1, 8, 'Good health, gym 3-4 times per week, active lifestyle', 7);

-- --------------------------------------------------------

--
-- Структура таблиці `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `contact` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `users`
--

INSERT INTO `users` (`id`, `name`, `description`, `contact`) VALUES
(1, 'Kocharova Anna-Sodii', 'Student', '+3809384176765');

-- --------------------------------------------------------

--
-- Структура для представлення `life_balance_view_1`
--
DROP TABLE IF EXISTS `life_balance_view_1`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `life_balance_view_1`  AS SELECT `life_areas`.`area` AS `area`, `life_circle`.`dream_description` AS `dream_description`, `life_circle`.`points` AS `points` FROM (`life_circle` join `life_areas` on(`life_circle`.`life_areas_id_areas` = `life_areas`.`id_areas`)) WHERE `life_circle`.`user_id` = 1 ;

--
-- Індекси збережених таблиць
--

--
-- Індекси таблиці `life_areas`
--
ALTER TABLE `life_areas`
  ADD PRIMARY KEY (`id_areas`);

--
-- Індекси таблиці `life_circle`
--
ALTER TABLE `life_circle`
  ADD PRIMARY KEY (`id`);

--
-- Індекси таблиці `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
