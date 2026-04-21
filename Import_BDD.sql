-- phpMyAdmin SQL Dump
-- version 5.2.3-1.fc41
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Mar 24, 2026 at 01:13 PM
-- Server version: 10.11.11-MariaDB
-- PHP Version: 8.1.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `M_Pouillaude__B_Noufel__A_Elfeddi__N_Hamza__A_Aghani`
--

-- --------------------------------------------------------

--
-- Table structure for table `Absence`
--

CREATE TABLE `Absence` (
  `id_cours_date` int(11) NOT NULL,
  `id_dossier` int(11) NOT NULL,
  `retard` int(11) DEFAULT 15,
  `justificatif` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Absence`
--

INSERT INTO `Absence` (`id_cours_date`, `id_dossier`, `retard`, `justificatif`) VALUES
(1, 1, 15, 0),
(2, 5, 20, 0),
(3, 3, 120, 0),
(4, 2, 10, 1),
(5, 8, 45, 0),
(6, 4, 15, 0),
(7, 10, 90, 1),
(8, 15, 30, 0),
(9, 6, 25, 0),
(10, 23, 65, 0),
(11, 27, 15, 0),
(12, 11, 10, 1),
(13, 31, 15, 0),
(14, 16, 15, 0),
(15, 41, 180, 1),
(16, 7, 5, 0),
(17, 12, 10, 0),
(18, 45, 15, 0),
(19, 13, 20, 0),
(20, 25, 45, 1),
(21, 14, 10, 0),
(22, 52, 15, 0),
(23, 17, 120, 0),
(24, 18, 15, 0),
(25, 64, 30, 0),
(26, 19, 10, 1),
(27, 20, 15, 0),
(28, 71, 90, 1),
(29, 21, 20, 0),
(30, 22, 15, 0),
(31, 24, 45, 0),
(32, 26, 15, 0),
(33, 28, 10, 1),
(34, 29, 15, 0),
(35, 30, 65, 0),
(36, 32, 20, 0),
(37, 33, 15, 0),
(38, 34, 30, 1),
(39, 35, 15, 0),
(40, 36, 10, 0),
(41, 37, 15, 0),
(42, 38, 120, 0),
(43, 39, 25, 0),
(44, 40, 15, 1),
(45, 42, 10, 0),
(46, 43, 45, 0),
(47, 44, 15, 0),
(48, 46, 90, 1),
(49, 47, 15, 0),
(50, 48, 20, 0);

-- --------------------------------------------------------

--
-- Table structure for table `Apprendre`
--

CREATE TABLE `Apprendre` (
  `id_eleve` int(11) NOT NULL,
  `id_cours` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Apprendre`
--

INSERT INTO `Apprendre` (`id_eleve`, `id_cours`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 19),
(2, 1),
(2, 2),
(2, 3),
(2, 19),
(3, 1),
(3, 2),
(3, 3),
(3, 19),
(4, 1),
(4, 2),
(4, 3),
(4, 19),
(5, 1),
(5, 2),
(5, 3),
(5, 19),
(6, 4),
(6, 5),
(6, 6),
(6, 20),
(7, 4),
(7, 5),
(7, 6),
(7, 20),
(8, 4),
(8, 5),
(8, 6),
(8, 20),
(9, 4),
(9, 5),
(9, 6),
(9, 20),
(10, 4),
(10, 5),
(10, 6),
(10, 20),
(11, 7),
(11, 8),
(11, 9),
(11, 19),
(12, 7),
(12, 8),
(12, 9),
(12, 19),
(13, 7),
(13, 8),
(13, 9),
(13, 19),
(14, 7),
(14, 8),
(14, 9),
(14, 19),
(15, 7),
(15, 8),
(15, 9),
(15, 19),
(16, 10),
(16, 11),
(16, 12),
(16, 20),
(17, 10),
(17, 11),
(17, 12),
(17, 20),
(18, 10),
(18, 11),
(18, 12),
(18, 20),
(19, 10),
(19, 11),
(19, 12),
(19, 20),
(20, 10),
(20, 11),
(20, 12),
(20, 20),
(21, 13),
(21, 14),
(21, 15),
(21, 19),
(22, 13),
(22, 14),
(22, 15),
(22, 19),
(23, 13),
(23, 14),
(23, 15),
(23, 19),
(24, 13),
(24, 14),
(24, 15),
(24, 19),
(25, 13),
(25, 14),
(25, 15),
(25, 19),
(26, 16),
(26, 17),
(26, 18),
(26, 20),
(27, 16),
(27, 17),
(27, 18),
(27, 20),
(28, 16),
(28, 17),
(28, 18),
(28, 20),
(29, 16),
(29, 17),
(29, 18),
(29, 20),
(30, 16),
(30, 17),
(30, 18),
(30, 20),
(31, 1),
(31, 4),
(31, 7),
(31, 10),
(32, 1),
(32, 4),
(32, 7),
(32, 10),
(33, 1),
(33, 4),
(33, 7),
(33, 10),
(34, 1),
(34, 4),
(34, 7),
(34, 10),
(35, 1),
(35, 4),
(35, 7),
(35, 10),
(36, 2),
(36, 5),
(36, 8),
(36, 11),
(37, 2),
(37, 5),
(37, 8),
(37, 11),
(38, 2),
(38, 5),
(38, 8),
(38, 11),
(39, 2),
(39, 5),
(39, 8),
(39, 11),
(40, 2),
(40, 5),
(40, 8),
(40, 11),
(41, 3),
(41, 6),
(41, 9),
(41, 12),
(42, 3),
(42, 6),
(42, 9),
(42, 12),
(43, 3),
(43, 6),
(43, 9),
(43, 12),
(44, 3),
(44, 6),
(44, 9),
(44, 12),
(45, 3),
(45, 6),
(45, 9),
(45, 12),
(46, 13),
(46, 16),
(46, 19),
(46, 20),
(47, 13),
(47, 16),
(47, 19),
(47, 20),
(48, 13),
(48, 16),
(48, 19),
(48, 20),
(49, 13),
(49, 16),
(49, 19),
(49, 20),
(50, 13),
(50, 16),
(50, 19),
(50, 20);

-- --------------------------------------------------------

--
-- Table structure for table `Cours`
--

CREATE TABLE `Cours` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `niveau` enum('1','2','3','4') DEFAULT '1',
  `id_specialite` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Cours`
--

INSERT INTO `Cours` (`id`, `nom`, `niveau`, `id_specialite`) VALUES
(1, 'Algorithmique', '1', 1),
(2, 'Programmation C', '1', 1),
(3, 'Base de données', '2', 1),
(4, 'Développement Web', '2', 1),
(5, 'Architecture Java', '3', 1),
(6, 'Sécurité Logicielle', '4', 1),
(7, 'Réseaux IP', '1', 2),
(8, 'Linux Fondations', '1', 2),
(9, 'Administration Windows', '2', 2),
(10, 'Cybersécurité', '3', 2),
(11, 'Cloud Computing', '4', 2),
(12, 'Virtualisation', '3', 2),
(13, 'Mathématiques Discrètes', '1', 3),
(14, 'Statistiques', '2', 3),
(15, 'Machine Learning', '3', 3),
(16, 'Deep Learning', '4', 3),
(17, 'Traitement du Langage', '4', 3),
(18, 'Vision par Ordinateur', '3', 3),
(19, 'Gestion de Projet', '2', NULL),
(20, 'Anglais Technique', '1', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `Cours_Date`
--

CREATE TABLE `Cours_Date` (
  `id` int(11) NOT NULL,
  `id_prof` int(11) DEFAULT NULL,
  `id_cours` int(11) NOT NULL,
  `date_cours` date DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Cours_Date`
--

INSERT INTO `Cours_Date` (`id`, `id_prof`, `id_cours`, `date_cours`) VALUES
(1, 1, 1, '2024-09-01'),
(2, 1, 1, '2024-09-08'),
(3, 1, 1, '2024-09-15'),
(4, 1, 1, '2024-09-22'),
(5, 1, 2, '2024-09-02'),
(6, 1, 2, '2024-09-09'),
(7, 2, 3, '2024-09-03'),
(8, 2, 3, '2024-09-10'),
(9, 2, 3, '2024-09-17'),
(10, 3, 4, '2024-09-04'),
(11, 3, 4, '2024-09-11'),
(12, 3, 4, '2024-09-18'),
(13, 3, 4, '2024-09-25'),
(14, 4, 5, '2024-09-05'),
(15, 4, 5, '2024-09-12'),
(16, 5, 6, '2024-09-06'),
(17, 5, 6, '2024-09-13'),
(18, 6, 7, '2024-09-07'),
(19, 6, 7, '2024-09-14'),
(20, 6, 7, '2024-09-21'),
(21, 7, 8, '2024-10-01'),
(22, 7, 8, '2024-10-08'),
(23, 7, 8, '2024-10-15'),
(24, 8, 9, '2024-10-02'),
(25, 8, 9, '2024-10-09'),
(26, 9, 10, '2024-10-03'),
(27, 9, 10, '2024-10-10'),
(28, 10, 11, '2024-10-04'),
(29, 10, 11, '2024-10-11'),
(30, 11, 12, '2024-10-05'),
(31, 11, 12, '2024-10-12'),
(32, 12, 13, '2024-10-06'),
(33, 12, 13, '2024-10-13'),
(34, 1, 14, '2024-10-07'),
(35, 1, 14, '2024-10-14'),
(36, 2, 15, '2024-11-01'),
(37, 2, 15, '2024-11-08'),
(38, 3, 16, '2024-11-02'),
(39, 3, 16, '2024-11-09'),
(40, 4, 17, '2024-11-03'),
(41, 4, 17, '2024-11-10'),
(42, 5, 18, '2024-11-04'),
(43, 5, 18, '2024-11-11'),
(44, 6, 19, '2024-11-05'),
(45, 6, 19, '2024-11-12'),
(46, 7, 20, '2024-11-06'),
(47, 7, 20, '2024-11-13'),
(48, 1, 1, '2024-11-15'),
(49, 1, 2, '2024-11-16'),
(50, 2, 3, '2024-11-17'),
(51, 3, 4, '2024-12-01'),
(52, 4, 5, '2024-12-02'),
(53, 5, 6, '2024-12-03'),
(54, 6, 7, '2024-12-04'),
(55, 7, 8, '2024-12-05'),
(56, 8, 9, '2024-12-06'),
(57, 9, 10, '2024-12-07'),
(58, 10, 11, '2024-12-08'),
(59, 11, 12, '2024-12-09'),
(60, 12, 13, '2024-12-10'),
(61, 1, 14, '2024-12-11'),
(62, 2, 15, '2024-12-12'),
(63, 3, 16, '2024-12-13'),
(64, 4, 17, '2024-12-14'),
(65, 5, 18, '2024-12-15'),
(66, 6, 19, '2024-12-16'),
(67, 7, 20, '2024-12-17'),
(68, 1, 1, '2025-01-05'),
(69, 1, 2, '2025-01-06'),
(70, 2, 3, '2025-01-07'),
(71, 3, 4, '2025-01-08'),
(72, 4, 5, '2025-01-09'),
(73, 5, 6, '2025-01-10'),
(74, 6, 7, '2025-01-11'),
(75, 7, 8, '2025-01-12'),
(76, 8, 9, '2025-01-13'),
(77, 9, 10, '2025-01-14'),
(78, 10, 11, '2025-01-15'),
(79, 11, 12, '2025-01-16'),
(80, 12, 13, '2025-01-17'),
(81, 1, 14, '2025-01-18'),
(82, 2, 15, '2025-01-19'),
(83, 3, 16, '2025-01-20'),
(84, 4, 17, '2025-01-21'),
(85, 5, 18, '2025-01-22'),
(86, 6, 19, '2025-01-23'),
(87, 7, 20, '2025-01-24'),
(88, 1, 1, '2025-01-25'),
(89, 2, 2, '2025-01-26'),
(90, 3, 3, '2025-01-27');

-- --------------------------------------------------------

--
-- Table structure for table `Dossier`
--

CREATE TABLE `Dossier` (
  `id` int(11) NOT NULL,
  `id_eleve` int(11) NOT NULL,
  `id_promotion` int(11) NOT NULL,
  `info` varchar(2550) DEFAULT NULL,
  `blame_travail` tinyint(1) DEFAULT 0,
  `blame_attitude` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Dossier`
--

INSERT INTO `Dossier` (`id`, `id_eleve`, `id_promotion`, `info`, `blame_travail`, `blame_attitude`) VALUES
(1, 1, 1, 'Bon élève', 0, 0),
(2, 2, 1, 'Difficultés en maths', 0, 0),
(3, 3, 1, 'Attitude à revoir', 0, 1),
(4, 4, 1, 'Excellent', 0, 0),
(5, 5, 2, 'Absentéisme', 1, 0),
(6, 6, 2, 'RAS', 0, 0),
(7, 7, 2, 'Très motivé', 0, 0),
(8, 8, 2, 'Bavarde souvent', 0, 1),
(9, 9, 3, 'RAS', 0, 0),
(10, 10, 3, 'Peut mieux faire', 1, 0),
(11, 11, 3, 'RAS', 0, 0),
(12, 12, 3, 'RAS', 0, 0),
(13, 13, 4, 'Bon niveau', 0, 0),
(14, 14, 4, 'RAS', 0, 0),
(15, 15, 4, 'Problèmes de concentration', 1, 1),
(16, 16, 4, 'Alerte travail', 1, 0),
(17, 17, 5, 'Excellent trimestre', 0, 0),
(18, 18, 5, 'RAS', 0, 0),
(19, 19, 5, 'En progrès', 0, 0),
(20, 20, 5, 'RAS', 0, 0),
(21, 21, 6, 'Très investi', 0, 0),
(22, 22, 6, 'RAS', 0, 0),
(23, 23, 6, 'Travail insuffisant', 1, 0),
(24, 24, 6, 'RAS', 0, 0),
(25, 25, 7, 'RAS', 0, 0),
(26, 26, 7, 'Participatif', 0, 0),
(27, 27, 7, 'Dort en cours', 0, 1),
(28, 28, 7, 'RAS', 0, 0),
(29, 29, 1, 'RAS', 0, 0),
(30, 30, 2, 'RAS', 0, 0),
(31, 31, 3, 'Manque de rigueur', 1, 0),
(32, 32, 4, 'Bonnes idées', 0, 0),
(33, 33, 5, 'RAS', 0, 0),
(34, 34, 6, 'Leader de groupe', 0, 0),
(35, 35, 7, 'RAS', 0, 0),
(36, 36, 1, 'RAS', 0, 0),
(37, 37, 2, 'RAS', 0, 0),
(38, 38, 3, 'Très bon niveau', 0, 0),
(39, 39, 4, 'RAS', 0, 0),
(40, 40, 5, 'RAS', 0, 0),
(41, 41, 6, 'A surveiller', 1, 1),
(42, 42, 7, 'RAS', 0, 0),
(43, 43, 1, 'RAS', 0, 0),
(44, 44, 2, 'RAS', 0, 0),
(45, 45, 3, 'Baisse de régime', 1, 0),
(46, 46, 4, 'RAS', 0, 0),
(47, 47, 5, 'RAS', 0, 0),
(48, 48, 6, 'Exceptionnel', 0, 0),
(49, 49, 7, 'RAS', 0, 0),
(50, 50, 1, 'RAS', 0, 0),
(51, 1, 2, 'Redoublement', 0, 0),
(52, 3, 2, 'Redoublement', 1, 1),
(53, 5, 3, 'Réorientation', 0, 0),
(54, 7, 3, 'RAS', 0, 0),
(55, 9, 4, 'Passage anticipé', 0, 0),
(56, 11, 4, 'RAS', 0, 0),
(57, 13, 5, 'RAS', 0, 0),
(58, 15, 5, 'Dernier avertissement', 1, 1),
(59, 17, 6, 'RAS', 0, 0),
(60, 19, 6, 'Changement spécialité', 0, 0),
(61, 21, 7, 'RAS', 0, 0),
(62, 23, 7, 'Alerte', 1, 0),
(63, 25, 1, 'RAS', 0, 0),
(64, 27, 2, 'Réveil demandé', 1, 1),
(65, 29, 3, 'RAS', 0, 0),
(66, 31, 4, 'RAS', 0, 0),
(67, 33, 5, 'RAS', 0, 0),
(68, 35, 6, 'RAS', 0, 0),
(69, 37, 7, 'RAS', 0, 0),
(70, 39, 1, 'RAS', 0, 0),
(71, 41, 2, 'Suivi régulier', 1, 0),
(72, 43, 3, 'RAS', 0, 0),
(73, 45, 4, 'RAS', 0, 0),
(74, 47, 5, 'RAS', 0, 0),
(75, 49, 6, 'RAS', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `Eleve`
--

CREATE TABLE `Eleve` (
  `id` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `email` varchar(50) DEFAULT NULL,
  `age` int(11) DEFAULT 18
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Eleve`
--

INSERT INTO `Eleve` (`id`, `nom`, `email`, `age`) VALUES
(1, 'Lucas Martin', 'lmartin@mail.com', 18),
(2, 'Emma Bernard', NULL, 19),
(3, 'Thomas Dubois', 'tdubois@mail.com', 20),
(4, 'Chloé Thomas', 'cthomas@mail.com', 17),
(5, 'Hugo Robert', NULL, 21),
(6, 'Camille Richard', 'crichard@mail.com', 22),
(7, 'Léo Petit', 'lpetit@mail.com', 18),
(8, 'Manon Durand', 'mdurand@mail.com', 19),
(9, 'Louis Leroy', NULL, 20),
(10, 'Jade Moreau', 'jmoreau@mail.com', 21),
(11, 'Gabriel Simon', 'gsimon@mail.com', 17),
(12, 'Léa Laurent', NULL, 18),
(13, 'Arthur Lefevre', 'alefevre@mail.com', 19),
(14, 'Juliette Michel', 'jmichel@mail.com', 20),
(15, 'Jules Garcia', NULL, 22),
(16, 'Alice David', 'adavid@mail.com', 18),
(17, 'Paul Bertrand', 'pbertrand@mail.com', 19),
(18, 'Zoé Roux', NULL, 20),
(19, 'Nathan Vincent', 'nvincent@mail.com', 21),
(20, 'Sarah Fournier', 'sfournier@mail.com', 17),
(21, 'Victor Morel', NULL, 18),
(22, 'Eva Girard', 'egirard@mail.com', 19),
(23, 'Mathis Andre', 'mandre@mail.com', 20),
(24, 'Clara Bonnet', NULL, 21),
(25, 'Antoine Dupont', 'adupont@mail.com', 22),
(26, 'Inès Lambert', 'ilambert@mail.com', 18),
(27, 'Raphaël Fontaine', NULL, 19),
(28, 'Anaïs Rousseau', 'arousseau@mail.com', 20),
(29, 'Gaspard Blanc', 'gblanc@mail.com', 17),
(30, 'Léna Guerin', NULL, 18),
(31, 'Maël Muller', 'mmuller@mail.com', 19),
(32, 'Lola Henry', 'lhenry@mail.com', 20),
(33, 'Romain Roussel', NULL, 21),
(34, 'Romane Nicolas', 'rnicolas@mail.com', 22),
(35, 'Axel Perrin', 'aperrin@mail.com', 18),
(36, 'Célia Mathieu', 'cmathieu@mail.com', 19),
(37, 'Ethan Clement', NULL, 20),
(38, 'Ambre Gauthier', 'agauthier@mail.com', 17),
(39, 'Noah Dumont', 'ndumont@mail.com', 18),
(40, 'Margaux Marchand', NULL, 19),
(41, 'Tom Lemaire', 'tlemaire@mail.com', 20),
(42, 'Lucie Denis', 'ldenis@mail.com', 21),
(43, 'Baptiste Meyer', NULL, 22),
(44, 'Marie Colin', 'mcolin@mail.com', 18),
(45, 'Clément Herman', 'cherman@mail.com', 19),
(46, 'Elisa Vidal', NULL, 20),
(47, 'Maxime Caron', 'mcaron@mail.com', 17),
(48, 'Lise Picard', 'lpicard@mail.com', 18),
(49, 'Alexandre Joly', NULL, 19),
(50, 'Julia Blanc', 'jblanc@mail.com', 20);

-- --------------------------------------------------------

--
-- Table structure for table `Enseigner`
--

CREATE TABLE `Enseigner` (
  `id_prof` int(11) NOT NULL,
  `id_cours` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Enseigner`
--

INSERT INTO `Enseigner` (`id_prof`, `id_cours`) VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 4),
(4, 5),
(5, 6),
(6, 7),
(7, 8),
(8, 9),
(9, 10),
(10, 11),
(11, 12),
(12, 13),
(1, 14),
(2, 15),
(3, 16),
(4, 17),
(5, 18),
(6, 19),
(7, 20);

-- --------------------------------------------------------

--
-- Table structure for table `Evenement`
--

CREATE TABLE `Evenement` (
  `id` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `type_evenement` varchar(50) DEFAULT NULL,
  `date_evenement` date NOT NULL,
  `lieu` varchar(50) DEFAULT NULL,
  `max_participants` int(11) NOT NULL DEFAULT 50
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Evenement`
--

INSERT INTO `Evenement` (`id`, `nom`, `type_evenement`, `date_evenement`, `lieu`, `max_participants`) VALUES
(1, 'Hackathon IA', 'Compétition', '2026-04-10', 'Amphi A', 120),
(2, 'Forum Entreprises', 'Networking', '2026-05-15', 'Hall principal', 300),
(3, 'Conférence Cybersécurité', 'Conférence', '2026-03-20', 'Amphi B', 150),
(4, 'Workshop Cloud', NULL, '2026-06-01', 'Salle TP 1', 30),
(5, 'Soirée BDE', 'Festif', '2026-04-25', 'Cafétéria', 200),
(6, 'Formation Git', 'Formation', '2026-03-30', 'Salle TP 2', 25),
(7, 'Conférence IA', 'Conférence', '2026-05-10', 'Amphi A', 120),
(8, 'Tournoi Gaming', 'Compétition', '2026-04-18', 'Salle informatique', 40),
(9, 'Atelier CV', NULL, '2026-03-28', 'Salle 101', 35),
(10, 'Meetup Dev', 'Networking', '2026-06-05', 'Amphi C', 100),
(11, 'Conférence Blockchain', 'Conférence', '2026-05-22', 'Amphi B', 150),
(12, 'Workshop DevOps', 'Formation', '2026-06-12', 'Salle TP 3', 30),
(13, 'Soirée Alumni', 'Networking', '2026-06-20', 'Hall principal', 250),
(14, 'Hackathon Web', 'Compétition', '2026-04-12', 'Salle info', 50),
(15, 'Formation SQL', 'Formation', '2026-03-27', 'Salle TP 1', 25),
(16, 'Conférence Data', NULL, '2026-05-18', 'Amphi C', 100),
(17, 'Atelier LinkedIn', 'Formation', '2026-04-02', 'Salle 102', 30),
(18, 'LAN Party', 'Festif', '2026-04-30', 'Salle info', 80),
(19, 'Pitch Startup', 'Compétition', '2026-05-25', 'Amphi A', 120),
(20, 'Forum Stage', 'Networking', '2026-06-15', 'Hall principal', 300);

-- --------------------------------------------------------

--
-- Table structure for table `Note`
--

CREATE TABLE `Note` (
  `id` int(11) NOT NULL,
  `id_dossier` int(11) NOT NULL,
  `id_prof` int(11) DEFAULT NULL,
  `id_cours` int(11) NOT NULL,
  `note` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Note`
--

INSERT INTO `Note` (`id`, `id_dossier`, `id_prof`, `id_cours`, `note`) VALUES
(1, 1, 1, 1, 14.5),
(2, 1, 1, 2, 12),
(3, 1, 2, 3, 16),
(4, 1, 6, 19, 15.5),
(5, 2, 1, 1, 9),
(6, 2, 1, 2, 10.5),
(7, 2, 2, 3, 11),
(8, 2, 6, 19, 13),
(9, 3, 1, 1, 8.5),
(10, 3, 1, 2, 7),
(11, 3, 2, 3, 10),
(12, 3, 6, 19, 9.5),
(13, 4, 1, 1, 18),
(14, 4, 1, 2, 17.5),
(15, 4, 2, 3, 19),
(16, 4, 6, 19, 16.5),
(17, 5, 1, 1, 11),
(18, 5, 1, 2, 10),
(19, 5, 2, 3, 12.5),
(20, 5, 6, 19, 14),
(21, 6, 3, 4, 15),
(22, 6, 4, 5, 14.5),
(23, 6, 5, 6, 16),
(24, 6, 7, 20, 13.5),
(25, 7, 3, 4, 17),
(26, 7, 4, 5, 16.5),
(27, 7, 5, 6, 18),
(28, 7, 7, 20, 15),
(29, 8, 3, 4, 10),
(30, 8, 4, 5, 9.5),
(31, 8, 5, 6, 11),
(32, 8, 7, 20, 12),
(33, 9, 3, 4, 13),
(34, 9, 4, 5, 14),
(35, 9, 5, 6, 12.5),
(36, 9, 7, 20, 15),
(37, 10, 3, 4, 8),
(38, 10, 4, 5, 7.5),
(39, 10, 5, 6, 9),
(40, 10, 7, 20, 11),
(41, 11, 6, 7, 14),
(42, 11, 7, 8, 13.5),
(43, 11, 8, 9, 15),
(44, 11, 6, 19, 16),
(45, 12, 6, 7, 12),
(46, 12, 7, 8, 11.5),
(47, 12, 8, 9, 14),
(48, 12, 6, 19, 13.5),
(49, 13, 6, 7, 16),
(50, 13, 7, 8, 15.5),
(51, 13, 8, 9, 17),
(52, 13, 6, 19, 18),
(53, 14, 6, 7, 13),
(54, 14, 7, 8, 14.5),
(55, 14, 8, 9, 12),
(56, 14, 6, 19, 15),
(57, 15, 6, 7, 6),
(58, 15, 7, 8, 5.5),
(59, 15, 8, 9, 7),
(60, 15, 6, 19, 9),
(61, 16, 9, 10, 10),
(62, 16, 10, 11, 9.5),
(63, 16, 11, 12, 11),
(64, 16, 7, 20, 12.5),
(65, 17, 9, 10, 18),
(66, 17, 10, 11, 17.5),
(67, 17, 11, 12, 19),
(68, 17, 7, 20, 18.5),
(69, 18, 9, 10, 14),
(70, 18, 10, 11, 15),
(71, 18, 11, 12, 13.5),
(72, 18, 7, 20, 14.5),
(73, 19, 9, 10, 12),
(74, 19, 10, 11, 13.5),
(75, 19, 11, 12, 14),
(76, 19, 7, 20, 15),
(77, 20, 9, 10, 13),
(78, 20, 10, 11, 12.5),
(79, 20, 11, 12, 14.5),
(80, 20, 7, 20, 16),
(81, 21, 12, 13, 16),
(82, 21, 1, 14, 15.5),
(83, 21, 2, 15, 17),
(84, 21, 6, 19, 18),
(85, 22, 12, 13, 14),
(86, 22, 1, 14, 13.5),
(87, 22, 2, 15, 15),
(88, 22, 6, 19, 16),
(89, 23, 12, 13, 7),
(90, 23, 1, 14, 6.5),
(91, 23, 2, 15, 8),
(92, 23, 6, 19, 9.5),
(93, 24, 12, 13, 13),
(94, 24, 1, 14, 14.5),
(95, 24, 2, 15, 12),
(96, 24, 6, 19, 15),
(97, 25, 12, 13, 12),
(98, 25, 1, 14, 11.5),
(99, 25, 2, 15, 13),
(100, 25, 6, 19, 14.5),
(101, 26, 3, 16, 15),
(102, 26, 4, 17, 14.5),
(103, 26, 5, 18, 16),
(104, 26, 7, 20, 17),
(105, 27, 3, 16, 8),
(106, 27, 4, 17, 7.5),
(107, 27, 5, 18, 9),
(108, 27, 7, 20, 10.5),
(109, 28, 3, 16, 13),
(110, 28, 4, 17, 14),
(111, 28, 5, 18, 12.5),
(112, 28, 7, 20, 15),
(113, 29, 3, 16, 14),
(114, 29, 4, 17, 13.5),
(115, 29, 5, 18, 15),
(116, 29, 7, 20, 16),
(117, 30, 3, 16, 11),
(118, 30, 4, 17, 10.5),
(119, 30, 5, 18, 12),
(120, 30, 7, 20, 13.5),
(121, 31, 1, 1, 10),
(122, 31, 3, 4, 9.5),
(123, 31, 6, 7, 11),
(124, 31, 9, 10, 12.5),
(125, 32, 1, 1, 15),
(126, 32, 3, 4, 14.5),
(127, 32, 6, 7, 16),
(128, 32, 9, 10, 17),
(129, 33, 1, 1, 12),
(130, 33, 3, 4, 13),
(131, 33, 6, 7, 14.5),
(132, 33, 9, 10, 15),
(133, 34, 1, 1, 16),
(134, 34, 3, 4, 15.5),
(135, 34, 6, 7, 17),
(136, 34, 9, 10, 18.5),
(137, 35, 1, 1, 13),
(138, 35, 3, 4, 12.5),
(139, 35, 6, 7, 14),
(140, 35, 9, 10, 15),
(141, 36, 1, 2, 14),
(142, 36, 4, 5, 13.5),
(143, 36, 7, 8, 15),
(144, 36, 10, 11, 16),
(145, 37, 1, 2, 12),
(146, 37, 4, 5, 11.5),
(147, 37, 7, 8, 13),
(148, 37, 10, 11, 14.5),
(149, 38, 1, 2, 18),
(150, 38, 4, 5, 17.5),
(151, 38, 7, 8, 19),
(152, 38, 10, 11, 18.5),
(153, 39, 1, 2, 13),
(154, 39, 4, 5, 14),
(155, 39, 7, 8, 12.5),
(156, 39, 10, 11, 15),
(157, 40, 1, 2, 14),
(158, 40, 4, 5, 13.5),
(159, 40, 7, 8, 15),
(160, 40, 10, 11, 16),
(161, 41, 2, 3, 6),
(162, 41, 5, 6, 5.5),
(163, 41, 8, 9, 7),
(164, 41, 11, 12, 8.5),
(165, 42, 2, 3, 14),
(166, 42, 5, 6, 13.5),
(167, 42, 8, 9, 15),
(168, 42, 11, 12, 16),
(169, 43, 2, 3, 15),
(170, 43, 5, 6, 14.5),
(171, 43, 8, 9, 16),
(172, 43, 11, 12, 17),
(173, 44, 2, 3, 13),
(174, 44, 5, 6, 12.5),
(175, 44, 8, 9, 14),
(176, 44, 11, 12, 15),
(177, 45, 2, 3, 9),
(178, 45, 5, 6, 8.5),
(179, 45, 8, 9, 10),
(180, 45, 11, 12, 11.5),
(181, 46, 12, 13, 12),
(182, 46, 3, 16, 11.5),
(183, 46, 6, 19, 13),
(184, 46, 7, 20, 14.5),
(185, 47, 12, 13, 14),
(186, 47, 3, 16, 13.5),
(187, 47, 6, 19, 15),
(188, 47, 7, 20, 16),
(189, 48, 12, 13, 19),
(190, 48, 3, 16, 18.5),
(191, 48, 6, 19, 20),
(192, 48, 7, 20, 19.5),
(193, 49, 12, 13, 13),
(194, 49, 3, 16, 14),
(195, 49, 6, 19, 12.5),
(196, 49, 7, 20, 15),
(197, 50, 12, 13, 15),
(198, 50, 3, 16, 14.5),
(199, 50, 6, 19, 16),
(200, 50, 7, 20, 17),
(201, 51, 1, 1, 15),
(202, 51, 1, 2, 14),
(203, 51, 2, 3, 16.5),
(204, 51, 6, 19, 17),
(205, 52, 1, 1, 8),
(206, 52, 1, 2, 7.5),
(207, 52, 2, 3, 9),
(208, 52, 6, 19, 10.5),
(209, 53, 1, 1, 11),
(210, 53, 1, 2, 10.5),
(211, 53, 2, 3, 12),
(212, 53, 6, 19, 13.5),
(213, 54, 3, 4, 14),
(214, 54, 4, 5, 13.5),
(215, 54, 5, 6, 15),
(216, 54, 7, 20, 16),
(217, 55, 3, 4, 18),
(218, 55, 4, 5, 17.5),
(219, 55, 5, 6, 19),
(220, 55, 7, 20, 18.5),
(221, 56, 6, 7, 12),
(222, 56, 7, 8, 11.5),
(223, 56, 8, 9, 13),
(224, 56, 6, 19, 14.5),
(225, 57, 6, 7, 15),
(226, 57, 7, 8, 14.5),
(227, 57, 8, 9, 16),
(228, 57, 6, 19, 17),
(229, 58, 9, 10, 7),
(230, 58, 10, 11, 6.5),
(231, 58, 11, 12, 8),
(232, 58, 7, 20, 9.5),
(233, 59, 9, 10, 16),
(234, 59, 10, 11, 15.5),
(235, 59, 11, 12, 17),
(236, 59, 7, 20, 18),
(237, 60, 12, 13, 14),
(238, 60, 1, 14, 13.5),
(239, 60, 2, 15, 15),
(240, 60, 6, 19, 16),
(241, 61, 12, 13, 13),
(242, 61, 1, 14, 12.5),
(243, 61, 2, 15, 14),
(244, 61, 6, 19, 15),
(245, 62, 3, 16, 9),
(246, 62, 4, 17, 8.5),
(247, 62, 5, 18, 10),
(248, 62, 7, 20, 11.5),
(249, 63, 3, 16, 12),
(250, 63, 4, 17, 11.5),
(251, 63, 5, 18, 13),
(252, 63, 7, 20, 14.5),
(253, 64, 1, 1, 6),
(254, 64, 3, 4, 5.5),
(255, 64, 6, 7, 7),
(256, 64, 9, 10, 8.5),
(257, 65, 1, 1, 14),
(258, 65, 3, 4, 13.5),
(259, 65, 6, 7, 15),
(260, 65, 9, 10, 16),
(261, 66, 1, 2, 15),
(262, 66, 4, 5, 14.5),
(263, 66, 7, 8, 16),
(264, 66, 10, 11, 17),
(265, 67, 1, 2, 13),
(266, 67, 4, 5, 12.5),
(267, 67, 7, 8, 14),
(268, 67, 10, 11, 15),
(269, 68, 2, 3, 12),
(270, 68, 5, 6, 11.5),
(271, 68, 8, 9, 13),
(272, 68, 11, 12, 14.5),
(273, 69, 2, 3, 16),
(274, 69, 5, 6, 15.5),
(275, 69, 8, 9, 17),
(276, 69, 11, 12, 18),
(277, 70, 12, 13, 14),
(278, 70, 3, 16, 13.5),
(279, 70, 6, 19, 15),
(280, 70, 7, 20, 16),
(281, 71, 12, 13, 10),
(282, 71, 3, 16, 9.5),
(283, 71, 6, 19, 11),
(284, 71, 7, 20, 12.5),
(285, 72, 1, 1, 15),
(286, 72, 1, 2, 14.5),
(287, 72, 2, 3, 16),
(288, 72, 6, 19, 17),
(289, 73, 3, 4, 13),
(290, 73, 4, 5, 12.5),
(291, 73, 5, 6, 14),
(292, 73, 7, 20, 15),
(293, 74, 6, 7, 14),
(294, 74, 7, 8, 13.5),
(295, 74, 8, 9, 15),
(296, 74, 6, 19, 16),
(297, 75, 9, 10, 12),
(298, 75, 10, 11, 11.5),
(299, 75, 11, 12, 13),
(300, 75, 7, 20, 14.5);

-- --------------------------------------------------------

--
-- Table structure for table `Organiser`
--

CREATE TABLE `Organiser` (
  `id_partenaire` int(11) DEFAULT NULL,
  `id_evenement` int(11) NOT NULL,
  `budget` float(8,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Organiser`
--

INSERT INTO `Organiser` (`id_partenaire`, `id_evenement`, `budget`) VALUES
(1, 1, 5000.00),
(2, 1, 3000.00),
(3, 1, 0.00),
(2, 2, 8000.00),
(6, 2, 12000.00),
(4, 3, 7000.00),
(1, 3, 2000.00),
(8, 3, 0.00),
(5, 4, 1500.00),
(6, 5, 9000.00),
(7, 5, 0.00),
(7, 6, 2000.00),
(8, 7, 6000.00),
(1, 7, 3000.00),
(9, 8, 2500.00),
(10, 9, 1000.00),
(2, 9, 0.00),
(1, 10, 4000.00),
(2, 10, 2000.00),
(3, 10, 1500.00),
(3, 11, 5000.00),
(4, 12, 3000.00),
(5, 12, 1000.00),
(5, 13, 7000.00),
(6, 14, 2000.00),
(7, 14, 0.00),
(8, 15, 3500.00),
(9, 16, 1500.00),
(10, 17, 4000.00),
(1, 18, 6000.00),
(2, 19, 8000.00),
(3, 20, 5000.00);

-- --------------------------------------------------------

--
-- Table structure for table `Partenaire`
--

CREATE TABLE `Partenaire` (
  `id` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `domaine` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Partenaire`
--

INSERT INTO `Partenaire` (`id`, `nom`, `domaine`) VALUES
(1, 'Capgemini', 'Informatique'),
(2, 'Sopra Steria', 'Informatique'),
(3, 'Orange', 'Télécom'),
(4, 'Thales', 'Défense'),
(5, 'Dassault Systèmes', 'Logiciel'),
(6, 'BNP Paribas', 'Banque'),
(7, 'Société Générale', 'Banque'),
(8, 'OVHcloud', 'Cloud'),
(9, 'Atos', 'Informatique'),
(10, 'Ubisoft', 'Jeu vidéo');

-- --------------------------------------------------------

--
-- Table structure for table `Participer`
--

CREATE TABLE `Participer` (
  `id_eleve` int(11) DEFAULT NULL,
  `id_evenement` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Participer`
--

INSERT INTO `Participer` (`id_eleve`, `id_evenement`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 2),
(7, 2),
(8, 2),
(9, 2),
(10, 2),
(11, 3),
(12, 3),
(13, 3),
(14, 3),
(15, 3),
(16, 4),
(17, 4),
(18, 4),
(19, 4),
(20, 4),
(21, 5),
(22, 5),
(23, 5),
(24, 5),
(25, 5),
(26, 6),
(27, 6),
(28, 6),
(29, 6),
(30, 6),
(31, 7),
(32, 7),
(33, 7),
(34, 7),
(35, 7),
(36, 8),
(37, 8),
(38, 8),
(39, 8),
(40, 8),
(41, 9),
(42, 9),
(43, 9),
(44, 9),
(45, 9),
(46, 10),
(47, 10),
(48, 10),
(49, 10),
(50, 10),
(1, 2),
(2, 3),
(3, 4),
(4, 5),
(5, 6),
(6, 7),
(7, 8),
(8, 9),
(9, 10),
(10, 11),
(11, 12),
(12, 13),
(13, 14),
(14, 15),
(15, 16),
(16, 17),
(17, 18),
(18, 19),
(19, 20),
(20, 1),
(21, 2),
(22, 3),
(23, 4),
(24, 5),
(25, 6),
(26, 7),
(27, 8),
(28, 9),
(29, 10),
(30, 11),
(31, 12),
(32, 13),
(33, 14),
(34, 15),
(35, 16),
(36, 17),
(37, 18),
(38, 19),
(39, 20),
(40, 1),
(41, 2),
(42, 3),
(43, 4),
(44, 5),
(45, 6),
(46, 7),
(47, 8),
(48, 9),
(49, 10),
(50, 11),
(1, 3),
(2, 4),
(3, 5),
(4, 6),
(5, 7),
(6, 8),
(7, 9),
(8, 10),
(9, 11),
(10, 12),
(11, 13),
(12, 14),
(13, 15),
(14, 16),
(15, 17),
(16, 18),
(17, 19),
(18, 20),
(19, 1),
(20, 2),
(21, 3),
(22, 4),
(23, 5),
(24, 6),
(25, 7),
(26, 8),
(27, 9),
(28, 10),
(29, 11),
(30, 12),
(31, 13),
(32, 14),
(33, 15),
(34, 16),
(35, 17),
(36, 18),
(37, 19),
(38, 20),
(39, 1),
(40, 2),
(41, 3),
(42, 4),
(43, 5),
(44, 6),
(45, 7),
(46, 8),
(47, 9),
(48, 10),
(49, 11),
(50, 12),
(1, 4),
(2, 5),
(3, 6),
(4, 7),
(5, 8),
(6, 9),
(7, 10),
(8, 11),
(9, 12),
(10, 13),
(11, 14),
(12, 15),
(13, 16),
(14, 17),
(15, 18),
(16, 19),
(17, 20),
(18, 1),
(19, 2),
(20, 3),
(21, 4),
(22, 5),
(23, 6),
(24, 7),
(25, 8),
(26, 9),
(27, 10),
(28, 11),
(29, 12),
(30, 13),
(31, 14),
(32, 15),
(33, 16),
(34, 17),
(35, 18),
(36, 19),
(37, 20),
(38, 1),
(39, 2),
(40, 3),
(41, 4),
(42, 5),
(43, 6),
(44, 7),
(45, 8),
(46, 9),
(47, 10),
(48, 11),
(49, 12),
(50, 13),
(1, 5),
(2, 6),
(3, 7),
(4, 8),
(5, 9),
(6, 10),
(7, 11),
(8, 12),
(9, 13),
(10, 14),
(11, 15),
(12, 16),
(13, 17),
(14, 18),
(15, 19),
(16, 20),
(17, 1),
(18, 2),
(19, 3),
(20, 4),
(21, 5),
(22, 6),
(23, 7),
(24, 8),
(25, 9),
(26, 10),
(27, 11),
(28, 12),
(29, 13),
(30, 14),
(31, 15),
(32, 16),
(33, 17),
(34, 18),
(35, 19),
(36, 20),
(37, 1),
(38, 2),
(39, 3),
(40, 4),
(41, 5),
(42, 6),
(43, 7),
(44, 8),
(45, 9),
(46, 10),
(47, 11),
(48, 12),
(49, 13),
(50, 14);

-- --------------------------------------------------------

--
-- Table structure for table `Prof`
--

CREATE TABLE `Prof` (
  `id` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `email` varchar(50) DEFAULT NULL,
  `age` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Prof`
--

INSERT INTO `Prof` (`id`, `nom`, `email`, `age`) VALUES
(1, 'Alain Turing', 'aturing@ecole.fr', 45),
(2, 'Grace Hopper', 'ghopper@ecole.fr', 55),
(3, 'Ada Lovelace', NULL, 32),
(4, 'Linus Torvalds', 'linus.t@ecole.fr', 50),
(5, 'Margaret Hamilton', 'mhamilton@ecole.fr', 48),
(6, 'Tim Berners-Lee', NULL, 41),
(7, 'Bjarne Stroustrup', 'bjarne@ecole.fr', 52),
(8, 'James Gosling', 'jgosling@ecole.fr', 47),
(9, 'Guido van Rossum', NULL, 39),
(10, 'Ken Thompson', 'kthompson@ecole.fr', 54),
(11, 'Dennis Ritchie', 'dritchie@ecole.fr', 29),
(12, 'Donald Knuth', NULL, 35);

-- --------------------------------------------------------

--
-- Table structure for table `Promotion`
--

CREATE TABLE `Promotion` (
  `id` int(11) NOT NULL,
  `annee` year(4) DEFAULT year(curdate()),
  `id_specialite` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Promotion`
--

INSERT INTO `Promotion` (`id`, `annee`, `id_specialite`) VALUES
(1, '2023', 1),
(2, '2024', 1),
(3, '2025', 1),
(4, '2024', 2),
(5, '2025', 2),
(6, '2024', 3),
(7, '2025', 3);

-- --------------------------------------------------------

--
-- Table structure for table `Specialite`
--

CREATE TABLE `Specialite` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Specialite`
--

INSERT INTO `Specialite` (`id`, `nom`) VALUES
(1, 'Développement Logiciel'),
(2, 'Administration Systèmes et Réseaux'),
(3, 'Intelligence Artificielle');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Absence`
--
ALTER TABLE `Absence`
  ADD KEY `fk_Cours_Date_Absence` (`id_cours_date`),
  ADD KEY `fk_Dossier_Absence` (`id_dossier`);

--
-- Indexes for table `Apprendre`
--
ALTER TABLE `Apprendre`
  ADD KEY `fk_Eleve_Apprendre` (`id_eleve`),
  ADD KEY `fk_Cours_Apprendre` (`id_cours`);

--
-- Indexes for table `Cours`
--
ALTER TABLE `Cours`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_Specialite_Cours` (`id_specialite`);

--
-- Indexes for table `Cours_Date`
--
ALTER TABLE `Cours_Date`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_Prof_Cours_Date` (`id_prof`),
  ADD KEY `fk_Cours_Cours_Date` (`id_cours`);

--
-- Indexes for table `Dossier`
--
ALTER TABLE `Dossier`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_Eleve_Dossier` (`id_eleve`),
  ADD KEY `fk_Promotion_Dossier` (`id_promotion`);

--
-- Indexes for table `Eleve`
--
ALTER TABLE `Eleve`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Enseigner`
--
ALTER TABLE `Enseigner`
  ADD KEY `fk_Prof_Enseigner` (`id_prof`),
  ADD KEY `fk_Cours_Enseigner` (`id_cours`);

--
-- Indexes for table `Evenement`
--
ALTER TABLE `Evenement`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Note`
--
ALTER TABLE `Note`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_Dossier_Note` (`id_dossier`),
  ADD KEY `fk_Prof_Note` (`id_prof`),
  ADD KEY `fk_Cours_Note` (`id_cours`);

--
-- Indexes for table `Organiser`
--
ALTER TABLE `Organiser`
  ADD KEY `fk_Partenaire_Organiser` (`id_partenaire`),
  ADD KEY `fk_Evenement_Organiser` (`id_evenement`);

--
-- Indexes for table `Partenaire`
--
ALTER TABLE `Partenaire`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Participer`
--
ALTER TABLE `Participer`
  ADD KEY `fk_Eleve_Participer` (`id_eleve`),
  ADD KEY `fk_Evenement_Participer` (`id_evenement`);

--
-- Indexes for table `Prof`
--
ALTER TABLE `Prof`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Promotion`
--
ALTER TABLE `Promotion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_Specialite_Promotion` (`id_specialite`);

--
-- Indexes for table `Specialite`
--
ALTER TABLE `Specialite`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Cours`
--
ALTER TABLE `Cours`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `Cours_Date`
--
ALTER TABLE `Cours_Date`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `Dossier`
--
ALTER TABLE `Dossier`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `Eleve`
--
ALTER TABLE `Eleve`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `Evenement`
--
ALTER TABLE `Evenement`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `Note`
--
ALTER TABLE `Note`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=301;

--
-- AUTO_INCREMENT for table `Partenaire`
--
ALTER TABLE `Partenaire`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `Prof`
--
ALTER TABLE `Prof`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `Promotion`
--
ALTER TABLE `Promotion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `Specialite`
--
ALTER TABLE `Specialite`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Absence`
--
ALTER TABLE `Absence`
  ADD CONSTRAINT `fk_Cours_Date_Absence` FOREIGN KEY (`id_cours_date`) REFERENCES `Cours_Date` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_Dossier_Absence` FOREIGN KEY (`id_dossier`) REFERENCES `Dossier` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `Apprendre`
--
ALTER TABLE `Apprendre`
  ADD CONSTRAINT `fk_Cours_Apprendre` FOREIGN KEY (`id_cours`) REFERENCES `Cours` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_Eleve_Apprendre` FOREIGN KEY (`id_eleve`) REFERENCES `Eleve` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `Cours`
--
ALTER TABLE `Cours`
  ADD CONSTRAINT `fk_Specialite_Cours` FOREIGN KEY (`id_specialite`) REFERENCES `Specialite` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `Cours_Date`
--
ALTER TABLE `Cours_Date`
  ADD CONSTRAINT `fk_Cours_Cours_Date` FOREIGN KEY (`id_cours`) REFERENCES `Cours` (`id`) ON DELETE NO ACTION,
  ADD CONSTRAINT `fk_Prof_Cours_Date` FOREIGN KEY (`id_prof`) REFERENCES `Prof` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `Dossier`
--
ALTER TABLE `Dossier`
  ADD CONSTRAINT `fk_Eleve_Dossier` FOREIGN KEY (`id_eleve`) REFERENCES `Eleve` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_Promotion_Dossier` FOREIGN KEY (`id_promotion`) REFERENCES `Promotion` (`id`) ON DELETE NO ACTION;

--
-- Constraints for table `Enseigner`
--
ALTER TABLE `Enseigner`
  ADD CONSTRAINT `fk_Cours_Enseigner` FOREIGN KEY (`id_cours`) REFERENCES `Cours` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_Prof_Enseigner` FOREIGN KEY (`id_prof`) REFERENCES `Prof` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `Note`
--
ALTER TABLE `Note`
  ADD CONSTRAINT `fk_Cours_Note` FOREIGN KEY (`id_cours`) REFERENCES `Cours` (`id`) ON DELETE NO ACTION,
  ADD CONSTRAINT `fk_Dossier_Note` FOREIGN KEY (`id_dossier`) REFERENCES `Dossier` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_Prof_Note` FOREIGN KEY (`id_prof`) REFERENCES `Prof` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `Organiser`
--
ALTER TABLE `Organiser`
  ADD CONSTRAINT `fk_Evenement_Organiser` FOREIGN KEY (`id_evenement`) REFERENCES `Evenement` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_Partenaire_Organiser` FOREIGN KEY (`id_partenaire`) REFERENCES `Partenaire` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `Participer`
--
ALTER TABLE `Participer`
  ADD CONSTRAINT `fk_Eleve_Participer` FOREIGN KEY (`id_eleve`) REFERENCES `Eleve` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_Evenement_Participer` FOREIGN KEY (`id_evenement`) REFERENCES `Evenement` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `Promotion`
--
ALTER TABLE `Promotion`
  ADD CONSTRAINT `fk_Specialite_Promotion` FOREIGN KEY (`id_specialite`) REFERENCES `Specialite` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
