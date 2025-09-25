<?php
include 'db.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $id_empleado = $conn->real_escape_string($_POST['id_empleado'] ?? '');
    $fecha_turno = $conn->real_escape_string($_POST['fecha_turno'] ?? '');
    $hora_inicio = $conn->real_escape_string($_POST['hora_inicio'] ?? '');
    $hora_fin = $conn->real_escape_string($_POST['hora_fin'] ?? '');
    $notas = $conn->real_escape_string($_POST['notas_turno'] ?? '');

    // Validar campos obligatorios
    if (empty($id_empleado) || empty($fecha_turno) || empty($hora_inicio) || empty($hora_fin)) {
        die("Faltan datos obligatorios.");
    }

    // Generar nuevo id_turno con formato T + número secuencial con ceros a la izquierda (ej: T003)
    // Obtener el último id_turno para incrementar
    $result = $conn->query("SELECT id_turno FROM turnos_asignados ORDER BY id_turno DESC LIMIT 1");
    if ($result && $result->num_rows > 0) {
        $row = $result->fetch_assoc();
        $lastId = $row['id_turno']; // Ejemplo: T002
        $num = intval(substr($lastId, 1)); // Extrae el número: 2
        $newNum = $num + 1;
        $id_turno = 'T' . str_pad($newNum, 3, '0', STR_PAD_LEFT); // Ejemplo: T003
    } else {
        // Si no hay registros, iniciar con T001
        $id_turno = 'T001';
    }

    // Insertar el nuevo turno
    $sql = "INSERT INTO turnos_asignados (id_turno, id_empleado, fecha_turno, hora_inicio, hora_fin, notas_turno)
            VALUES ('$id_turno', '$id_empleado', '$fecha_turno', '$hora_inicio', '$hora_fin', '$notas')";

    if ($conn->query($sql) === TRUE) {
        echo "Turno guardado correctamente con ID: $id_turno";
    } else {
        echo "Error: " . $conn->error;
    }
} else {
    echo "Método no permitido.";
}

$conn->close();
?>