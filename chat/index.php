<?php
include "../config/db.php";

if(!isset($_SESSION['user_id'])){
  header("Location: ../auth/login.php");
  exit();
}

$sender_id = $_SESSION['user_id'];

if(!isset($_GET['user'])){
  header("Location: users.php");
  exit();
}

$receiver_id = $_GET['user'];

$sql = $conn->prepare("SELECT username FROM users WHERE id=?");
$sql->execute([$receiver_id]);
$receiver = $sql->fetch();
?>

<!DOCTYPE html>
<html>
<head>
<title>Chat App</title>
<link rel="stylesheet" href="../assets/style.css">
</head>
<body>

<div class="chat-container">

  <div class="chat-header">
    Chat with <?php echo htmlspecialchars($receiver['username']); ?>
    <a href="../auth/logout.php" class="logout">Logout</a>
  </div>

  <div class="chat-body" id="chatBox"></div>

  <div class="chat-footer">
    <input type="text" id="message" placeholder="Type a message">
    <button onclick="sendMsg()">Send</button>
  </div>

</div>


<script>
let receiver_id = <?php echo $receiver_id; ?>;

function sendMsg(){
  let msg = document.getElementById("message").value.trim();
  if(msg === "") return;

  fetch("send.php",{
    method:"POST",
    headers:{'Content-Type':'application/x-www-form-urlencoded'},
    body:"receiver_id="+receiver_id+"&message="+encodeURIComponent(msg)
  }).then(()=>{
    document.getElementById("message").value="";
    loadMsg();
  });
}

function loadMsg(){
  fetch("load.php?user="+receiver_id)
  .then(res=>res.text())
  .then(data=>{
    document.getElementById("chatBox").innerHTML = data;
    document.getElementById("chatBox").scrollTop =
      document.getElementById("chatBox").scrollHeight;
  });
}

setInterval(loadMsg,1000);
</script>


</body>
</html>
