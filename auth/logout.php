<?php
session_start();   // session start karo

session_unset();   // saare session variables delete
session_destroy(); // session destroy

header("Location: login.php"); // login page par redirect
exit();
?>
