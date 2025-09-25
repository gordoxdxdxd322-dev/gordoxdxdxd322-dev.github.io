<?php
include 'db.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $texto = $conn->real_escape_string($_POST['texto_review'] ?? '');
    $autor = $conn->real_escape_string($_POST['autor'] ?? 'Cliente Anónimo');

    if (empty($texto)) {
        die("El texto de la reseña es obligatorio.");
    }

    $sql = "INSERT INTO reviews (texto_review, autor, fecha_review) VALUES ('$texto', '$autor', NOW())";

    if ($conn->query($sql) === TRUE) {
        echo "Reseña guardada correctamente.";
    } else {
        echo "Error: " . $conn->error;
    }
} else {
    echo "Método no permitido.";
}

$conn->close();
?>