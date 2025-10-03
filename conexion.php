<?php
$servername = "localhost";
$username = "root";
$password = "";
$db = "tiendasoto";

// Create connection
$conn = new mysqli($servername, $username, $password,$db);

// Check connection
if ($conn->connect_error) {
  die("Connection fallida: " . $conn->connect_error);
}
echo "Conexion Exitosa a tiendasoto";
?>

