<?php
$servername = "localhost";
$username   = "root";   // tu usuario de MySQL
$password   = "";       // tu contraseña de MySQL
$dbname     = "tiendasoto";

// Crear conexión
$conn = new mysqli($servername, $username, $password, $dbname);

// Verificar conexión
if ($conn->connect_error) {
    die("Error de conexión: " . $conn->connect_error);
}
echo "Conexión exitosa";
?>
