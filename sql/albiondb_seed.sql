USE albiondb;

-- ===== Player =====
INSERT INTO Player (Username, Email, JoinDate) VALUES
('Hero123','hero123@mail.com','2025-01-01'),
('MageGirl','magegirl@mail.com','2025-01-05'),
('TankMan','tankman@mail.com','2025-01-10'),
('Rogue99','rogue99@mail.com','2025-02-01');

-- ===== Class =====
INSERT INTO Class (ClassName, AscendantType) VALUES
('Warrior','Tank'),
('Mage','Support'),
('Rogue','Assassin'),
('Cleric','Healer');

-- ===== Character =====
INSERT INTO CharacterTbl (Name, Level, Exp, PlayerID, ClassID) VALUES
('Arthur', 12, 5000, 1, 1),
('Luna',   8, 2000, 2, 2),
('Shade',  6, 1200, 3, 3),
('Seraph', 9, 2800, 4, 4);

-- ===== Skill =====
INSERT INTO Skill (SkillName, Type, RequiredLevel) VALUES
('Sword Mastery','Passive',5),
('Fireball','Active',3),
('Stealth','Active',4),
('Heal','Active',2);

-- ===== Quest =====
INSERT INTO Quest (QuestName, Act, Reward) VALUES
('Defend the Village',1,'100 Gold'),
('Find the Lost Tome',1,'Epic Robe'),
('Slay the Dragon',2,'Legendary Sword'),
('Rescue the Cleric',2,'Rare Staff');

-- ===== League =====
INSERT INTO League (LeagueName, StartDate, EndDate) VALUES
('Season of Valor','2025-01-01','2025-03-31'),
('Shadow Wars','2025-04-01','2025-06-30');

-- ===== Item =====
INSERT INTO Item (ItemName, Type, Rarity) VALUES
('Steel Shield','Armor','Common'),
('Sword of Dawn','Weapon','Rare'),
('Mystic Robe','Armor','Epic'),
('Boots of Speed','Armor','Rare'),
('Amulet of Power','Accessory','Epic'),
('Cleric Staff','Weapon','Rare'),
('Shadow Dagger','Weapon','Epic');

-- ===== SlotType =====
INSERT INTO SlotType (SlotName) VALUES
('Weapon'),('Armor'),('Boots'),('Accessory');

-- ===== ItemTypeSlot =====
INSERT INTO ItemTypeSlot (ItemType, SlotTypeID) VALUES
('Weapon',1),
('Armor',2),
('Armor',3),
('Accessory',4);

-- ===== CharacterSkill =====
INSERT INTO CharacterSkill (CharacterID, SkillID) VALUES
(1,1),(1,2),(2,2),(3,3),(4,4);

-- ===== CharacterQuest =====
INSERT INTO CharacterQuest (CharacterID, QuestID, Status) VALUES
(1,1,'DONE'),
(1,2,'IN_PROGRESS'),
(2,3,'IN_PROGRESS'),
(3,4,'FAILED');

-- ===== CharacterItem =====
INSERT INTO CharacterItem (CharacterID, ItemID, SlotTypeID, Equipped, Quantity) VALUES
(1,1,2,1,1),
(1,2,1,1,1),
(2,3,2,1,1),
(2,4,3,1,1),
(3,5,4,1,1),
(4,6,1,1,1),
(3,7,1,1,1);

-- ===== LeagueMembership =====
INSERT INTO LeagueMembership (CharacterID, LeagueID) VALUES
(1,1),(2,1),(3,2),(4,2);
