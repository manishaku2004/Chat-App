<?php
// $host="localhost";
// $dbname="chat_app";
// $username="root";
// $password="";

try {
  
  // $conn = new PDO("mysql:$host=localhost;$dbname=chat_app","root","");
   $conn = new PDO("mysql:host=localhost;dbname=chat_app","root","");  
  $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
//  echo "DB conected";
} catch(PDOException $e){
  echo "DB Error";
}
session_start();

?>
