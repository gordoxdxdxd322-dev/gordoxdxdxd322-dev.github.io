<?php
// db.php debe contener la conexión a la base de datos, por ejemplo:
/*
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "el_paladar_db";

// Crear conexión
$conn = new mysqli($servername, $username, $password, $dbname);

// Verificar conexión
if ($conn->connect_error) {
    die("Conexión fallida: " . $conn->connect_error);
}
*/
include 'db.php';

// Configurar el reporte de errores para depuración (quitar en producción)
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // --- 1. Generar id_ingrediente único ---
    // Esta lógica asume que los IDs son como I001, I002, etc.
    // Si tu patrón es diferente, ajústalo.
    $result = $conn->query("SELECT MAX(id_ingrediente) AS max_id FROM ingredientes");
    if ($result === false) {
        die("Error al obtener el máximo ID de ingrediente: " . $conn->error);
    }
    $row = $result->fetch_assoc();
    $last_id = $row['max_id'];

    if ($last_id) {
        // Extraer el número del ID (ej. de I001, obtiene 1)
        preg_match('/(\d+)$/', $last_id, $matches);
        $num = intval($matches[1]);
        // Extraer el prefijo (ej. de I001, obtiene I)
        $prefix = str_replace($matches[1], '', $last_id);
        $new_num = $num + 1;
        // Formatear el nuevo ID (ej. I002)
        $id_ingrediente = $prefix . str_pad($new_num, strlen($matches[1]), '0', STR_PAD_LEFT);
    } else {
        $id_ingrediente = 'I001'; // Primer ID si la tabla está vacía
    }

    // --- 2. Recoger y sanear los datos del formulario ---
    // Usar trim para eliminar espacios en blanco al inicio y al final
    $nombre = trim($_POST['nombre'] ?? '');
    $id_categoria_ingrediente = trim($_POST['id_categoria_ingrediente'] ?? '');
    $unidad_medida = trim($_POST['unidad_medida'] ?? '');
    $stock_actual = isset($_POST['stock_actual']) ? floatval($_POST['stock_actual']) : null;
    $stock_minimo = isset($_POST['stock_minimo']) ? floatval($_POST['stock_minimo']) : null;
    $costo_unitario = isset($_POST['costo_unitario']) ? floatval($_POST['costo_unitario']) : null;
    $fecha_caducidad = !empty($_POST['fecha_caducidad']) ? $_POST['fecha_caducidad'] : null;
    $ubicacion_almacenamiento = trim(!empty($_POST['ubicacion_almacenamiento']) ? $_POST['ubicacion_almacenamiento'] : '');

    // --- 3. Lógica para id_proveedor_principal (manejo de "Agregar nuevo...") ---
    $id_proveedor_principal = null; // Inicializar a null por defecto

    if (isset($_POST['id_proveedor_principal']) && $_POST['id_proveedor_principal'] === 'new_supplier') {
        // El usuario seleccionó "Agregar nuevo..."
        $new_supplier_name = trim($_POST['newProveedorPrincipal'] ?? ''); // Nombre del nuevo proveedor

        if (empty($new_supplier_name)) {
            die("Error: Si seleccionó 'Agregar nuevo proveedor', debe proporcionar un nombre para el nuevo proveedor.");
        }

        // Generar un nuevo ID para el proveedor (ej. PR001, PR002)
        $result_prov = $conn->query("SELECT MAX(id_proveedor) AS max_id FROM proveedores");
        if ($result_prov === false) {
            die("Error al obtener el máximo ID de proveedor: " . $conn->error);
        }
        $row_prov = $result_prov->fetch_assoc();
        $last_id_prov = $row_prov['max_id'];

        if ($last_id_prov) {
            preg_match('/(\d+)$/', $last_id_prov, $matches_prov);
            $num_prov = intval($matches_prov[1]);
            $prefix_prov = str_replace($matches_prov[1], '', $last_id_prov);
            $new_num_prov = $num_prov + 1;
            $new_id_proveedor = $prefix_prov . str_pad($new_num_prov, strlen($matches_prov[1]), '0', STR_PAD_LEFT);
        } else {
            $new_id_proveedor = 'PR001'; // Si no hay proveedores, empieza con PR001
        }

        // Insertar el nuevo proveedor en la tabla `proveedores`
        // IMPORTANTE: Asegúrate de que 'CP03' y 'FE02' existan en tus tablas
        // 'condiciones_pago' y 'frecuencias_entrega' respectivamente.
        // Si no existen, esta inserción fallará con un error de clave foránea.
        $sql_insert_prov = "INSERT INTO proveedores (id_proveedor, nombre, id_condicion_pago, id_frecuencia_entrega) VALUES (?, ?, 'CP03', 'FE02')";
        $stmt_prov = $conn->prepare($sql_insert_prov);
        if ($stmt_prov === false) {
            die("Error al preparar la consulta para insertar nuevo proveedor: " . $conn->error);
        }
        $stmt_prov->bind_param("ss", $new_id_proveedor, $new_supplier_name);

        if ($stmt_prov->execute()) {
            $id_proveedor_principal = $new_id_proveedor; // Usar el ID del nuevo proveedor para el ingrediente
        } else {
            // Si la inserción del proveedor falla, muestra el error y detén el script
            die("Error al insertar el nuevo proveedor en la base de datos: " . $stmt_prov->error . ". Verifique que 'CP03' y 'FE02' existan en sus tablas de referencia.");
        }
        $stmt_prov->close();

    } else {
        // El usuario seleccionó un proveedor existente o dejó el campo vacío
        $id_proveedor_principal = trim(!empty($_POST['id_proveedor_principal']) ? $_POST['id_proveedor_principal'] : '');
        // Si el valor es una cadena vacía después de trim, conviértelo a null para la BD
        if ($id_proveedor_principal === '') {
            $id_proveedor_principal = null;
        }
    }

    // --- 4. Validación de campos obligatorios del ingrediente ---
    // Los campos marcados como 'required' en HTML también deben validarse en el servidor.
    if (empty($nombre)) {
        die("Error: El nombre del ingrediente es obligatorio.");
    }
    if (empty($id_categoria_ingrediente)) {
        die("Error: La categoría del ingrediente es obligatoria.");
    }
    if (empty($unidad_medida)) {
        die("Error: La unidad de medida es obligatoria.");
    }
    if ($stock_actual === null || $stock_actual < 0) { // stock_actual debe ser un número y no negativo
        die("Error: El stock actual es obligatorio y debe ser un número válido.");
    }
    if ($stock_minimo === null || $stock_minimo < 0) { // stock_minimo debe ser un número y no negativo
        die("Error: El stock mínimo es obligatorio y debe ser un número válido.");
    }
    if ($costo_unitario === null || $costo_unitario < 0) { // costo_unitario debe ser un número y no negativo
        die("Error: El costo unitario es obligatorio y debe ser un número válido.");
    }

    // --- 5. Preparar y ejecutar la consulta para insertar el ingrediente ---
    $sql = "INSERT INTO ingredientes (id_ingrediente, nombre, id_categoria_ingrediente, unidad_medida, stock_actual, stock_minimo, costo_unitario, fecha_caducidad, ubicacion_almacenamiento, id_proveedor_principal)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

    $stmt = $conn->prepare($sql);
    if ($stmt === false) {
        die("Error al preparar la consulta para insertar ingrediente: " . $conn->error);
    }

    // 's' para string, 'd' para double (decimal), 'i' para integer
    // id_ingrediente (s), nombre (s), id_categoria_ingrediente (s), unidad_medida (s),
    // stock_actual (d), stock_minimo (d), costo_unitario (d),
    // fecha_caducidad (s), ubicacion_almacenamiento (s), id_proveedor_principal (s o null)
    // Si id_proveedor_principal puede ser NULL, bind_param lo maneja como 's' si es string o NULL.
    $stmt->bind_param("ssssddssss", // Cambiado de ssssddsis a ssssddssss para id_proveedor_principal
        $id_ingrediente,
        $nombre,
        $id_categoria_ingrediente,
        $unidad_medida,
        $stock_actual,
        $stock_minimo,
        $costo_unitario,
        $fecha_caducidad,
        $ubicacion_almacenamiento,
        $id_proveedor_principal
    );

    if ($stmt->execute()) {
        echo "Ingrediente guardado correctamente. ID: " . $id_ingrediente;
    } else {
        // Este es el error que te está saliendo. Si llegamos aquí, es porque id_proveedor_principal no es válido.
        // O porque id_categoria_ingrediente no es válido.
        // O porque algún otro campo no cumple con las restricciones de la tabla.
        die("Error al guardar el ingrediente en la base de datos: " . $stmt->error . ". Asegúrese de que todos los IDs de referencia (categoría, proveedor) existan.");
    }

    $stmt->close();

} else {
    echo "Método no permitido.";
}

$conn->close();
?>