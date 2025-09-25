<?php
include 'db.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $fecha_transaccion = $conn->real_escape_string($_POST['fecha_transaccion'] ?? '');
    $tipo_transaccion = $conn->real_escape_string($_POST['id_tipo_transaccion'] ?? '');
    $monto = $_POST['monto'] ?? '';
    $categoria_financiera = $conn->real_escape_string($_POST['id_categoria_financiera'] ?? '');
    $cuenta_bancaria = $conn->real_escape_string($_POST['id_cuenta'] ?? '');
    $nuevo_cuenta = $conn->real_escape_string($_POST['newCuentaBancaria'] ?? '');
    $metodo_pago = $conn->real_escape_string($_POST['id_metodo_pago_cobro'] ?? '');
    $descripcion = $conn->real_escape_string($_POST['descripcion'] ?? '');
    $relacionado_con = $conn->real_escape_string($_POST['relacionado_con'] ?? '');
    $comprobante_url = $conn->real_escape_string($_POST['comprobante_url'] ?? '');

    // Validar campos obligatorios
    if (empty($fecha_transaccion) || empty($tipo_transaccion) || empty($monto) || empty($categoria_financiera) || empty($cuenta_bancaria) || empty($metodo_pago)) {
        die("Faltan datos obligatorios.");
    }

    // Validar monto numérico y positivo
    if (!is_numeric($monto) || floatval($monto) <= 0) {
        die("Monto inválido.");
    }

    // Si seleccionó agregar nueva cuenta bancaria, usar ese nombre
    if ($cuenta_bancaria === 'new_account') {
        if (empty($nuevo_cuenta)) {
            die("Debe ingresar el nombre de la nueva cuenta bancaria.");
        }
        // Aquí podrías insertar la nueva cuenta en la tabla de cuentas bancarias y obtener su ID
        // Por simplicidad, asumiremos que el nombre es el ID
        $cuenta_bancaria = $nuevo_cuenta;
        // Opcional: insertar en tabla cuentas_bancarias
        /*
        $insertCuenta = $conn->query("INSERT INTO cuentas_bancarias (nombre_cuenta) VALUES ('$nuevo_cuenta')");
        if ($insertCuenta) {
            $cuenta_bancaria = $conn->insert_id;
        } else {
            die("Error al agregar nueva cuenta bancaria: " . $conn->error);
        }
        */
    }

    // Insertar la transacción
    $sql = "INSERT INTO transacciones_financieras 
            (fecha_transaccion, id_tipo_transaccion, monto, id_categoria_financiera, id_cuenta, id_metodo_pago_cobro, descripcion, relacionado_con, comprobante_url)
            VALUES 
            ('$fecha_transaccion', '$tipo_transaccion', '$monto', '$categoria_financiera', '$cuenta_bancaria', '$metodo_pago', '$descripcion', '$relacionado_con', '$comprobante_url')";

    if ($conn->query($sql) === TRUE) {
        echo "Transacción guardada correctamente.";
    } else {
        echo "Error: " . $conn->error;
    }
} else {
    echo "Método no permitido.";
}

$conn->close();
?>