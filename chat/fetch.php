<?php
// session_start();
include "../config/db.php";

$sender = $_SESSION['user_id'];
$receiver = 2;

$sql = $conn->prepare("
  SELECT * FROM messages
  WHERE 
    (sender_id = ? AND receiver_id = ?)
    OR
    (sender_id = ? AND receiver_id = ?)
  ORDER BY id ASC
");

$sql->execute([$sender,$receiver,$receiver,$sender]);
$messages = $sql->fetchAll(PDO::FETCH_ASSOC);

foreach($messages as $msg){
  if($msg['sender_id'] == $sender){
    echo "<div class='msg sender'>".$msg['message']."</div>";
  } else {
    echo "<div class='msg receiver'>".$msg['message']."</div>";
  }
}
?>
