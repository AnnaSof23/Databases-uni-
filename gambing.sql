-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1
-- Час створення: Трв 05 2026 р., 13:20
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
-- База даних: `gambing`
--

-- --------------------------------------------------------

--
-- Структура таблиці `games`
--

CREATE TABLE `games` (
  `id` int(11) NOT NULL,
  `game_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `games`
--

INSERT INTO `games` (`id`, `game_name`) VALUES
(1, 'Покер'),
(2, 'Рулетка'),
(3, 'Блекджек'),
(4, 'Слоти'),
(5, 'Баккара');

-- --------------------------------------------------------

--
-- Структура таблиці `players`
--

CREATE TABLE `players` (
  `id` int(11) NOT NULL,
  `surname` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `balance` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `players`
--

INSERT INTO `players` (`id`, `surname`, `email`, `balance`) VALUES
(1, 'Іваненко', 'ivanchenko@gmail.com', 1000.00),
(2, 'Петренко', 'petrenko@gmail.com', 750.00),
(3, 'Шевченко', 'shevchenko@gmail.com', 800.00),
(4, 'Коваленко', 'kovalenko@gmail.com', 1200.00),
(5, 'Бондаренко', 'bondarenko@gmail.com', 1500.00),
(6, 'Ткаченко', 'tkachenko@gmail.com', 400.00),
(7, 'Мельник', 'melnik@gmail.com', 950.00),
(8, 'Кравченко', 'kravchenko@gmail.com', 1100.00),
(9, 'Олійник', 'oliynuk@gmail.com', 1000.00),
(10, 'Сівченко', 'sivchenko@gmail.com', 800.00);

-- --------------------------------------------------------

--
-- Структура таблиці `rates`
--

CREATE TABLE `rates` (
  `id` int(11) NOT NULL,
  `player` int(11) NOT NULL,
  `game` int(11) NOT NULL,
  `sum` decimal(10,0) NOT NULL,
  `result` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `rates`
--

INSERT INTO `rates` (`id`, `player`, `game`, `sum`, `result`) VALUES
(1, 1, 1, 100, 'win\r\n'),
(2, 2, 1, 300, 'lose'),
(3, 3, 2, 500, 'lose'),
(4, 4, 4, 200, 'lose\r\n'),
(5, 5, 3, 250, 'win'),
(6, 6, 1, 400, 'win');

-- --------------------------------------------------------

--
-- Структура таблиці `tournaments`
--

CREATE TABLE `tournaments` (
  `id` int(11) NOT NULL,
  `tournament` varchar(100) NOT NULL,
  `game` int(11) NOT NULL,
  `fund` decimal(10,0) NOT NULL,
  `start` date NOT NULL,
  `stop` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `tournaments`
--

INSERT INTO `tournaments` (`id`, `tournament`, `game`, `fund`, `start`, `stop`) VALUES
(1, 'Покерний кубок', 1, 5000, '2026-04-06', '2026-04-07'),
(2, 'Ніч рулетки', 2, 3000, '2026-04-09', '2026-04-09'),
(3, 'Турнір блекджек', 3, 2000, '2026-04-12', '2026-04-14');

--
-- Індекси збережених таблиць
--

--
-- Індекси таблиці `games`
--
ALTER TABLE `games`
  ADD PRIMARY KEY (`id`);

--
-- Індекси таблиці `players`
--
ALTER TABLE `players`
  ADD PRIMARY KEY (`id`);

--
-- Індекси таблиці `rates`
--
ALTER TABLE `rates`
  ADD PRIMARY KEY (`id`);

--
-- Індекси таблиці `tournaments`
--
ALTER TABLE `tournaments`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для збережених таблиць
--

--
-- AUTO_INCREMENT для таблиці `games`
--
ALTER TABLE `games`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблиці `players`
--
ALTER TABLE `players`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT для таблиці `rates`
--
ALTER TABLE `rates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT для таблиці `tournaments`
--
ALTER TABLE `tournaments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
