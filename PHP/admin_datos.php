<?php
require_once 'conexion.php';
header('Content-Type: application/json; charset=utf-8');

if (!isset($_SESSION['dni']) || ($_SESSION['rol'] ?? 'cliente') !== 'admin') {
    http_response_code(403);
    echo json_encode(['autorizado' => false, 'mensaje' => 'Acceso denegado.']);
    exit;
}

// 1. Clientes con su suscripción activa
$stmtClientes = $pdo->query("
    SELECT c.dni, c.nombre, c.email, c.rol,
           COALESCE(t.plan, 'Sin plan') AS plan_actual,
           s.estado AS estado_sub
    FROM Cliente c
    LEFT JOIN Suscripcion s ON c.dni = s.dni AND s.estado = 'Activa'
    LEFT JOIN Tarifa t ON s.id_tarifa = t.id_tarifa
    ORDER BY c.rol DESC, c.nombre ASC
");
$clientes = $stmtClientes->fetchAll();

// 2. Todos los dispositivos registrados
$stmtEquipos = $pdo->query("
    SELECT d.id_dispositivo, d.dni, c.nombre AS propietario,
           d.nombre_equipo, d.sistema_operativo, d.inicio_sesion
    FROM Dispositivo d
    LEFT JOIN Cliente c ON d.dni = c.dni
    ORDER BY d.inicio_sesion DESC
");
$equipos = $stmtEquipos->fetchAll();

// 3. Últimas alertas / logs de ataque
$ataques = [];
try {
    $stmtAtaques = $pdo->query("SELECT * FROM Ataque_Log ORDER BY 1 DESC LIMIT 20");
    $ataques = $stmtAtaques->fetchAll();
} catch (PDOException $e) {
    $ataques = [];
}

// 4. Consultas de soporte recibidas
$soportes = [];
try {
    $stmtSoporte = $pdo->query("
        SELECT id_soporte, dni, nombre, email, mensaje, respuesta, fecha, fecha_respuesta
        FROM Soporte
        ORDER BY (respuesta IS NOT NULL) ASC, fecha DESC, id_soporte DESC
    ");
    $soportes = $stmtSoporte->fetchAll();
} catch (PDOException $e) {
    $soportes = [];
}

// 5. Informes PDF recibidos desde el Honeypot
$informes = [];
try {
    $stmtInformes = $pdo->query("
        SELECT i.id_informe, i.dni, c.nombre AS nombre_cliente,
               i.titulo, i.nombre_archivo, i.origen_honeypot,
               i.tamano_bytes, i.fecha_generacion
        FROM Informe_Honeypot i
        LEFT JOIN Cliente c ON i.dni = c.dni
        ORDER BY i.fecha_generacion DESC, i.id_informe DESC
    ");
    $informes = $stmtInformes->fetchAll();
} catch (PDOException $e) {
    $informes = [];
}

// 6. Estadísticas generales
$totalClientes = count($clientes);
$totalEquipos  = count($equipos);
$subsActivas   = count(array_filter($clientes, fn($c) => $c['estado_sub'] === 'Activa'));

echo json_encode([
    'autorizado' => true,
    'resumen' => [
        'total_clientes' => $totalClientes,
        'total_equipos'  => $totalEquipos,
        'subs_activas'   => $subsActivas,
        'total_ataques'  => count($ataques),
        'total_informes' => count($informes)
    ],
    'clientes' => $clientes,
    'equipos'  => $equipos,
    'ataques'  => $ataques,
    'soportes' => $soportes,
    'informes' => $informes
]);