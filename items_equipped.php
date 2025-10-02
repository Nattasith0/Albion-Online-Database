<?php 
require 'db.php'; 
require 'header.php'; 
?>

<section class="section">
  <h2>Items Equipped</h2>
  <div class="panel">
    <?php
      $sql = "SELECT c.Name AS CharacterName, i.ItemName, i.Rarity, st.SlotName
              FROM CharacterItem ci
              JOIN CharacterTbl c ON ci.CharacterID = c.CharacterID
              JOIN Item i ON ci.ItemID = i.ItemID
              JOIN SlotType st ON ci.SlotTypeID = st.SlotTypeID
              WHERE ci.Equipped = TRUE
              ORDER BY c.Name, st.SlotName";
      $res = $mysqli->query($sql);
    ?>
    <table>
      <tr>
        <th>Character</th>
        <th>Item</th>
        <th>Rarity</th>
        <th>Slot</th>
      </tr>
      <?php while($row = $res->fetch_assoc()): ?>
      <tr>
        <td><?=htmlspecialchars($row['CharacterName'])?></td>
        <td><?=htmlspecialchars($row['ItemName'])?></td>
        <td><?=htmlspecialchars($row['Rarity'])?></td>
        <td><?=htmlspecialchars($row['SlotName'])?></td>
      </tr>
      <?php endwhile; ?>
    </table>
  </div>
</section>

<?php require 'footer.php'; ?>
