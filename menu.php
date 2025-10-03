<?php
// Incluye la conexión
include("conexion.php");
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Menú Principal - Tienda Soto</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f6fa;
            margin: 0;
            padding: 0;
        }
        header {
            background: #2c3e50;
            color: white;
            padding: 20px;
            text-align: center;
        }
        nav {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin: 20px 0;
        }
        nav a {
            text-decoration: none;
            background: #3498db;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
            transition: 0.3s;
        }
        nav a:hover {
            background: #2980b9;
        }
        section {
            width: 80%;
            margin: 20px auto;
            text-align: center;
        }
        iframe {
            width: 100%;
            height: 600px;
            border: none;
            background: white;
            box-shadow: 0px 0px 5px #aaa;
        }
    </style>
</head>
<body>
    <header>
        <h1>🛍️ Sistema de Gestión - Tienda Soto</h1>
    </header>

    <nav>
        <a href="clientes.php" target="contenido">Clientes</a>
        <a href="vendedores.php" target="contenido">Vendedores</a>
        <a href="inventario.php" target="contenido">Inventario</a>
        <a href="ventas.php" target="contenido">Ventas</a>
        <a href="compras.php" target="contenido">Compras</a>
    </nav>

    <section>
        <iframe name="contenido"></iframe>
    </section>
</body>
</html>
