<?php
include "../config/db.php";

$my_id = $_SESSION['user_id'];
$other_id = $_GET['user'];

$sql = $conn->prepare("
SELECT * FROM messages 
WHERE (sender_id=? AND receiver_id=?) 
OR (sender_id=? AND receiver_id=?)
ORDER BY id ASC
");
$sql->execute([$my_id,$other_id,$other_id,$my_id]);
$msgs = $sql->fetchAll();

foreach($msgs as $m){
  if($m['sender_id'] == $my_id){
    echo "<div class='msg right'>{$m['message']}</div>";
  }else{
    echo "<div class='msg left'>{$m['message']}</div>";
  }
}
?>

