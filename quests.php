<?php 
require 'db.php'; 
require 'header.php'; 
?>

<section class="section">
  <h2>Quests</h2>
  <div class="panel">
    <?php
      $sql = "SELECT c.Name AS CharacterName, q.QuestName, q.Act, q.Reward, cq.Status, cq.CompletedAt
              FROM CharacterQuest cq
              JOIN CharacterTbl c ON cq.CharacterID = c.CharacterID
              JOIN Quest q ON cq.QuestID = q.QuestID
              ORDER BY c.Name, q.Act";
      $res = $mysqli->query($sql);
    ?>
    <table>
      <tr>
        <th>Character</th>
        <th>Quest</th>
        <th>Act</th>
        <th>Reward</th>
        <th>Status</th>
        <th>Completed At</th>
      </tr>
      <?php while($row = $res->fetch_assoc()): ?>
      <tr>
        <td><?=htmlspecialchars($row['CharacterName'])?></td>
        <td><?=htmlspecialchars($row['QuestName'])?></td>
        <td><?=htmlspecialchars($row['Act'])?></td>
        <td><?=htmlspecialchars($row['Reward'])?></td>
        <td><?=htmlspecialchars($row['Status'])?></td>
        <td><?=htmlspecialchars($row['CompletedAt'])?></td>
      </tr>
      <?php endwhile; ?>
    </table>
  </div>
</section>

<?php require 'footer.php'; ?>
