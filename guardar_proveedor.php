<?php
// db.php debe contener la conexión a la base de datos
include 'db.php';

// Configurar el reporte de errores para depuración (quitar en producción)
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // --- 1. Generar id_proveedor único ---
    $result = $conn->query("SELECT MAX(id_proveedor) AS max_id FROM proveedores");
    if ($result === false) {
        die("Error al obtener el máximo ID de proveedor: " . $conn->error);
    }
    $row = $result->fetch_assoc();
    $last_id = $row['max_id'];

    if ($last_id) {
        preg_match('/(\d+)$/', $last_id, $matches);
        $num = intval($matches[1]);
        $prefix = str_replace($matches[1], '', $last_id);
        $new_num = $num + 1;
        $id_proveedor = $prefix . str_pad($new_num, strlen($matches[1]), '0', STR_PAD_LEFT);
    } else {
        $id_proveedor = 'PR001'; // Primer ID si la tabla está vacía
    }

    // --- 2. Recoger y sanear datos del formulario ---
    $nombre = trim($_POST['nombre'] ?? '');
    $persona_contacto = trim($_POST['persona_contacto'] ?? '');
    $telefono = trim($_POST['telefono'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $direccion = trim($_POST['direccion'] ?? '');
    $id_condicion_pago = trim($_POST['id_condicion_pago'] ?? '');
    $id_frecuencia_entrega = trim($_POST['id_frecuencia_entrega'] ?? '');
    $notas_internas = trim($_POST['notas_internas'] ?? '');

    // --- 3. Validación de campos obligatorios ---
    if (empty($nombre)) {
        die("Error: El nombre del proveedor es obligatorio.");
    }
    if (empty($id_condicion_pago)) {
        die("Error: Las condiciones de pago son obligatorias.");
    }
    if (empty($id_frecuencia_entrega)) {
        die("Error: La frecuencia de entrega es obligatoria.");
    }

    // --- 4. Preparar y ejecutar la consulta para insertar el proveedor ---
    $sql = "INSERT INTO proveedores (id_proveedor, nombre, persona_contacto, telefono, email, direccion, id_condicion_pago, id_frecuencia_entrega, notas_internas)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

    $stmt = $conn->prepare($sql);
    if ($stmt === false) {
        die("Error al preparar la consulta para insertar proveedor: " . $conn->error);
    }

    $stmt->bind_param("sssssssss",
        $id_proveedor,
        $nombre,
        $persona_contacto,
        $telefono,
        $email,
        $direccion,
        $id_condicion_pago,
        $id_frecuencia_entrega,
        $notas_internas
    );

    if ($stmt->execute()) {
        echo "Proveedor registrado correctamente. ID: " . $id_proveedor;
        // Opcional: Redirigir a la página principal o a la lista de proveedores
        // header("Location: sistema_restaurante.html?section=proveedores");
        // exit();
    } else {
        // Si la inserción falla, es probable que sea por una clave foránea (condiciones_pago o frecuencias_entrega)
        die("Error al registrar el proveedor: " . $stmt->error . ". Asegúrese de que las condiciones de pago y frecuencias de entrega seleccionadas existan en sus tablas de referencia.");
    }

    $stmt->close();

} else {
    echo "Método no permitido.";
}

$conn->close();
?>