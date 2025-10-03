<?php
include("conexion.php");

$sql = "SELECT * FROM vw_historial_compras";
$result = $conn->query($sql);
?>
<h2>📑 Historial de Compras</h2>
<table border="1" cellpadding="8" cellspacing="0" style="margin:auto;">
        <style>
        table { border-collapse: collapse; width: 80%; margin: 20px auto; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: center; }
        th { background-color: #4CAF50; color: white; }
        tr:nth-child(even){background-color: #f2f2f2;}
    </style>
    <tr>
        <th>ID Compra</th>
        <th>Fecha</th>
        <th>Estado</th>
        <th>Total</th>
        <th>Proveedor</th>
    </tr>
    <?php
    if ($result->num_rows > 0) {
        while($row = $result->fetch_assoc()) {
            echo "<tr>
                    <td>".$row["idcompra"]."</td>
                    <td>".$row["fecha"]."</td>
                    <td>".$row["estado"]."</td>
                    <td>".$row["total"]."</td>
                    <td>".$row["proveedor"]."</td>
                  </tr>";
        }
    } else {
        echo "<tr><td colspan='5'>No hay compras registradas</td></tr>";
    }
    ?>
</table>
