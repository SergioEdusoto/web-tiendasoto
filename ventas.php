<?php
include("conexion.php");

$sql = "SELECT * FROM vw_historial_ventas";
$result = $conn->query($sql);
?>
<h2>💵 Historial de Ventas</h2>
<table border="1" cellpadding="8" cellspacing="0" style="margin:auto;">
        <style>
        table { border-collapse: collapse; width: 80%; margin: 20px auto; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: center; }
        th { background-color: #4CAF50; color: white; }
        tr:nth-child(even){background-color: #f2f2f2;}
    </style>
    <tr>
        <th>ID Venta</th>
        <th>Fecha</th>
        <th>Tipo Venta</th>
        <th>Estado</th>
        <th>Total</th>
        <th>Cliente</th>
        <th>Vendedor</th>
    </tr>
    <?php
    if ($result->num_rows > 0) {
        while($row = $result->fetch_assoc()) {
            echo "<tr>
                    <td>".$row["idventa"]."</td>
                    <td>".$row["fecha"]."</td>
                    <td>".$row["tipoventa"]."</td>
                    <td>".$row["estado"]."</td>
                    <td>".$row["total"]."</td>
                    <td>".$row["cliente"]."</td>
                    <td>".$row["vendedor_nombre"]." ".$row["vendedor_apellido"]."</td>
                  </tr>";
        }
    } else {
        echo "<tr><td colspan='7'>No hay ventas registradas</td></tr>";
    }
    ?>
</table>
