<?php
require 'db.php';

$errors = [];
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
  $name = trim($_POST['name'] ?? '');
  $level = (int)($_POST['level'] ?? 1);
  $exp = (int)($_POST['exp'] ?? 0);
  $playerId = (int)($_POST['playerId'] ?? 0);
  $classId  = (int)($_POST['classId'] ?? 0);

  if ($name === '') $errors[] = 'Name required';
  if ($playerId <= 0) $errors[] = 'Player required';
  if ($classId  <= 0) $errors[] = 'Class required';

  if (!$errors) {
    $stmt = $mysqli->prepare("INSERT INTO CharacterTbl(Name,Level,Exp,PlayerID,ClassID) VALUES (?,?,?,?,?)");
    $stmt->bind_param('siiii', $name,$level,$exp,$playerId,$classId);
    $stmt->execute();
    header('Location: index.php');
    exit;
  }
}

// ดึง player / class สำหรับ dropdown
$players = $mysqli->query("SELECT PlayerID, Username FROM Player ORDER BY Username")->fetch_all(MYSQLI_ASSOC);
$classes = getClasses($mysqli);

require 'header.php';
?>
<h2>Add Character</h2>
<?php if($errors): ?>
  <div style="color:#f66"><?=implode('<br>', array_map('htmlspecialchars',$errors))?></div>
<?php endif; ?>
<form method="post">
  <p>Name <br><input name="name" required></p>
  <p>Level <br><input type="number" name="level" value="1" min="1"></p>
  <p>Exp <br><input type="number" name="exp" value="0" min="0"></p>
  <p>Player <br>
    <select name="playerId" required>
      <option value="">-- select player --</option>
      <?php foreach($players as $p): ?>
      <option value="<?=$p['PlayerID']?>"><?=htmlspecialchars($p['Username'])?></option>
      <?php endforeach; ?>
    </select>
  </p>
  <p>Class <br>
    <select name="classId" required>
      <option value="">-- select class --</option>
      <?php foreach($classes as $cl): ?>
      <option value="<?=$cl['ClassID']?>"><?=htmlspecialchars($cl['ClassName'])?></option>
      <?php endforeach; ?>
    </select>
  </p>
  <button class="btn" type="submit">Save</button>
  <a class="btn" href="index.php">Cancel</a>
</form>
<?php require 'footer.php'; ?>
