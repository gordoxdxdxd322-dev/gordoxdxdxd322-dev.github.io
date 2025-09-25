<?php
include 'db.php'; // Asegúrate de que db.php establece la conexión $conn

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // --- 1. Generar id_empleado si no se envía (o si no es AUTO_INCREMENT en la BD) ---
    // Para este ejemplo, generamos un ID simple. En un sistema real, podrías tener una lógica más robusta.
    // Si id_empleado es AUTO_INCREMENT en tu BD, no lo incluyas en el INSERT y déjalo que la BD lo genere.
    // Dado que tu tabla lo tiene como VARCHAR(10) NOT NULL y no AUTO_INCREMENT, necesitamos generarlo.
    // Podrías obtener el último ID y sumarle 1, o usar un UUID.
    // Por simplicidad, vamos a generar un ID temporal para la prueba.
    // En producción, deberías asegurar que este ID sea único y persistente.
    // Por ejemplo, podrías consultar el último ID y generar el siguiente:
    $result = $conn->query("SELECT MAX(id_empleado) AS max_id FROM empleados");
    $row = $result->fetch_assoc();
    $last_id = $row['max_id'];

    if ($last_id) {
        // Extraer el número, incrementarlo y reconstruir el ID
        preg_match('/(\d+)$/', $last_id, $matches);
        $num = intval($matches[1]);
        $prefix = str_replace($matches[1], '', $last_id);
        $new_num = $num + 1;
        $id_empleado = $prefix . str_pad($new_num, strlen($matches[1]), '0', STR_PAD_LEFT);
    } else {
        // Primer ID si la tabla está vacía
        $id_empleado = 'E001'; // O el formato que uses
    }

    // --- 2. Recoger y sanear los datos del formulario ---
    // Usamos el operador de fusión de null (??) para asignar un valor por defecto si la clave no existe.
    // Para campos que pueden ser NULL en la BD, asignamos NULL si están vacíos.
    $nombre = $_POST['nombre'] ?? '';
    $apellido = $_POST['apellido'] ?? '';
    $email = !empty($_POST['email']) ? $_POST['email'] : null; // Puede ser NULL en BD
    $telefono = !empty($_POST['telefono']) ? $_POST['telefono'] : null; // Puede ser NULL en BD
    $id_rol = $_POST['id_rol'] ?? '';
    $salario = !empty($_POST['salario']) ? floatval($_POST['salario']) : null; // Puede ser NULL en BD
    $fecha_contratacion = !empty($_POST['fecha_contratacion']) ? $_POST['fecha_contratacion'] : null; // Puede ser NULL en BD
    $fecha_nacimiento = !empty($_POST['fecha_nacimiento']) ? $_POST['fecha_nacimiento'] : null; // Puede ser NULL en BD
    $direccion = !empty($_POST['direccion']) ? $_POST['direccion'] : null; // Puede ser NULL en BD
    $contacto_emergencia_nombre = !empty($_POST['contacto_emergencia_nombre']) ? $_POST['contacto_emergencia_nombre'] : null; // Puede ser NULL en BD
    $contacto_emergencia_telefono = !empty($_POST['contacto_emergencia_telefono']) ? $_POST['contacto_emergencia_telefono'] : null; // Puede ser NULL en BD
    $estado_empleo = $_POST['estado_empleo'] ?? 'Activo'; // Tiene un DEFAULT en PHP, y es NOT NULL en BD

    // --- 3. Validación de campos obligatorios (según la BD) ---
    // Los campos NOT NULL en la BD son: id_empleado, nombre, apellido, id_rol, estado_empleo
    // id_empleado ya lo generamos, estado_empleo tiene un default.
    // Así que solo necesitamos validar nombre, apellido, id_rol.
    if (empty($nombre) || empty($apellido) || empty($id_rol)) {
        die("Error: Faltan datos obligatorios (Nombre, Apellido, Rol).");
    }

    // --- 4. Usar Sentencias Preparadas para seguridad ---
    $sql = "INSERT INTO empleados (id_empleado, nombre, apellido, email, telefono, id_rol, salario, fecha_contratacion, fecha_nacimiento, direccion, contacto_emergencia_nombre, contacto_emergencia_telefono, estado_empleo)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

    $stmt = $conn->prepare($sql);

    if ($stmt === false) {
        die("Error al preparar la consulta: " . $conn->error);
    }

    // 's' para string, 'd' para double (decimal), 'i' para integer
    // Ajusta los tipos según tus datos. Salario es 'd' (double/float).
    // Las fechas son strings.
    $stmt->bind_param("ssssssdssssss",
        $id_empleado,
        $nombre,
        $apellido,
        $email,
        $telefono,
        $id_rol,
        $salario,
        $fecha_contratacion,
        $fecha_nacimiento,
        $direccion,
        $contacto_emergencia_nombre,
        $contacto_emergencia_telefono,
        $estado_empleo
    );

    // --- 5. Ejecutar la consulta ---
    if ($stmt->execute()) {
        echo "Empleado guardado correctamente. ID: " . $id_empleado;
    } else {
        echo "Error al guardar el empleado: " . $stmt->error;
    }

    $stmt->close();

} else {
    echo "Método no permitido.";
}

$conn->close();
?>