-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 01-01-2024 a las 00:00:00
-- Versión del servidor: 10.4.28-MariaDB
-- Versión de PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `el_paladar_db`
--
CREATE DATABASE IF NOT EXISTS `el_paladar_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `el_paladar_db`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias_financieras`
--

CREATE TABLE `categorias_financieras` (
  `id_categoria_financiera` VARCHAR(10) NOT NULL,
  `nombre_categoria` VARCHAR(100) NOT NULL,
  `tipo_movimiento` ENUM('Ingreso','Egreso') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias_financieras`
--

INSERT INTO `categorias_financieras` (`id_categoria_financiera`, `nombre_categoria`, `tipo_movimiento`) VALUES
('CF01', 'Ventas', 'Ingreso'),
('CF02', 'Salarios', 'Egreso'),
('CF03', 'Suministros', 'Egreso'),
('CF04', 'Alquiler', 'Egreso'),
('CF05', 'Servicios Públicos', 'Egreso'),
('CF06', 'Marketing', 'Egreso'),
('CF07', 'Mantenimiento', 'Egreso'),
('CF08', 'Impuestos', 'Egreso'),
('CF09', 'Propinas', 'Ingreso');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias_ingredientes`
--

CREATE TABLE `categorias_ingredientes` (
  `id_categoria_ingrediente` VARCHAR(10) NOT NULL,
  `nombre_categoria` VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias_ingredientes`
--

INSERT INTO `categorias_ingredientes` (`id_categoria_ingrediente`, `nombre_categoria`) VALUES
('CI01', 'Verduras'),
('CI02', 'Carnes'),
('CI03', 'Lácteos'),
('CI04', 'Bebidas'),
('CI05', 'Granos'),
('CI06', 'Especias'),
('CI07', 'Salsas');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `condiciones_pago`
--

CREATE TABLE `condiciones_pago` (
  `id_condicion_pago` VARCHAR(10) NOT NULL,
  `descripcion` VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `condiciones_pago`
--

INSERT INTO `condiciones_pago` (`id_condicion_pago`, `descripcion`) VALUES
('CP01', 'Contado'),
('CP02', '15 días'),
('CP03', '30 días'),
('CP04', '60 días'),
('CP05', 'Crédito');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuentas_bancarias`
--

CREATE TABLE `cuentas_bancarias` (
  `id_cuenta` VARCHAR(10) NOT NULL,
  `nombre_banco` VARCHAR(100) NOT NULL,
  `numero_cuenta` VARCHAR(50) NOT NULL,
  `saldo` DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cuentas_bancarias`
--

INSERT INTO `cuentas_bancarias` (`id_cuenta`, `nombre_banco`, `numero_cuenta`, `saldo`) VALUES
('CB01', 'Banco Principal', '123456789', 10000.00),
('CB02', 'Caja Chica', 'N/A', 500.00),
('CB03', 'Cuenta de Ahorros', '987654321', 2500.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_orden_compra`
--

CREATE TABLE `detalle_orden_compra` (
  `id_detalle_oc` VARCHAR(10) NOT NULL,
  `id_orden` VARCHAR(10) NOT NULL,
  `id_producto_suministrado` VARCHAR(10) NOT NULL,
  `cantidad` DECIMAL(10,2) NOT NULL,
  `precio_unitario` DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_orden_compra`
--

INSERT INTO `detalle_orden_compra` (`id_detalle_oc`, `id_orden`, `id_producto_suministrado`, `cantidad`, `precio_unitario`) VALUES
('DOC01', 'OC001', 'PS001', 20.00, 2.50);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_receta`
--

CREATE TABLE `detalle_receta` (
  `id_detalle_receta` VARCHAR(10) NOT NULL,
  `id_receta` VARCHAR(10) NOT NULL,
  `id_ingrediente` VARCHAR(10) NOT NULL,
  `cantidad` DECIMAL(10,2) NOT NULL,
  `unidad_medida` VARCHAR(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_receta`
--

INSERT INTO `detalle_receta` (`id_detalle_receta`, `id_receta`, `id_ingrediente`, `cantidad`, `unidad_medida`) VALUES
('DR01', 'R001', 'I001', 0.50, 'kg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `id_empleado` VARCHAR(10) NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `apellido` VARCHAR(100) NOT NULL,
  `email` VARCHAR(100) DEFAULT NULL,
  `telefono` VARCHAR(20) DEFAULT NULL,
  `id_rol` VARCHAR(10) NOT NULL,
  `salario` DECIMAL(10,2) DEFAULT NULL,
  `fecha_contratacion` DATE DEFAULT NULL,
  `fecha_nacimiento` DATE DEFAULT NULL,
  `direccion` VARCHAR(255) DEFAULT NULL,
  `contacto_emergencia_nombre` VARCHAR(100) DEFAULT NULL,
  `contacto_emergencia_telefono` VARCHAR(20) DEFAULT NULL,
  `estado_empleo` ENUM('Activo','Inactivo','Licencia','Renuncia','Despido') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`id_empleado`, `nombre`, `apellido`, `email`, `telefono`, `id_rol`, `salario`, `fecha_contratacion`, `fecha_nacimiento`, `direccion`, `contacto_emergencia_nombre`, `contacto_emergencia_telefono`, `estado_empleo`) VALUES
('E001', 'Carlos', 'Ruiz', 'carlos@elpaladar.com', '555-9876', 'R01', 3000.00, '2022-01-15', '1985-05-20', 'Av. Siempre Viva 742', 'Laura Ruiz', '555-1122', 'Activo'),
('E002', 'Ana', 'López', 'ana@elpaladar.com', '555-1234', 'R02', 1500.00, '2022-03-01', '1990-11-10', 'Calle Falsa 123', 'Pedro López', '555-2233', 'Activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `entradas_inventario`
--

CREATE TABLE `entradas_inventario` (
  `id_entrada` VARCHAR(10) NOT NULL,
  `id_ingrediente` VARCHAR(10) NOT NULL,
  `cantidad` DECIMAL(10,2) NOT NULL,
  `fecha_entrada` DATETIME NOT NULL,
  `id_proveedor` VARCHAR(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `entradas_inventario`
--

INSERT INTO `entradas_inventario` (`id_entrada`, `id_ingrediente`, `cantidad`, `fecha_entrada`, `id_proveedor`) VALUES
('EI01', 'I001', 5.00, '2023-10-20 00:00:00', 'PR001');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estados_reserva`
--

CREATE TABLE `estados_reserva` (
  `id_estado` VARCHAR(10) NOT NULL,
  `nombre_estado` VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estados_reserva`
--

INSERT INTO `estados_reserva` (`id_estado`, `nombre_estado`) VALUES
('ER01', 'Pendiente'),
('ER02', 'Confirmada'),
('ER03', 'Cancelada'),
('ER04', 'Completada');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `frecuencias_entrega`
--

CREATE TABLE `frecuencias_entrega` (
  `id_frecuencia` VARCHAR(10) NOT NULL,
  `descripcion` VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `frecuencias_entrega`
--

INSERT INTO `frecuencias_entrega` (`id_frecuencia`, `descripcion`) VALUES
('FE01', 'Diario'),
('FE02', 'Semanal'),
('FE03', 'Quincenal'),
('FE04', 'Mensual'),
('FE05', 'Bajo Demanda');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ingredientes`
--

CREATE TABLE `ingredientes` (
  `id_ingrediente` VARCHAR(10) NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `id_categoria_ingrediente` VARCHAR(10) NOT NULL,
  `unidad_medida` VARCHAR(20) NOT NULL,
  `stock_actual` DECIMAL(10,2) NOT NULL,
  `stock_minimo` DECIMAL(10,2) NOT NULL,
  `costo_unitario` DECIMAL(10,2) NOT NULL,
  `fecha_caducidad` DATE DEFAULT NULL,
  `ubicacion_almacenamiento` VARCHAR(100) DEFAULT NULL,
  `id_proveedor_principal` VARCHAR(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ingredientes`
--

INSERT INTO `ingredientes` (`id_ingrediente`, `nombre`, `id_categoria_ingrediente`, `unidad_medida`, `stock_actual`, `stock_minimo`, `costo_unitario`, `fecha_caducidad`, `ubicacion_almacenamiento`, `id_proveedor_principal`) VALUES
('I001', 'Tomates', 'CI01', 'kg', 10.00, 2.00, 1.50, '2023-11-30', 'Refrigerador A, Estante 2', 'PR001'),
('I002', 'Lechuga', 'CI01', 'unidad', 5.00, 1.00, 0.80, '2023-11-10', 'Refrigerador A, Estante 1', 'PR001');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `metodos_pago_cobro`
--

CREATE TABLE `metodos_pago_cobro` (
  `id_metodo` VARCHAR(10) NOT NULL,
  `nombre_metodo` VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `metodos_pago_cobro`
--

INSERT INTO `metodos_pago_cobro` (`id_metodo`, `nombre_metodo`) VALUES
('MP01', 'Efectivo'),
('MP02', 'Tarjeta de Crédito'),
('MP03', 'Tarjeta de Débito'),
('MP04', 'Transferencia Bancaria'),
('MP05', 'Cheque'),
('MP06', 'App de Pago');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ordenes_compra`
--

CREATE TABLE `ordenes_compra` (
  `id_orden` VARCHAR(10) NOT NULL,
  `id_proveedor` VARCHAR(10) NOT NULL,
  `fecha_pedido` DATE NOT NULL,
  `total` DECIMAL(10,2) NOT NULL,
  `estado` ENUM('Pendiente','Enviado','Entregado','Cancelado') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ordenes_compra`
--

INSERT INTO `ordenes_compra` (`id_orden`, `id_proveedor`, `fecha_pedido`, `total`, `estado`) VALUES
('OC001', 'PR001', '2023-10-25', 50.00, 'Entregado');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pagos_salarios`
--

CREATE TABLE `pagos_salarios` (
  `id_pago_salario` VARCHAR(10) NOT NULL,
  `id_empleado` VARCHAR(10) NOT NULL,
  `monto` DECIMAL(10,2) NOT NULL,
  `fecha_pago` DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pagos_salarios`
--

INSERT INTO `pagos_salarios` (`id_pago_salario`, `id_empleado`, `monto`, `fecha_pago`) VALUES
('PS01', 'E001', 3000.00, '2023-10-30');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos_suministrados`
--

CREATE TABLE `productos_suministrados` (
  `id_producto_suministrado` VARCHAR(10) NOT NULL,
  `id_proveedor` VARCHAR(10) NOT NULL,
  `nombre_producto` VARCHAR(100) NOT NULL,
  `precio` DECIMAL(10,2) NOT NULL,
  `unidad_medida` VARCHAR(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos_suministrados`
--

INSERT INTO `productos_suministrados` (`id_producto_suministrado`, `id_proveedor`, `nombre_producto`, `precio`, `unidad_medida`) VALUES
('PS001', 'PR001', 'Tomates Cherry', 2.50, 'kg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedores`
--

CREATE TABLE `proveedores` (
  `id_proveedor` VARCHAR(10) NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `persona_contacto` VARCHAR(100) DEFAULT NULL,
  `telefono` VARCHAR(20) DEFAULT NULL,
  `email` VARCHAR(100) DEFAULT NULL,
  `direccion` VARCHAR(255) DEFAULT NULL,
  `id_condicion_pago` VARCHAR(10) NOT NULL,
  `id_frecuencia_entrega` VARCHAR(10) NOT NULL,
  `notas_internas` TEXT DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedores`
--

INSERT INTO `proveedores` (`id_proveedor`, `nombre`, `persona_contacto`, `telefono`, `email`, `direccion`, `id_condicion_pago`, `id_frecuencia_entrega`, `notas_internas`) VALUES
('PR001', 'Distribuidora Alimentos Frescos', 'Juan Pérez', '555-9876', 'contacto@distribuidora.com', 'Av. Central 456', 'CP03', 'FE02', 'Buen servicio, precios competitivos.');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recetas`
--

CREATE TABLE `recetas` (
  `id_receta` VARCHAR(10) NOT NULL,
  `nombre_receta` VARCHAR(100) NOT NULL,
  `descripcion` TEXT DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `recetas`
--

INSERT INTO `recetas` (`id_receta`, `nombre_receta`, `descripcion`) VALUES
('R001', 'Pasta Carbonara', 'Receta clásica italiana');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reservas`
--

CREATE TABLE `reservas` (
  `id_reserva` INT(11) NOT NULL,
  `nombre_cliente` VARCHAR(100) NOT NULL,
  `email_cliente` VARCHAR(100) NOT NULL,
  `telefono_cliente` VARCHAR(20) NOT NULL,
  `direccion_cliente` VARCHAR(255) DEFAULT NULL,
  `preferencias_alimenticias` TEXT DEFAULT NULL,
  `fecha_reserva` DATE NOT NULL,
  `hora_reserva` TIME NOT NULL,
  `numero_personas` INT(11) NOT NULL,
  `duracion_estimada_horas` INT(11) DEFAULT NULL,
  `tipo_reserva` VARCHAR(50) DEFAULT NULL,
  `ubicacion_preferida` VARCHAR(50) DEFAULT NULL,
  `mesa_especifica` VARCHAR(50) DEFAULT NULL,
  `requerimientos_especiales` TEXT DEFAULT NULL,
  `tipo_celebracion` VARCHAR(50) DEFAULT NULL,
  `nombre_homenajeado` VARCHAR(100) DEFAULT NULL,
  `mensaje_personalizado` TEXT DEFAULT NULL,
  `servicios_adicionales` VARCHAR(255) DEFAULT NULL,
  `deposito_requerido` VARCHAR(50) DEFAULT NULL,
  `metodo_pago_preferido` VARCHAR(50) DEFAULT NULL,
  `recordatorio_preferido` VARCHAR(50) DEFAULT NULL,
  `aceptar_politicas` TINYINT(1) NOT NULL,
  `como_se_entero` VARCHAR(50) DEFAULT NULL,
  `autorizacion_marketing` TINYINT(1) DEFAULT NULL,
  `fecha_creacion` DATETIME DEFAULT current_timestamp(),
  `id_estado_reserva` VARCHAR(10) NOT NULL DEFAULT 'ER01'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reservas`
--

INSERT INTO `reservas` (`id_reserva`, `nombre_cliente`, `email_cliente`, `telefono_cliente`, `direccion_cliente`, `preferencias_alimenticias`, `fecha_reserva`, `hora_reserva`, `numero_personas`, `duracion_estimada_horas`, `tipo_reserva`, `ubicacion_preferida`, `mesa_especifica`, `requerimientos_especiales`, `tipo_celebracion`, `nombre_homenajeado`, `mensaje_personalizado`, `servicios_adicionales`, `deposito_requerido`, `metodo_pago_preferido`, `recordatorio_preferido`, `aceptar_politicas`, `como_se_entero`, `autorizacion_marketing`, `fecha_creacion`, `id_estado_reserva`) VALUES
(1, 'Juan Pérez', 'juan.perez@example.com', '+1 234 567 890', 'Calle Falsa 123', 'Vegetariano', '2024-01-15', '20:00:00', 4, 2, 'cenaNormal', 'ventana', NULL, NULL, NULL, NULL, NULL, NULL, 'No requerido para esta reserva', NULL, 'email', 1, 'busquedaOnline', 1, '2024-01-01 00:00:00', 'ER01');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reviews`
--

CREATE TABLE `reviews` (
  `id_review` INT(11) NOT NULL,
  `texto_review` TEXT NOT NULL,
  `autor` VARCHAR(100) DEFAULT 'Cliente Anónimo',
  `fecha_review` DATETIME DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reviews`
--

INSERT INTO `reviews` (`id_review`, `texto_review`, `autor`, `fecha_review`) VALUES
(1, 'La mejor comida que he probado en años. Ambiente acogedor y excelente atención. Cada plato es una obra de arte culinaria.', 'Laura M., Cliente habitual', '2024-01-01 00:00:00'),
(2, 'Perfecto para celebraciones. Volveremos pronto. La atención al detalle y el servicio son excepcionales.', 'Jorge P., Cliente frecuente', '2024-01-01 00:00:00'),
(3, 'Trabajar aquí ha sido la mejor decisión de mi carrera. Aprendemos constantemente y creamos experiencias memorables.', 'Ana Martínez, Chef Ejecutiva', '2024-01-01 00:00:00'),
(4, 'Como sommelier, me enorgullece nuestra selección de vinos. Cada maridaje es cuidadosamente planeado.', 'Roberto Sánchez, Sommelier', '2024-01-01 00:00:00'),
(5, 'El ambiente perfecto para cenas con amigos. Porciones generosas y sabores auténticos.', 'Carlos R., Crítico gastronómico', '2024-01-01 00:00:00'),
(6, 'He organizado varios eventos aquí y siempre superan expectativas. Flexibilidad y calidad incomparables.', 'María G., Ejecutiva de marketing', '2024-01-01 00:00:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id_rol` VARCHAR(10) NOT NULL,
  `nombre_rol` VARCHAR(50) NOT NULL,
  `descripcion` TEXT DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id_rol`, `nombre_rol`, `descripcion`) VALUES
('R01', 'Chef', 'Encargado de la cocina'),
('R02', 'Mesero', 'Atención al cliente'),
('R03', 'Gerente', 'Supervisión general del restaurante'),
('R04', 'Administrador', 'Gestión de sistemas y finanzas'),
('R05', 'Cocinero', 'Asistencia en la preparación de alimentos'),
('R06', 'Barista', 'Preparación de bebidas y cafés'),
('R07', 'Limpieza', 'Mantenimiento de la higiene del local');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `salidas_inventario`
--

CREATE TABLE `salidas_inventario` (
  `id_salida` VARCHAR(10) NOT NULL,
  `id_ingrediente` VARCHAR(10) NOT NULL,
  `cantidad` DECIMAL(10,2) NOT NULL,
  `fecha_salida` DATETIME NOT NULL,
  `motivo` VARCHAR(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `salidas_inventario`
--

INSERT INTO `salidas_inventario` (`id_salida`, `id_ingrediente`, `cantidad`, `fecha_salida`, `motivo`) VALUES
('SI01', 'I001', 1.00, '2023-10-26 00:00:00', 'Uso en Receta');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `solicitudes_dias_libres`
--

CREATE TABLE `solicitudes_dias_libres` (
  `id_solicitud` VARCHAR(10) NOT NULL,
  `id_empleado` VARCHAR(10) NOT NULL,
  `fecha_inicio` DATE NOT NULL,
  `fecha_fin` DATE NOT NULL,
  `estado` ENUM('Pendiente','Aprobada','Rechazada') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `solicitudes_dias_libres`
--

INSERT INTO `solicitudes_dias_libres` (`id_solicitud`, `id_empleado`, `fecha_inicio`, `fecha_fin`, `estado`) VALUES
('SD01', 'E002', '2023-12-24', '2023-12-26', 'Pendiente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipos_transaccion`
--

CREATE TABLE `tipos_transaccion` (
  `id_tipo_transaccion` VARCHAR(10) NOT NULL,
  `nombre_tipo` VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipos_transaccion`
--

INSERT INTO `tipos_transaccion` (`id_tipo_transaccion`, `nombre_tipo`) VALUES
('TT01', 'Ingreso'),
('TT02', 'Egreso');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `transacciones_financieras`
--

CREATE TABLE `transacciones_financieras` (
  `id_transaccion` VARCHAR(10) NOT NULL,
  `fecha_transaccion` DATETIME NOT NULL,
  `id_tipo_transaccion` VARCHAR(10) NOT NULL,
  `monto` DECIMAL(10,2) NOT NULL,
  `id_categoria_financiera` VARCHAR(10) NOT NULL,
  `id_cuenta` VARCHAR(10) DEFAULT NULL,
  `id_metodo_pago_cobro` VARCHAR(10) NOT NULL,
  `descripcion` TEXT DEFAULT NULL,
  `relacionado_con` VARCHAR(50) DEFAULT NULL,
  `comprobante_url` VARCHAR(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `transacciones_financieras`
--

INSERT INTO `transacciones_financieras` (`id_transaccion`, `fecha_transaccion`, `id_tipo_transaccion`, `monto`, `id_categoria_financiera`, `id_cuenta`, `id_metodo_pago_cobro`, `descripcion`, `relacionado_con`, `comprobante_url`) VALUES
('T001', '2023-10-26 22:00:00', 'TT01', 150.00, 'CF01', 'CB01', 'MP02', 'Venta de pedidos del día', 'Pedido', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `turnos_asignados`
--

CREATE TABLE `turnos_asignados` (
  `id_turno` VARCHAR(10) NOT NULL,
  `id_empleado` VARCHAR(10) NOT NULL,
  `fecha_turno` DATE NOT NULL,
  `hora_inicio` TIME NOT NULL,
  `hora_fin` TIME NOT NULL,
  `notas_turno` TEXT DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `turnos_asignados`
--

INSERT INTO `turnos_asignados` (`id_turno`, `id_empleado`, `fecha_turno`, `hora_inicio`, `hora_fin`, `notas_turno`) VALUES
('T001', 'E001', '2023-11-08', '08:00:00', '16:00:00', 'Turno de apertura'),
('T002', 'E002', '2023-11-08', '12:00:00', '20:00:00', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `unidades_medida`
--

CREATE TABLE `unidades_medida` (
  `id_unidad_medida` VARCHAR(10) NOT NULL,
  `nombre_unidad` VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `unidades_medida`
--

INSERT INTO `unidades_medida` (`id_unidad_medida`, `nombre_unidad`) VALUES
('UM01', 'kg'),
('UM02', 'g'),
('UM03', 'L'),
('UM04', 'ml'),
('UM05', 'unidad'),
('UM06', 'docena'),
('UM07', 'caja');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias_financieras`
--
ALTER TABLE `categorias_financieras`
  ADD PRIMARY KEY (`id_categoria_financiera`);

--
-- Indices de la tabla `categorias_ingredientes`
--
ALTER TABLE `categorias_ingredientes`
  ADD PRIMARY KEY (`id_categoria_ingrediente`);

--
-- Indices de la tabla `condiciones_pago`
--
ALTER TABLE `condiciones_pago`
  ADD PRIMARY KEY (`id_condicion_pago`);

--
-- Indices de la tabla `cuentas_bancarias`
--
ALTER TABLE `cuentas_bancarias`
  ADD PRIMARY KEY (`id_cuenta`);

--
-- Indices de la tabla `detalle_orden_compra`
--
ALTER TABLE `detalle_orden_compra`
  ADD PRIMARY KEY (`id_detalle_oc`),
  ADD KEY `id_orden` (`id_orden`),
  ADD KEY `id_producto_suministrado` (`id_producto_suministrado`);

--
-- Indices de la tabla `detalle_receta`
--
ALTER TABLE `detalle_receta`
  ADD PRIMARY KEY (`id_detalle_receta`),
  ADD KEY `id_receta` (`id_receta`),
  ADD KEY `id_ingrediente` (`id_ingrediente`);

--
-- Indices de la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD PRIMARY KEY (`id_empleado`),
  ADD KEY `id_rol` (`id_rol`);

--
-- Indices de la tabla `entradas_inventario`
--
ALTER TABLE `entradas_inventario`
  ADD PRIMARY KEY (`id_entrada`),
  ADD KEY `id_ingrediente` (`id_ingrediente`),
  ADD KEY `id_proveedor` (`id_proveedor`);

--
-- Indices de la tabla `estados_reserva`
--
ALTER TABLE `estados_reserva`
  ADD PRIMARY KEY (`id_estado`);

--
-- Indices de la tabla `frecuencias_entrega`
--
ALTER TABLE `frecuencias_entrega`
  ADD PRIMARY KEY (`id_frecuencia`);

--
-- Indices de la tabla `ingredientes`
--
ALTER TABLE `ingredientes`
  ADD PRIMARY KEY (`id_ingrediente`),
  ADD KEY `id_categoria_ingrediente` (`id_categoria_ingrediente`),
  ADD KEY `id_proveedor_principal` (`id_proveedor_principal`);

--
-- Indices de la tabla `metodos_pago_cobro`
--
ALTER TABLE `metodos_pago_cobro`
  ADD PRIMARY KEY (`id_metodo`);

--
-- Indices de la tabla `ordenes_compra`
--
ALTER TABLE `ordenes_compra`
  ADD PRIMARY KEY (`id_orden`),
  ADD KEY `id_proveedor` (`id_proveedor`);

--
-- Indices de la tabla `pagos_salarios`
--
ALTER TABLE `pagos_salarios`
  ADD PRIMARY KEY (`id_pago_salario`),
  ADD KEY `id_empleado` (`id_empleado`);

--
-- Indices de la tabla `productos_suministrados`
--
ALTER TABLE `productos_suministrados`
  ADD PRIMARY KEY (`id_producto_suministrado`),
  ADD KEY `id_proveedor` (`id_proveedor`);

--
-- Indices de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  ADD PRIMARY KEY (`id_proveedor`),
  ADD KEY `id_condicion_pago` (`id_condicion_pago`),
  ADD KEY `id_frecuencia_entrega` (`id_frecuencia_entrega`);

--
-- Indices de la tabla `recetas`
--
ALTER TABLE `recetas`
  ADD PRIMARY KEY (`id_receta`);

--
-- Indices de la tabla `reservas`
--
ALTER TABLE `reservas`
  ADD PRIMARY KEY (`id_reserva`),
  ADD KEY `id_estado_reserva` (`id_estado_reserva`);

--
-- Indices de la tabla `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id_review`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id_rol`);

--
-- Indices de la tabla `salidas_inventario`
--
ALTER TABLE `salidas_inventario`
  ADD PRIMARY KEY (`id_salida`),
  ADD KEY `id_ingrediente` (`id_ingrediente`);

--
-- Indices de la tabla `solicitudes_dias_libres`
--
ALTER TABLE `solicitudes_dias_libres`
  ADD PRIMARY KEY (`id_solicitud`),
  ADD KEY `id_empleado` (`id_empleado`);

--
-- Indices de la tabla `tipos_transaccion`
--
ALTER TABLE `tipos_transaccion`
  ADD PRIMARY KEY (`id_tipo_transaccion`);

--
-- Indices de la tabla `transacciones_financieras`
--
ALTER TABLE `transacciones_financieras`
  ADD PRIMARY KEY (`id_transaccion`),
  ADD KEY `id_tipo_transaccion` (`id_tipo_transaccion`),
  ADD KEY `id_categoria_financiera` (`id_categoria_financiera`),
  ADD KEY `id_cuenta` (`id_cuenta`),
  ADD KEY `id_metodo_pago_cobro` (`id_metodo_pago_cobro`);

--
-- Indices de la tabla `turnos_asignados`
--
ALTER TABLE `turnos_asignados`
  ADD PRIMARY KEY (`id_turno`),
  ADD KEY `id_empleado` (`id_empleado`);

--
-- Indices de la tabla `unidades_medida`
--
ALTER TABLE `unidades_medida`
  ADD PRIMARY KEY (`id_unidad_medida`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `reservas`
--
ALTER TABLE `reservas`
  MODIFY `id_reserva` INT(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id_review` INT(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_orden_compra`
--
ALTER TABLE `detalle_orden_compra`
  ADD CONSTRAINT `detalle_orden_compra_ibfk_1` FOREIGN KEY (`id_orden`) REFERENCES `ordenes_compra` (`id_orden`),
  ADD CONSTRAINT `detalle_orden_compra_ibfk_2` FOREIGN KEY (`id_producto_suministrado`) REFERENCES `productos_suministrados` (`id_producto_suministrado`);

--
-- Filtros para la tabla `detalle_receta`
--
ALTER TABLE `detalle_receta`
  ADD CONSTRAINT `detalle_receta_ibfk_1` FOREIGN KEY (`id_receta`) REFERENCES `recetas` (`id_receta`),
  ADD CONSTRAINT `detalle_receta_ibfk_2` FOREIGN KEY (`id_ingrediente`) REFERENCES `ingredientes` (`id_ingrediente`);

--
-- Filtros para la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD CONSTRAINT `empleados_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`);

--
-- Filtros para la tabla `entradas_inventario`
--
ALTER TABLE `entradas_inventario`
  ADD CONSTRAINT `entradas_inventario_ibfk_1` FOREIGN KEY (`id_ingrediente`) REFERENCES `ingredientes` (`id_ingrediente`),
  ADD CONSTRAINT `entradas_inventario_ibfk_2` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedores` (`id_proveedor`);

--
-- Filtros para la tabla `ingredientes`
--
ALTER TABLE `ingredientes`
  ADD CONSTRAINT `ingredientes_ibfk_1` FOREIGN KEY (`id_categoria_ingrediente`) REFERENCES `categorias_ingredientes` (`id_categoria_ingrediente`),
  ADD CONSTRAINT `ingredientes_ibfk_2` FOREIGN KEY (`id_proveedor_principal`) REFERENCES `proveedores` (`id_proveedor`);

--
-- Filtros para la tabla `ordenes_compra`
--
ALTER TABLE `ordenes_compra`
  ADD CONSTRAINT `ordenes_compra_ibfk_1` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedores` (`id_proveedor`);

--
-- Filtros para la tabla `pagos_salarios`
--
ALTER TABLE `pagos_salarios`
  ADD CONSTRAINT `pagos_salarios_ibfk_1` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`);

--
-- Filtros para la tabla `productos_suministrados`
--
ALTER TABLE `productos_suministrados`
  ADD CONSTRAINT `productos_suministrados_ibfk_1` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedores` (`id_proveedor`);

--
-- Filtros para la tabla `proveedores`
--
ALTER TABLE `proveedores`
  ADD CONSTRAINT `proveedores_ibfk_1` FOREIGN KEY (`id_condicion_pago`) REFERENCES `condiciones_pago` (`id_condicion_pago`),
  ADD CONSTRAINT `proveedores_ibfk_2` FOREIGN KEY (`id_frecuencia_entrega`) REFERENCES `frecuencias_entrega` (`id_frecuencia`);

--
-- Filtros para la tabla `reservas`
--
ALTER TABLE `reservas`
  ADD CONSTRAINT `reservas_ibfk_1` FOREIGN KEY (`id_estado_reserva`) REFERENCES `estados_reserva` (`id_estado`);

--
-- Filtros para la tabla `salidas_inventario`
--
ALTER TABLE `salidas_inventario`
  ADD CONSTRAINT `salidas_inventario_ibfk_1` FOREIGN KEY (`id_ingrediente`) REFERENCES `ingredientes` (`id_ingrediente`);

--
-- Filtros para la tabla `solicitudes_dias_libres`
--
ALTER TABLE `solicitudes_dias_libres`
  ADD CONSTRAINT `solicitudes_dias_libres_ibfk_1` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`);

--
-- Filtros para la tabla `transacciones_financieras`
--
ALTER TABLE `transacciones_financieras`
  ADD CONSTRAINT `transacciones_financieras_ibfk_1` FOREIGN KEY (`id_tipo_transaccion`) REFERENCES `tipos_transaccion` (`id_tipo_transaccion`),
  ADD CONSTRAINT `transacciones_financieras_ibfk_2` FOREIGN KEY (`id_categoria_financiera`) REFERENCES `categorias_financieras` (`id_categoria_financiera`),
  ADD CONSTRAINT `transacciones_financieras_ibfk_3` FOREIGN KEY (`id_cuenta`) REFERENCES `cuentas_bancarias` (`id_cuenta`),
  ADD CONSTRAINT `transacciones_financieras_ibfk_4` FOREIGN KEY (`id_metodo_pago_cobro`) REFERENCES `metodos_pago_cobro` (`id_metodo`);

--
-- Filtros para la tabla `turnos_asignados`
--
ALTER TABLE `turnos_asignados`
  ADD CONSTRAINT `turnos_asignados_ibfk_1` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;