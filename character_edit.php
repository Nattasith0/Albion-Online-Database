<?php
require 'db.php';

$id = (int)($_GET['id'] ?? 0);
if ($id<=0) { header('Location: index.php'); exit; }

if ($_SERVER['REQUEST_METHOD']==='POST') {
  $name = trim($_POST['name'] ?? '');
  $level = (int)($_POST['level'] ?? 1);
  $exp = (int)($_POST['exp'] ?? 0);
  $playerId = (int)($_POST['playerId'] ?? 0);
  $classId  = (int)($_POST['classId'] ?? 0);

  $stmt = $mysqli->prepare("UPDATE CharacterTbl SET Name=?, Level=?, Exp=?, PlayerID=?, ClassID=? WHERE CharacterID=?");
  $stmt->bind_param('siiiii', $name,$level,$exp,$playerId,$classId,$id);
  $stmt->execute();
  header('Location: index.php'); exit;
}

$char = $mysqli->query("SELECT * FROM CharacterTbl WHERE CharacterID=$id")->fetch_assoc();
$players = $mysqli->query("SELECT PlayerID, Username FROM Player ORDER BY Username")->fetch_all(MYSQLI_ASSOC);
$classes = getClasses($mysqli);

require 'header.php';
?>
<h2>Edit Character #<?=$id?></h2>
<form method="post">
  <p>Name <br><input name="name" value="<?=htmlspecialchars($char['Name'])?>" required></p>
  <p>Level <br><input type="number" name="level" value="<?=$char['Level']?>" min="1"></p>
  <p>Exp <br><input type="number" name="exp" value="<?=$char['Exp']?>" min="0"></p>
  <p>Player <br>
    <select name="playerId" required>
      <?php foreach($players as $p): ?>
      <option value="<?=$p['PlayerID']?>" <?=$p['PlayerID']==$char['PlayerID']?'selected':''?>>
        <?=htmlspecialchars($p['Username'])?>
      </option>
      <?php endforeach; ?>
    </select>
  </p>
  <p>Class <br>
    <select name="classId" required>
      <?php foreach($classes as $cl): ?>
      <option value="<?=$cl['ClassID']?>" <?=$cl['ClassID']==$char['ClassID']?'selected':''?>>
        <?=htmlspecialchars($cl['ClassName'])?>
      </option>
      <?php endforeach; ?>
    </select>
  </p>
  <button class="btn" type="submit">Update</button>
  <a class="btn" href="index.php">Cancel</a>
</form>
<?php require 'footer.php'; ?>
