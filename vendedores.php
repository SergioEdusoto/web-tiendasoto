<?php
include("conexion.php");

$sql = "SELECT * FROM vendedores";
$result = $conn->query($sql);
?>
<h2>🧑‍💼 Lista de Vendedores</h2>
<table border="1" cellpadding="8" cellspacing="0" style="margin:auto;">
        <style>
        table { border-collapse: collapse; width: 80%; margin: 20px auto; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: center; }
        th { background-color: #4CAF50; color: white; }
        tr:nth-child(even){background-color: #f2f2f2;}
    </style>
    <tr>
        <th>ID</th>
        <th>Nombre</th>
        <th>Apellido</th>
        <th>CI</th>
        <th>Teléfono</th>
        <th>Correo</th>
        <th>Usuario</th>
    </tr>
    <?php
    if ($result->num_rows > 0) {
        while($row = $result->fetch_assoc()) {
            echo "<tr>
                    <td>".$row["idvendedor"]."</td>
                    <td>".$row["nombre"]."</td>
                    <td>".$row["apellido"]."</td>
                    <td>".$row["ci"]."</td>
                    <td>".$row["telefono"]."</td>
                    <td>".$row["correo"]."</td>
                    <td>".$row["usuario"]."</td>
                  </tr>";
        }
    } else {
        echo "<tr><td colspan='7'>No hay vendedores registrados</td></tr>";
    }
    ?>
</table>
