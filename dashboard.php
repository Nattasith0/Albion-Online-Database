<?php 
require 'db.php'; 
require 'header.php'; 
?>

<section class="hero" style="background-image:url('https://images.unsplash.com/photo-1503264116251-35a269479413?q=80&w=1600&auto=format&fit=crop');">
  <div class="hero-inner">
    <div class="kicker">Admin Dashboard</div>
    <h1>Albion Online Database</h1>
    <p>ภาพรวมข้อมูลทั้งหมดของ Players, Characters, Items, Skills, Quests และ Leagues</p>
  </div>
</section>

<section class="section">
  <h2>Overview Stats</h2>
  <div class="stats-grid">
    <?php
      function countTable($mysqli, $table) {
        $res = $mysqli->query("SELECT COUNT(*) AS cnt FROM $table");
        $row = $res->fetch_assoc();
        return $row['cnt'];
      }

      $players = countTable($mysqli, "Player");
      $chars   = countTable($mysqli, "CharacterTbl");
      $items   = countTable($mysqli, "Item");
      $skills  = countTable($mysqli, "Skill");
      $quests  = countTable($mysqli, "Quest");
      $leagues = countTable($mysqli, "League");
    ?>

    <div class="stat-card panel">
      <h3>👤 Players</h3>
      <p><?=$players?> registered</p>
    </div>

    <div class="stat-card panel">
      <h3>🛡️ Characters</h3>
      <p><?=$chars?> created</p>
    </div>

    <div class="stat-card panel">
      <h3>⚔️ Items</h3>
      <p><?=$items?> available</p>
    </div>

    <div class="stat-card panel">
      <h3>📜 Skills</h3>
      <p><?=$skills?> defined</p>
    </div>

    <div class="stat-card panel">
      <h3>🎯 Quests</h3>
      <p><?=$quests?> total</p>
    </div>

    <div class="stat-card panel">
      <h3>🏆 Leagues</h3>
      <p><?=$leagues?> running</p>
    </div>
  </div>
</section>

<section class="section">
  <h2>Latest Characters</h2>
  <div class="panel">
    <?php
      $sql = "SELECT c.CharacterID, c.Name, c.Level, p.Username, cl.ClassName
              FROM CharacterTbl c
              JOIN Player p ON p.PlayerID=c.PlayerID
              JOIN Class cl ON cl.ClassID=c.ClassID
              ORDER BY c.CharacterID DESC LIMIT 5";
      $res = $mysqli->query($sql);
    ?>
    <table>
      <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Level</th>
        <th>Player</th>
        <th>Class</th>
      </tr>
      <?php while($row=$res->fetch_assoc()): ?>
      <tr>
        <td><?=$row['CharacterID']?></td>
        <td><?=$row['Name']?></td>
        <td><?=$row['Level']?></td>
        <td><?=$row['Username']?></td>
        <td><?=$row['ClassName']?></td>
      </tr>
      <?php endwhile; ?>
    </table>
  </div>
</section>

<?php require 'footer.php'; ?>
