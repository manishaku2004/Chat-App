<?php
include "../config/db.php";

$sender = $_SESSION['user_id'];
$receiver = $_POST['receiver_id'];
$msg = $_POST['message'];

$sql = $conn->prepare(
"INSERT INTO messages(sender_id,receiver_id,message)
VALUES(?,?,?)"
);
$sql->execute([$sender,$receiver,$msg]);
?>
