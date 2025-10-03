<?php
include("conexion.php");

$sql = "SELECT * FROM clientes";
$result = $conn->query($sql);
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Lista de Clientes</title>
    <style>
        table { border-collapse: collapse; width: 80%; margin: 20px auto; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: center; }
        th { background-color: #4CAF50; color: white; }
        tr:nth-child(even){background-color: #f2f2f2;}
    </style>
</head>
<body>
    <h2 style="text-align:center;">Lista de Clientes</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>CI/NIT</th>
            <th>Correo</th>
            <th>Teléfono</th>
        </tr>
        <?php
        if ($result->num_rows > 0) {
            while($row = $result->fetch_assoc()) {
                echo "<tr>
                        <td>".$row["idcliente"]."</td>
                        <td>".$row["nombre"]."</td>
                        <td>".$row["ci_nit"]."</td>
                        <td>".$row["correo"]."</td>
                        <td>".$row["telefono"]."</td>
                      </tr>";
            }
        } else {
            echo "<tr><td colspan='5'>No hay clientes registrados</td></tr>";
        }
        ?>
    </table>
</body>
</html>
