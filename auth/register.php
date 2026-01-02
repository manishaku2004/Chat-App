<?php
include "../config/db.php";
// session_start();

if(isset($_POST['register'])){
  $u = $_POST['username'];
  $p = password_hash($_POST['password'], PASSWORD_DEFAULT);

  $sql = $conn->prepare("INSERT INTO users(username,password) VALUES(?,?)");
  $sql->execute([$u,$p]);
  $userKey= $conn->lastInsertId();
 $_SESSION["user_id"]=$userKey ;
 header("Location: ../chat/index.php");
 exit ();
  // echo "Registered Successfully";
 }
 

?>
<!DOCTYPE html>
<html>
<head>
<title>Register</title>
<link rel="stylesheet" href="../assets/style.css">
</head>
<body>

<div class="auth-box">
  <h2>Register</h2>
  <form method="POST">
    <input type="text" placeholder="Username" name="username">
    <input type="password" placeholder="Password" name ="password">
    <button name ="register">Register</button>
  </form>
  <p>Already have account? <a href="login.php">Login</a></p>
</div>

</body>
</html>
