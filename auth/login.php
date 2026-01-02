<?php
include "../config/db.php";

if(isset($_POST['login'])){
  $u = $_POST['username'];
  $p = $_POST['password'];

  $sql = $conn->prepare("SELECT * FROM users WHERE username=?");
  $sql->execute([$u]);
  $user = $sql->fetch();
//   echo("<pre>");
// print_r( $user);
// echo("</pre>");

  if($user && password_verify($p,$user['password'])){
    $_SESSION['user_id'] = $user['id'];
    header("Location: ../chat/index.php");
  } else {
    echo "Invalid Login";
  }
}
?>
<!DOCTYPE html>
<html>
<head>
<title>Login</title>
<link rel="stylesheet" href="../assets/style.css">
</head>
<body>

<div class="auth-box">
  <h2>Login</h2>
  <form method="POST" >
    <input type="text" placeholder="Username" name="username">
    <input type="password" placeholder="Password" name="password">
    <button name ="login">Login</button>
  </form>
  <p>New user? <a href="register.php">Register</a></p>
</div>

</body>
</html>
