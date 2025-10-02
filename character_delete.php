<?php
require 'db.php';
$id = (int)($_GET['id'] ?? 0);
if ($id>0) {
  // ลบข้อมูลลูกก่อน (เพื่อเลี่ยง FK)
  $mysqli->query("DELETE FROM CharacterSkill WHERE CharacterID=$id");
  $mysqli->query("DELETE FROM CharacterItem WHERE CharacterID=$id");
  $mysqli->query("DELETE FROM CharacterQuest WHERE CharacterID=$id");
  $mysqli->query("DELETE FROM LeagueMembership WHERE CharacterID=$id");
  // แล้วค่อยลบตัวละคร
  $mysqli->query("DELETE FROM CharacterTbl WHERE CharacterID=$id");
}
header('Location: index.php');
