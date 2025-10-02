<?php
// db.php
$host = '127.0.0.1';
$user = 'root';
$pass = '';            // ถ้า XAMPP ปกติจะว่าง
$db   = 'AlbionDB';

$mysqli = new mysqli($host, $user, $pass, $db);
if ($mysqli->connect_error) {
  die('Connect Error (' . $mysqli->connect_errno . ') ' . $mysqli->connect_error);
}
$mysqli->set_charset("utf8mb4");

// ฟังก์ชัน helper: ดึงรายการคลาส
function getClasses($mysqli){
  $res = $mysqli->query("SELECT ClassID, ClassName FROM Class ORDER BY ClassName");
  return $res->fetch_all(MYSQLI_ASSOC);
}
