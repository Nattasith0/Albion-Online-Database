<?php 
require 'db.php'; 
require 'header.php'; 
?>

<section class="section">
  <h2>League Membership</h2>
  <div class="panel">
    <?php
      $sql = "SELECT c.Name AS CharacterName, l.LeagueName, lm.JoinedAt, l.StartDate, l.EndDate
              FROM LeagueMembership lm
              JOIN CharacterTbl c ON lm.CharacterID = c.CharacterID
              JOIN League l ON lm.LeagueID = l.LeagueID
              ORDER BY l.LeagueName, c.Name";
      $res = $mysqli->query($sql);
    ?>
    <table>
      <tr>
        <th>Character</th>
        <th>League</th>
        <th>Joined At</th>
        <th>League Start</th>
        <th>League End</th>
      </tr>
      <?php while($row = $res->fetch_assoc()): ?>
      <tr>
        <td><?=htmlspecialchars($row['CharacterName'])?></td>
        <td><?=htmlspecialchars($row['LeagueName'])?></td>
        <td><?=htmlspecialchars($row['JoinedAt'])?></td>
        <td><?=htmlspecialchars($row['StartDate'])?></td>
        <td><?=htmlspecialchars($row['EndDate'])?></td>
      </tr>
      <?php endwhile; ?>
    </table>
  </div>
</section>

<?php require 'footer.php'; ?>
