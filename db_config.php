<?php
// db_config.php

// Credenciales de la base de datos
define('DB_SERVER', '127.0.0.1'); // Tu IP de servidor local
define('DB_USERNAME', 'root');    // Usuario por defecto de XAMPP
define('DB_PASSWORD', '');        // Contraseña vacía por defecto en XAMPP
define('DB_NAME', 'elpaladar_db'); // Nombre de la base de datos que creaste
define('DB_PORT', 3306);          // Puerto por defecto de MySQL

// Intentar conectar a la base de datos MySQL
$conn = new mysqli(DB_SERVER, DB_USERNAME, DB_PASSWORD, DB_NAME, DB_PORT);

// Verificar la conexión
if ($conn->connect_error) {
    // En un entorno de producción, no mostrarías el error directamente al usuario
    // En su lugar, lo registrarías y mostrarías un mensaje genérico.
    die("Error de conexión a la base de datos: " . $conn->connect_error);
}

// Establecer el conjunto de caracteres a UTF-8 para evitar problemas con caracteres especiales
$conn->set_charset("utf8mb4");

?>
