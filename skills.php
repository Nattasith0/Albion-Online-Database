<?php 
require 'db.php'; 
require 'header.php'; 
?>

<section class="section">
  <h2>Skills</h2>
  <div class="panel">
    <?php
      $sql = "SELECT c.Name AS CharacterName, s.SkillName, s.Type, s.RequiredLevel, cs.LearnedAt
              FROM CharacterSkill cs
              JOIN CharacterTbl c ON cs.CharacterID = c.CharacterID
              JOIN Skill s ON cs.SkillID = s.SkillID
              ORDER BY c.Name, s.SkillName";
      $res = $mysqli->query($sql);
    ?>
    <table>
      <tr>
        <th>Character</th>
        <th>Skill</th>
        <th>Type</th>
        <th>Required Level</th>
        <th>Learned At</th>
      </tr>
      <?php while($row = $res->fetch_assoc()): ?>
      <tr>
        <td><?=htmlspecialchars($row['CharacterName'])?></td>
        <td><?=htmlspecialchars($row['SkillName'])?></td>
        <td><?=htmlspecialchars($row['Type'])?></td>
        <td><?=htmlspecialchars($row['RequiredLevel'])?></td>
        <td><?=htmlspecialchars($row['LearnedAt'])?></td>
      </tr>
      <?php endwhile; ?>
    </table>
  </div>
</section>

<?php require 'footer.php'; ?>
