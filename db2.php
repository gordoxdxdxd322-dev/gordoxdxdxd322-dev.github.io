<?php
$servername = "127.0.0.1";
$username = "root";
$password = "";
$dbname = "el_paladar_db";
$port = 3306;

$conn = new mysqli($servername, $username, $password, $dbname, $port);

if ($conn->connect_error) {
    die("Conexión fallida: " . $conn->connect_error);
}
?>
