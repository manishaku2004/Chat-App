<?php
include "../config/db.php";

if(!isset($_SESSION['user_id'])){
  header("Location: ../auth/login.php");
  exit();
}

$my_id = $_SESSION['user_id'];

$sql = $conn->prepare("SELECT id, username FROM users WHERE id != ?");
$sql->execute([$my_id]);
$users = $sql->fetchAll();
?>

<!DOCTYPE html>
<html>
<head>
<title>Select Receiver</title>
<link rel="stylesheet" href="../assets/style.css">
</head>
<body>

<div class="auth-box">
  <h2>Select User</h2>

  <?php foreach($users as $u){ ?>
    <div style="padding:10px; border-bottom:1px solid #ccc;">
      <a href="index.php?user=<?php echo $u['id']; ?>">
        <?php echo htmlspecialchars($u['username']); ?>
      </a>
    </div>
  <?php } ?>

  <p><a href="../auth/logout.php">Logout</a></p>
</div>

</body>
</html>
