CREATE DATABASE IF NOT EXISTS albiondb;
USE albiondb;

-- ================= Player =================
CREATE TABLE Player (
    PlayerID INT AUTO_INCREMENT PRIMARY KEY,
    Username VARCHAR(50) UNIQUE NOT NULL,
    Email VARCHAR(100),
    JoinDate DATE
);

-- ================= Class =================
CREATE TABLE Class (
    ClassID INT AUTO_INCREMENT PRIMARY KEY,
    ClassName VARCHAR(50) NOT NULL,
    AscendantType VARCHAR(50)
);

-- ================= Character =================
CREATE TABLE CharacterTbl (
    CharacterID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Level INT DEFAULT 1,
    Exp INT DEFAULT 0,
    PlayerID INT,
    ClassID INT,
    FOREIGN KEY (PlayerID) REFERENCES Player(PlayerID),
    FOREIGN KEY (ClassID) REFERENCES Class(ClassID)
);

-- ================= Skill =================
CREATE TABLE Skill (
    SkillID INT AUTO_INCREMENT PRIMARY KEY,
    SkillName VARCHAR(50) NOT NULL,
    Type ENUM('Passive','Active') NOT NULL,
    RequiredLevel INT NOT NULL
);

-- ================= Quest =================
CREATE TABLE Quest (
    QuestID INT AUTO_INCREMENT PRIMARY KEY,
    QuestName VARCHAR(100) NOT NULL,
    Act INT NOT NULL,
    Reward VARCHAR(100)
);

-- ================= League =================
CREATE TABLE League (
    LeagueID INT AUTO_INCREMENT PRIMARY KEY,
    LeagueName VARCHAR(50) NOT NULL,
    StartDate DATE,
    EndDate DATE
);

-- ================= Item =================
CREATE TABLE Item (
    ItemID INT AUTO_INCREMENT PRIMARY KEY,
    ItemName VARCHAR(100) NOT NULL,
    Type ENUM('Weapon','Armor','Accessory') NOT NULL,
    Rarity ENUM('Common','Rare','Epic','Legendary') NOT NULL
);

-- ================= SlotType =================
CREATE TABLE SlotType (
    SlotTypeID INT AUTO_INCREMENT PRIMARY KEY,
    SlotName VARCHAR(50) UNIQUE
);

-- ================= ItemTypeSlot =================
CREATE TABLE ItemTypeSlot (
    ItemType ENUM('Weapon','Armor','Accessory'),
    SlotTypeID INT,
    PRIMARY KEY (ItemType, SlotTypeID),
    FOREIGN KEY (SlotTypeID) REFERENCES SlotType(SlotTypeID)
);

-- ================= CharacterSkill =================
CREATE TABLE CharacterSkill (
    CharacterID INT,
    SkillID INT,
    LearnedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (CharacterID, SkillID),
    FOREIGN KEY (CharacterID) REFERENCES CharacterTbl(CharacterID),
    FOREIGN KEY (SkillID) REFERENCES Skill(SkillID)
);

-- ================= CharacterQuest =================
CREATE TABLE CharacterQuest (
    CharacterID INT,
    QuestID INT,
    Status ENUM('IN_PROGRESS','DONE','FAILED') DEFAULT 'IN_PROGRESS',
    CompletedAt TIMESTAMP NULL,
    PRIMARY KEY (CharacterID, QuestID),
    FOREIGN KEY (CharacterID) REFERENCES CharacterTbl(CharacterID),
    FOREIGN KEY (QuestID) REFERENCES Quest(QuestID)
);

-- ================= CharacterItem =================
CREATE TABLE CharacterItem (
    CharacterItemID INT AUTO_INCREMENT PRIMARY KEY,
    CharacterID INT,
    ItemID INT,
    SlotTypeID INT,
    Equipped TINYINT(1) DEFAULT 0,
    Quantity INT DEFAULT 1,
    FOREIGN KEY (CharacterID) REFERENCES CharacterTbl(CharacterID),
    FOREIGN KEY (ItemID) REFERENCES Item(ItemID),
    FOREIGN KEY (SlotTypeID) REFERENCES SlotType(SlotTypeID)
);

-- ================= LeagueMembership =================
CREATE TABLE LeagueMembership (
    CharacterID INT,
    LeagueID INT,
    JoinedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (CharacterID, LeagueID),
    FOREIGN KEY (CharacterID) REFERENCES CharacterTbl(CharacterID),
    FOREIGN KEY (LeagueID) REFERENCES League(LeagueID)
);
