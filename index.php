<?php require 'db.php'; require 'header.php'; ?>

<section class="hero" style="background-image:url('https://images.unsplash.com/photo-1493711662062-fa541adb3fc8?q=80&w=1600&auto=format&fit=crop');">
  <div class="hero-inner">
    <div class="kicker">A Sandbox MMORPG</div>
    <h1>Albion Online Database</h1>
    <p>จัดการ Player / Character / Item / Skill / Quest พร้อมกติกาเกมครบ</p>
    <a class="btn btn-cta" href="character_add.php">+ สร้างตัวละคร</a>
  </div>
</section>

<section class="section">
  <h2>Characters</h2>
  <div class="panel">
    <!-- ตารางเดิมของคุณวางตรงนี้ -->
    <?php
      $sql = "SELECT c.CharacterID, c.Name, c.Level, c.Exp, p.Username, cl.ClassName
              FROM CharacterTbl c
              JOIN Player p ON p.PlayerID=c.PlayerID
              JOIN Class cl ON cl.ClassID=c.ClassID
              ORDER BY c.Level DESC, c.Name";
      $res = $mysqli->query($sql);
    ?>
    <a class="btn btn-cta" href="character_add.php">+ Add Character</a>
    <table class="mt-3">
      <tr>
        <th>ID</th><th>Name</th><th>Level</th><th>Exp</th><th>Player</th><th>Class</th><th>Action</th>
      </tr>
      <?php while($row=$res->fetch_assoc()): ?>
      <tr>
        <td><?=htmlspecialchars($row['CharacterID'])?></td>
        <td><?=htmlspecialchars($row['Name'])?></td>
        <td><?=htmlspecialchars($row['Level'])?></td>
        <td><?=htmlspecialchars($row['Exp'])?></td>
        <td><?=htmlspecialchars($row['Username'])?></td>
        <td><?=htmlspecialchars($row['ClassName'])?></td>
        <td><a class="btn" href="character_edit.php?id=<?=$row['CharacterID']?>">Edit</a></td>
      </tr>
      <?php endwhile; ?>
    </table>
  </div>
</section>

<?php require 'footer.php'; ?>
