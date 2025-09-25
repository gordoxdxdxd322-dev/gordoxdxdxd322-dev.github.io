<?php
// Configuración de la base de datos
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

// Función para sanear entradas
function limpiarEntrada($data) {
    return htmlspecialchars(trim($data));
}

// Recibir y sanear datos del formulario
$nombre_cliente = limpiarEntrada($_POST['nombre'] ?? '');
$email_cliente = limpiarEntrada($_POST['email'] ?? '');
$telefono_cliente = limpiarEntrada($_POST['telefono'] ?? '');
$direccion_cliente = limpiarEntrada($_POST['direccion'] ?? '');
$preferencias_alimenticias = limpiarEntrada($_POST['preferenciasAlimenticias'] ?? '');

$fecha_reserva = limpiarEntrada($_POST['fechaReserva'] ?? '');
$hora_reserva = limpiarEntrada($_POST['horaReserva'] ?? '');
$numero_personas = (int)($_POST['numPersonas'] ?? 0);
$duracion_estimada_horas = isset($_POST['duracionEstimada']) ? (int)$_POST['duracionEstimada'] : null;
$tipo_reserva = limpiarEntrada($_POST['tipoReserva'] ?? '');

$ubicacion_preferida = limpiarEntrada($_POST['ubicacionPreferida'] ?? '');
$mesa_especifica = limpiarEntrada($_POST['mesaEspecifica'] ?? '');
$requerimientos_especiales = limpiarEntrada($_POST['requerimientosEspeciales'] ?? '');

$tipo_celebracion = limpiarEntrada($_POST['tipoCelebracion'] ?? '');
$nombre_homenajeado = limpiarEntrada($_POST['nombreHomenajeado'] ?? '');
$mensaje_personalizado = limpiarEntrada($_POST['mensajePersonalizado'] ?? '');
$servicios_adicionales = isset($_POST['serviciosAdicionales']) ? implode(", ", $_POST['serviciosAdicionales']) : '';

$deposito_requerido = limpiarEntrada($_POST['depositoRequerido'] ?? '');
$metodo_pago_preferido = limpiarEntrada($_POST['metodoPagoPreferido'] ?? '');
$recordatorio_preferido = limpiarEntrada($_POST['recordatorioPreferido'] ?? '');

$aceptar_politicas = isset($_POST['aceptarPoliticas']) ? 1 : 0;

$como_se_entero = limpiarEntrada($_POST['comoSeEntero'] ?? '');
$autorizacion_marketing = isset($_POST['autorizacionMarketing']) ? 1 : 0;

// Validaciones básicas
$errores = [];

if (empty($nombre_cliente)) $errores[] = "El nombre es obligatorio.";
if (empty($email_cliente)) $errores[] = "El email es obligatorio.";
if (empty($telefono_cliente)) $errores[] = "El teléfono es obligatorio.";
if (empty($fecha_reserva)) $errores[] = "La fecha de reserva es obligatoria.";
if (empty($hora_reserva)) $errores[] = "La hora de reserva es obligatoria.";
if ($numero_personas <= 0) $errores[] = "El número de personas debe ser mayor que cero.";
if ($aceptar_politicas === 0) $errores[] = "Debes aceptar los Términos y Condiciones y la Política de Privacidad.";

if (count($errores) > 0) {
    // Mostrar errores y detener ejecución
    foreach ($errores as $error) {
        echo "<p style='color:red;'>$error</p>";
    }
    exit;
}

// Preparar la consulta SQL
$sql = "INSERT INTO reservas (
    nombre_cliente, email_cliente, telefono_cliente, direccion_cliente, preferencias_alimenticias,
    fecha_reserva, hora_reserva, numero_personas, duracion_estimada_horas, tipo_reserva,
    ubicacion_preferida, mesa_especifica, requerimientos_especiales,
    tipo_celebracion, nombre_homenajeado, mensaje_personalizado, servicios_adicionales,
    deposito_requerido, metodo_pago_preferido, recordatorio_preferido,
    aceptar_politicas, como_se_entero, autorizacion_marketing, fecha_creacion, id_estado_reserva
) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), ?)";

// Asumiendo que `id_estado_reserva` es obligatorio, asignamos un valor por defecto, por ejemplo 'ER01'
$id_estado_reserva = 'ER01';

$stmt = $conn->prepare($sql);

if ($stmt === false) {
    die("Error al preparar la consulta: " . $conn->error);
}

// Tipos de datos para bind_param:
// s = string, i = integer
// Orden: 23 parámetros (incluyendo fecha_creacion con NOW() y id_estado_reserva al final)
$stmt->bind_param(
    "ssssssssisssssssssssiiss",
    $nombre_cliente, $email_cliente, $telefono_cliente, $direccion_cliente, $preferencias_alimenticias,
    $fecha_reserva, $hora_reserva, $numero_personas, $duracion_estimada_horas, $tipo_reserva,
    $ubicacion_preferida, $mesa_especifica, $requerimientos_especiales,
    $tipo_celebracion, $nombre_homenajeado, $mensaje_personalizado, $servicios_adicionales,
    $deposito_requerido, $metodo_pago_preferido, $recordatorio_preferido,
    $aceptar_politicas, $como_se_entero, $autorizacion_marketing, $id_estado_reserva
);

if ($stmt->execute()) {
    echo "<p style='color:green;'>¡Reserva realizada con éxito!</p>";
    // Aquí puedes redirigir a una página de confirmación si quieres:
    // header("Location: confirmacion_reserva.html");
    // exit();
} else {
    echo "<p style='color:red;'>Error al realizar la reserva: " . $stmt->error . "</p>";
}

$stmt->close();
$conn->close();
?>