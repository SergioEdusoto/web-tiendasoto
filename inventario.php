<?php
include("conexion.php");

$sql = "SELECT * FROM vw_inventario_detallado";
$result = $conn->query($sql);
?>
<h2>📦 Inventario Detallado</h2>
<table border="1" cellpadding="8" cellspacing="0" style="margin:auto;">
        <style>
        table { border-collapse: collapse; width: 80%; margin: 20px auto; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: center; }
        th { background-color: #4CAF50; color: white; }
        tr:nth-child(even){background-color: #f2f2f2;}
    </style>
    <tr>
        <th>ID Inventario</th>
        <th>Código Prenda</th>
        <th>Prenda</th>
        <th>Talla</th>
        <th>Marca</th>
        <th>Tipo</th>
        <th>Stock Actual</th>
        <th>Stock Mínimo</th>
    </tr>
    <?php
    if ($result->num_rows > 0) {
        while($row = $result->fetch_assoc()) {
            echo "<tr>
                    <td>".$row["idinventario"]."</td>
                    <td>".$row["codigo_prenda"]."</td>
                    <td>".$row["prenda"]."</td>
                    <td>".$row["codigotalla"]."</td>
                    <td>".$row["nombremarca"]."</td>
                    <td>".$row["nombretipo"]."</td>
                    <td>".$row["stockactual"]."</td>
                    <td>".$row["stockminimo"]."</td>
                  </tr>";
        }
    } else {
        echo "<tr><td colspan='8'>Inventario vacío</td></tr>";
    }
    ?>
</table>
