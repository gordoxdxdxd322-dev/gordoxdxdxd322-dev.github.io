<?php
header('Content-Type: application/json'); // Indicar que la respuesta será JSON

// Configuración de la base de datos
$servername = "127.0.0.1"; // Tu IP de servidor local
$username = "root";        // Usuario por defecto de XAMPP
$password = "";            // Sin contraseña en XAMPP por defecto
$dbname = "restaurante_db"; // Nombre de la base de datos que creaste
$port = 3306;              // Puerto MySQL por defecto (XAMPP usa 3306 para MySQL)

// Crear conexión
$conn = new mysqli($servername, $username, $password, $dbname, $port);

// Verificar conexión
if ($conn->connect_error) {
    echo json_encode(['success' => false, 'message' => 'Error de conexión a la base de datos: ' . $conn->connect_error]);
    exit();
}

// Iniciar una transacción para asegurar la integridad de los datos
$conn->begin_transaction();

try {
    // 1. Información del Cliente
    $nombre = $_POST['nombre'] ?? '';
    $email = $_POST['email'] ?? '';
    $telefono = $_POST['telefono'] ?? '';
    $direccion = $_POST['direccion'] ?? null;
    $fechaNacimiento = $_POST['fechaNacimiento'] ?? null;
    $preferenciasAlimenticias = $_POST['preferenciasAlimenticias'] ?? null;

    // Validación básica de campos obligatorios
    if (empty($nombre) || empty($email) || empty($telefono) || empty($_POST['fechaReserva']) || empty($_POST['horaReserva']) || empty($_POST['numPersonas'])) {
        throw new Exception("Por favor, completa todos los campos obligatorios.");
    }
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        throw new Exception("Formato de correo electrónico inválido.");
    }
    if ($_POST['numPersonas'] < 1 || $_POST['numPersonas'] > 20) {
        throw new Exception("El número de personas debe estar entre 1 y 20.");
    }
    if (!isset($_POST['aceptarPoliticas'])) {
        throw new Exception("Debes aceptar los Términos y Condiciones y la Política de Privacidad.");
    }

    // Verificar si el cliente ya existe por email
    $stmt = $conn->prepare("SELECT cliente_id FROM clientes WHERE email = ?");
    $stmt->bind_param("s", $email);
    $stmt->execute();
    $stmt->store_result();
    $cliente_id = null;

    if ($stmt->num_rows > 0) {
        // Cliente existente, obtener su ID
        $stmt->bind_result($cliente_id);
        $stmt->fetch();
        $stmt->close();
    } else {
        // Cliente nuevo, insertar
        $stmt->close(); // Cerrar el statement anterior
        $stmt = $conn->prepare("INSERT INTO clientes (nombre_completo, email, telefono, direccion, fecha_nacimiento, preferencias_alimenticias) VALUES (?, ?, ?, ?, ?, ?)");
        $stmt->bind_param("ssssss", $nombre, $email, $telefono, $direccion, $fechaNacimiento, $preferenciasAlimenticias);
        if (!$stmt->execute()) {
            throw new Exception("Error al registrar cliente: " . $stmt->error);
        }
        $cliente_id = $conn->insert_id; // Obtener el ID del cliente recién insertado
        $stmt->close();
    }

    // 2. Detalles de la Reserva
    $fechaReserva = $_POST['fechaReserva'] ?? '';
    $horaReserva = $_POST['horaReserva'] ?? '';
    $numPersonas = $_POST['numPersonas'] ?? '';
    $duracionEstimada = $_POST['duracionEstimada'] ?? null;
    $tipoReserva = $_POST['tipoReserva'] ?? null;

    $stmt = $conn->prepare("INSERT INTO reservas (cliente_id, fecha_reserva, hora_reserva, numero_personas, duracion_estimada, tipo_reserva) VALUES (?, ?, ?, ?, ?, ?)");
    $stmt->bind_param("isssss", $cliente_id, $fechaReserva, $horaReserva, $numPersonas, $duracionEstimada, $tipoReserva);
    if (!$stmt->execute()) {
        throw new Exception("Error al registrar reserva: " . $stmt->error);
    }
    $reserva_id = $conn->insert_id; // Obtener el ID de la reserva recién insertada
    $stmt->close();

    // 3. Preferencias Especiales
    $ubicacionPreferida = $_POST['ubicacionPreferida'] ?? null;
    $mesaEspecifica = $_POST['mesaEspecifica'] ?? null;
    $requerimientosEspeciales = $_POST['requerimientosEspeciales'] ?? null;

    $stmt = $conn->prepare("INSERT INTO preferencias_especiales (reserva_id, ubicacion_preferida, mesa_especifica, requerimientos_especiales) VALUES (?, ?, ?, ?)");
    $stmt->bind_param("isss", $reserva_id, $ubicacionPreferida, $mesaEspecifica, $requerimientosEspeciales);
    if (!$stmt->execute()) {
        throw new Exception("Error al registrar preferencias especiales: " . $stmt->error);
    }
    $stmt->close();

    // 4. Celebraciones / Eventos Especiales
    $tipoCelebracion = $_POST['tipoCelebracion'] ?? null;
    $nombreHomenajeado = $_POST['nombreHomenajeado'] ?? null;
    $mensajePersonalizado = $_POST['mensajePersonalizado'] ?? null;

    if (!empty($tipoCelebracion) || !empty($nombreHomenajeado) || !empty($mensajePersonalizado) || !empty($_POST['serviciosAdicionales'])) {
        $stmt = $conn->prepare("INSERT INTO celebraciones (reserva_id, tipo_celebracion, nombre_homenajeado, mensaje_personalizado) VALUES (?, ?, ?, ?)");
        $stmt->bind_param("isss", $reserva_id, $tipoCelebracion, $nombreHomenajeado, $mensajePersonalizado);
        if (!$stmt->execute()) {
            throw new Exception("Error al registrar celebración: " . $stmt->error);
        }
        $celebracion_id = $conn->insert_id;
        $stmt->close();

        // Insertar Servicios Adicionales (si los hay)
        if (isset($_POST['serviciosAdicionales']) && is_array($_POST['serviciosAdicionales'])) {
            $stmt_servicios = $conn->prepare("INSERT INTO servicios_adicionales (celebracion_id, nombre_servicio) VALUES (?, ?)");
            foreach ($_POST['serviciosAdicionales'] as $servicio) {
                $stmt_servicios->bind_param("is", $celebracion_id, $servicio);
                if (!$stmt_servicios->execute()) {
                    throw new Exception("Error al registrar servicio adicional: " . $stmt_servicios->error);
                }
            }
            $stmt_servicios->close();
        }
    }

    // 5. Información de Pago y Confirmación
    $depositoRequerido = $_POST['depositoRequerido'] ?? 'No requerido para esta reserva';
    $metodoPagoPreferido = $_POST['metodoPagoPreferido'] ?? null;
    $recordatorioPreferido = $_POST['recordatorioPreferido'] ?? null;
    $aceptarPoliticas = isset($_POST['aceptarPoliticas']) ? 1 : 0; // 1 si está marcado, 0 si no

    $stmt = $conn->prepare("INSERT INTO pagos_confirmacion (reserva_id, deposito_requerido, metodo_pago_preferido, recordatorio_preferido, aceptar_politicas) VALUES (?, ?, ?, ?, ?)");
    $stmt->bind_param("isssi", $reserva_id, $depositoRequerido, $metodoPagoPreferido, $recordatorioPreferido, $aceptarPoliticas);
    if (!$stmt->execute()) {
        throw new Exception("Error al registrar información de pago: " . $stmt->error);
    }
    $stmt->close();

    // 6. Datos para Marketing (Opcional)
    $comoSeEntero = $_POST['comoSeEntero'] ?? null;
    $autorizacionMarketing = isset($_POST['autorizacionMarketing']) ? 1 : 0;

    // Solo insertar si hay datos de marketing o si la autorización es explícita
    if (!empty($comoSeEntero) || $autorizacionMarketing) {
        $stmt = $conn->prepare("INSERT INTO marketing_data (cliente_id, como_se_entero, autorizacion_marketing) VALUES (?, ?, ?)");
        $stmt->bind_param("isi", $cliente_id, $comoSeEntero, $autorizacionMarketing);
        if (!$stmt->execute()) {
            throw new Exception("Error al registrar datos de marketing: " . $stmt->error);
        }
        $stmt->close();
    }

    // Si todo fue bien, confirmar la transacción
    $conn->commit();
    echo json_encode(['success' => true, 'message' => 'Reserva registrada con éxito.', 'reserva_id' => $reserva_id, 'cliente_id' => $cliente_id]);

} catch (Exception $e) {
    // Si algo falla, revertir la transacción
    $conn->rollback();
    echo json_encode(['success' => false, 'message' => 'Error al procesar la reserva: ' . $e->getMessage()]);
} finally {
    // Cerrar la conexión a la base de datos
    $conn->close();
}
?>
