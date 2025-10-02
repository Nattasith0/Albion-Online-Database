-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 02, 2025 at 09:35 AM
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
-- Database: `albiondb`
--

-- --------------------------------------------------------

--
-- Table structure for table `characteritem`
--

CREATE TABLE `characteritem` (
  `CharacterItemID` int(11) NOT NULL,
  `CharacterID` int(11) NOT NULL,
  `ItemID` int(11) NOT NULL,
  `SlotTypeID` int(11) DEFAULT NULL,
  `Equipped` tinyint(1) NOT NULL DEFAULT 0,
  `Quantity` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `characteritem`
--

INSERT INTO `characteritem` (`CharacterItemID`, `CharacterID`, `ItemID`, `SlotTypeID`, `Equipped`, `Quantity`) VALUES
(1, 1, 1, 1, 1, 1),
(2, 1, 5, 2, 1, 1),
(3, 2, 2, 2, 1, 1),
(4, 2, 6, 3, 1, 1),
(5, 3, 3, 1, 1, 1),
(6, 4, 4, 1, 1, 1),
(7, 4, 7, 4, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `characterquest`
--

CREATE TABLE `characterquest` (
  `CharacterID` int(11) NOT NULL,
  `QuestID` int(11) NOT NULL,
  `Status` enum('IN_PROGRESS','DONE','FAILED') NOT NULL DEFAULT 'IN_PROGRESS',
  `CompletedAt` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `characterquest`
--

INSERT INTO `characterquest` (`CharacterID`, `QuestID`, `Status`, `CompletedAt`) VALUES
(1, 1, 'DONE', NULL),
(1, 2, 'DONE', NULL),
(1, 3, 'IN_PROGRESS', NULL),
(2, 1, 'DONE', NULL),
(2, 2, 'IN_PROGRESS', NULL),
(3, 1, 'IN_PROGRESS', NULL),
(4, 1, 'DONE', NULL),
(4, 4, 'IN_PROGRESS', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `characterskill`
--

CREATE TABLE `characterskill` (
  `CharacterID` int(11) NOT NULL,
  `SkillID` int(11) NOT NULL,
  `LearnedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `characterskill`
--

INSERT INTO `characterskill` (`CharacterID`, `SkillID`, `LearnedAt`) VALUES
(1, 1, '2025-10-02 06:19:01'),
(1, 6, '2025-10-02 06:19:01'),
(2, 1, '2025-10-02 06:19:01'),
(2, 2, '2025-10-02 06:19:01'),
(3, 3, '2025-10-02 06:19:01'),
(3, 4, '2025-10-02 06:19:01'),
(4, 5, '2025-10-02 06:19:01'),
(4, 8, '2025-10-02 06:19:01');

-- --------------------------------------------------------

--
-- Table structure for table `charactertbl`
--

CREATE TABLE `charactertbl` (
  `CharacterID` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Level` int(11) NOT NULL DEFAULT 1,
  `Exp` int(11) NOT NULL DEFAULT 0,
  `PlayerID` int(11) NOT NULL,
  `ClassID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `charactertbl`
--

INSERT INTO `charactertbl` (`CharacterID`, `Name`, `Level`, `Exp`, `PlayerID`, `ClassID`) VALUES
(1, 'Arthur', 12, 5000, 1, 1),
(2, 'Luna', 8, 2000, 2, 2),
(3, 'Shade', 6, 1200, 3, 3),
(4, 'Seraph', 9, 2800, 4, 4),
(5, 'GNNM', 10, 0, 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `class`
--

CREATE TABLE `class` (
  `ClassID` int(11) NOT NULL,
  `ClassName` varchar(50) NOT NULL,
  `AscendantType` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `class`
--

INSERT INTO `class` (`ClassID`, `ClassName`, `AscendantType`) VALUES
(1, 'Warrior', 'Tank'),
(2, 'Mage', 'DPS'),
(3, 'Rogue', 'Assassin'),
(4, 'Cleric', 'Support');

-- --------------------------------------------------------

--
-- Table structure for table `item`
--

CREATE TABLE `item` (
  `ItemID` int(11) NOT NULL,
  `ItemName` varchar(100) NOT NULL,
  `Type` enum('Weapon','Armor','Accessory') NOT NULL,
  `Rarity` enum('Common','Rare','Epic','Legendary') DEFAULT 'Common'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `item`
--

INSERT INTO `item` (`ItemID`, `ItemName`, `Type`, `Rarity`) VALUES
(1, 'Sword of Dawn', 'Weapon', 'Rare'),
(2, 'Mystic Robe', 'Armor', 'Epic'),
(3, 'Shadow Dagger', 'Weapon', 'Epic'),
(4, 'Cleric Staff', 'Weapon', 'Rare'),
(5, 'Steel Shield', 'Armor', 'Common'),
(6, 'Boots of Speed', 'Accessory', 'Rare'),
(7, 'Amulet of Power', 'Accessory', 'Epic');

-- --------------------------------------------------------

--
-- Table structure for table `itemtypeslot`
--

CREATE TABLE `itemtypeslot` (
  `ItemType` enum('Weapon','Armor','Accessory') NOT NULL,
  `SlotTypeID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `itemtypeslot`
--

INSERT INTO `itemtypeslot` (`ItemType`, `SlotTypeID`) VALUES
('Weapon', 1),
('Armor', 2),
('Accessory', 3),
('Accessory', 4);

-- --------------------------------------------------------

--
-- Table structure for table `league`
--

CREATE TABLE `league` (
  `LeagueID` int(11) NOT NULL,
  `LeagueName` varchar(50) NOT NULL,
  `StartDate` date DEFAULT NULL,
  `EndDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `league`
--

INSERT INTO `league` (`LeagueID`, `LeagueName`, `StartDate`, `EndDate`) VALUES
(1, 'Knights', '2025-01-01', '2025-06-30'),
(2, 'Mages Guild', '2025-02-01', '2025-07-31');

-- --------------------------------------------------------

--
-- Table structure for table `leaguemembership`
--

CREATE TABLE `leaguemembership` (
  `CharacterID` int(11) NOT NULL,
  `LeagueID` int(11) NOT NULL,
  `JoinedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `leaguemembership`
--

INSERT INTO `leaguemembership` (`CharacterID`, `LeagueID`, `JoinedAt`) VALUES
(1, 1, '2025-10-02 06:19:01'),
(2, 2, '2025-10-02 06:19:01'),
(3, 1, '2025-10-02 06:19:01'),
(4, 2, '2025-10-02 06:19:01');

-- --------------------------------------------------------

--
-- Table structure for table `player`
--

CREATE TABLE `player` (
  `PlayerID` int(11) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `JoinDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `player`
--

INSERT INTO `player` (`PlayerID`, `Username`, `Email`, `JoinDate`) VALUES
(1, 'Hero01', 'hero01@mail.com', '2025-01-01'),
(2, 'Mage02', 'mage02@mail.com', '2025-01-05'),
(3, 'Tank03', 'tank03@mail.com', '2025-01-10'),
(4, 'Rogue04', 'rogue04@mail.com', '2025-01-15');

-- --------------------------------------------------------

--
-- Table structure for table `quest`
--

CREATE TABLE `quest` (
  `QuestID` int(11) NOT NULL,
  `QuestName` varchar(100) NOT NULL,
  `Act` int(11) NOT NULL,
  `Reward` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quest`
--

INSERT INTO `quest` (`QuestID`, `QuestName`, `Act`, `Reward`) VALUES
(1, 'First Blood', 1, '100 Gold'),
(2, 'Goblin Hunt', 1, '200 Gold'),
(3, 'Dragon Slayer', 2, 'Epic Sword'),
(4, 'Ancient Ritual', 2, 'Mystic Robe'),
(5, 'Final Battle', 3, 'Legendary Relic');

-- --------------------------------------------------------

--
-- Table structure for table `skill`
--

CREATE TABLE `skill` (
  `SkillID` int(11) NOT NULL,
  `SkillName` varchar(50) NOT NULL,
  `Type` enum('Passive','Active') NOT NULL,
  `RequiredLevel` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `skill`
--

INSERT INTO `skill` (`SkillID`, `SkillName`, `Type`, `RequiredLevel`) VALUES
(1, 'Fireball', 'Active', 3),
(2, 'Ice Shield', 'Active', 4),
(3, 'Stealth', 'Active', 5),
(4, 'Backstab', 'Active', 6),
(5, 'Heal', 'Active', 2),
(6, 'Shield Block', 'Passive', 2),
(7, 'Critical Strike', 'Passive', 4),
(8, 'Mana Surge', 'Passive', 3);

-- --------------------------------------------------------

--
-- Table structure for table `slottype`
--

CREATE TABLE `slottype` (
  `SlotTypeID` int(11) NOT NULL,
  `SlotName` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `slottype`
--

INSERT INTO `slottype` (`SlotTypeID`, `SlotName`) VALUES
(4, 'Accessory'),
(2, 'Armor'),
(3, 'Boots'),
(1, 'Weapon');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `characteritem`
--
ALTER TABLE `characteritem`
  ADD PRIMARY KEY (`CharacterItemID`),
  ADD UNIQUE KEY `uq_char_slot_one` (`CharacterID`,`SlotTypeID`,`Equipped`),
  ADD KEY `ix_charitem_char` (`CharacterID`),
  ADD KEY `ix_charitem_item` (`ItemID`),
  ADD KEY `ix_charitem_slot` (`SlotTypeID`),
  ADD KEY `ix_charitem_eq` (`Equipped`);

--
-- Indexes for table `characterquest`
--
ALTER TABLE `characterquest`
  ADD PRIMARY KEY (`CharacterID`,`QuestID`),
  ADD KEY `fk_charquest_quest` (`QuestID`),
  ADD KEY `ix_charquest_char` (`CharacterID`),
  ADD KEY `ix_charquest_status` (`Status`);

--
-- Indexes for table `characterskill`
--
ALTER TABLE `characterskill`
  ADD PRIMARY KEY (`CharacterID`,`SkillID`),
  ADD KEY `ix_charskill_char` (`CharacterID`),
  ADD KEY `ix_charskill_skill` (`SkillID`);

--
-- Indexes for table `charactertbl`
--
ALTER TABLE `charactertbl`
  ADD PRIMARY KEY (`CharacterID`),
  ADD KEY `ix_character_player` (`PlayerID`),
  ADD KEY `ix_character_class` (`ClassID`);

--
-- Indexes for table `class`
--
ALTER TABLE `class`
  ADD PRIMARY KEY (`ClassID`);

--
-- Indexes for table `item`
--
ALTER TABLE `item`
  ADD PRIMARY KEY (`ItemID`);

--
-- Indexes for table `itemtypeslot`
--
ALTER TABLE `itemtypeslot`
  ADD PRIMARY KEY (`ItemType`,`SlotTypeID`),
  ADD KEY `fk_itemtypeslot_slottype` (`SlotTypeID`),
  ADD KEY `ix_itemtypeslot_itemtype` (`ItemType`);

--
-- Indexes for table `league`
--
ALTER TABLE `league`
  ADD PRIMARY KEY (`LeagueID`);

--
-- Indexes for table `leaguemembership`
--
ALTER TABLE `leaguemembership`
  ADD PRIMARY KEY (`CharacterID`),
  ADD KEY `fk_leaguemember_league` (`LeagueID`);

--
-- Indexes for table `player`
--
ALTER TABLE `player`
  ADD PRIMARY KEY (`PlayerID`),
  ADD UNIQUE KEY `Username` (`Username`);

--
-- Indexes for table `quest`
--
ALTER TABLE `quest`
  ADD PRIMARY KEY (`QuestID`);

--
-- Indexes for table `skill`
--
ALTER TABLE `skill`
  ADD PRIMARY KEY (`SkillID`);

--
-- Indexes for table `slottype`
--
ALTER TABLE `slottype`
  ADD PRIMARY KEY (`SlotTypeID`),
  ADD UNIQUE KEY `SlotName` (`SlotName`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `characteritem`
--
ALTER TABLE `characteritem`
  MODIFY `CharacterItemID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `charactertbl`
--
ALTER TABLE `charactertbl`
  MODIFY `CharacterID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `class`
--
ALTER TABLE `class`
  MODIFY `ClassID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `item`
--
ALTER TABLE `item`
  MODIFY `ItemID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `league`
--
ALTER TABLE `league`
  MODIFY `LeagueID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `player`
--
ALTER TABLE `player`
  MODIFY `PlayerID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `quest`
--
ALTER TABLE `quest`
  MODIFY `QuestID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `skill`
--
ALTER TABLE `skill`
  MODIFY `SkillID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `slottype`
--
ALTER TABLE `slottype`
  MODIFY `SlotTypeID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `characteritem`
--
ALTER TABLE `characteritem`
  ADD CONSTRAINT `fk_charitem_char` FOREIGN KEY (`CharacterID`) REFERENCES `charactertbl` (`CharacterID`),
  ADD CONSTRAINT `fk_charitem_item` FOREIGN KEY (`ItemID`) REFERENCES `item` (`ItemID`),
  ADD CONSTRAINT `fk_charitem_slot` FOREIGN KEY (`SlotTypeID`) REFERENCES `slottype` (`SlotTypeID`);

--
-- Constraints for table `characterquest`
--
ALTER TABLE `characterquest`
  ADD CONSTRAINT `fk_charquest_char` FOREIGN KEY (`CharacterID`) REFERENCES `charactertbl` (`CharacterID`),
  ADD CONSTRAINT `fk_charquest_quest` FOREIGN KEY (`QuestID`) REFERENCES `quest` (`QuestID`);

--
-- Constraints for table `characterskill`
--
ALTER TABLE `characterskill`
  ADD CONSTRAINT `fk_charskill_char` FOREIGN KEY (`CharacterID`) REFERENCES `charactertbl` (`CharacterID`),
  ADD CONSTRAINT `fk_charskill_skill` FOREIGN KEY (`SkillID`) REFERENCES `skill` (`SkillID`);

--
-- Constraints for table `charactertbl`
--
ALTER TABLE `charactertbl`
  ADD CONSTRAINT `fk_character_class` FOREIGN KEY (`ClassID`) REFERENCES `class` (`ClassID`),
  ADD CONSTRAINT `fk_character_player` FOREIGN KEY (`PlayerID`) REFERENCES `player` (`PlayerID`);

--
-- Constraints for table `itemtypeslot`
--
ALTER TABLE `itemtypeslot`
  ADD CONSTRAINT `fk_itemtypeslot_slottype` FOREIGN KEY (`SlotTypeID`) REFERENCES `slottype` (`SlotTypeID`);

--
-- Constraints for table `leaguemembership`
--
ALTER TABLE `leaguemembership`
  ADD CONSTRAINT `fk_leaguemember_char` FOREIGN KEY (`CharacterID`) REFERENCES `charactertbl` (`CharacterID`),
  ADD CONSTRAINT `fk_leaguemember_league` FOREIGN KEY (`LeagueID`) REFERENCES `league` (`LeagueID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
