<?php
require_once 'conexion.php';
header('Content-Type: application/json; charset=utf-8');

if (!isset($_SESSION['dni'])) {
    echo json_encode(['logueado' => false]);
    exit;
}

$dni = $_SESSION['dni'];

$stmt = $pdo->prepare('SELECT dni, nombre, email, foto_perfil, rol FROM Cliente WHERE dni = ? LIMIT 1');
$stmt->execute([$dni]);
$cliente = $stmt->fetch();

if (!$cliente) {
    echo json_encode(['logueado' => false]);
    exit;
}

$_SESSION['rol'] = $cliente['rol'] ?? 'cliente';

$stmtSub = $pdo->prepare('
    SELECT s.*, t.plan, t.precio
    FROM Suscripcion s
    LEFT JOIN Tarifa t ON s.id_tarifa = t.id_tarifa
    WHERE s.dni = ?
    ORDER BY s.fecha_inicio DESC
    LIMIT 1
');
$stmtSub->execute([$dni]);
$sub = $stmtSub->fetch();

$stmtEq = $pdo->prepare('SELECT * FROM Dispositivo WHERE dni = ?');
$stmtEq->execute([$dni]);
$equiposRaw = $stmtEq->fetchAll();

$equipos = array_map(function ($eq) {
    return [
        'id_equipo'         => $eq['id_dispositivo'] ?? $eq['id_equipo'] ?? $eq['id'] ?? 0,
        'nombre_equipo'     => $eq['nombre_equipo'] ?? 'Equipo',
        'sistema_operativo' => $eq['sistema_operativo'] ?? 'Desconocido',
        'estado'            => $eq['estado'] ?? 'Protegido'
    ];
}, $equiposRaw);

$stmtNotif = $pdo->prepare('
    SELECT id_notificacion, mensaje, fecha, leida
    FROM Notificacion
    WHERE dni = ?
    ORDER BY fecha DESC, id_notificacion DESC
');
$stmtNotif->execute([$dni]);
$notificaciones = $stmtNotif->fetchAll();

$informes = [];
try {
    $stmtInformes = $pdo->prepare('
        SELECT id_informe, titulo, nombre_archivo, origen_honeypot, tamano_bytes, fecha_generacion
        FROM Informe_Honeypot
        WHERE dni = ? OR dni IS NULL
        ORDER BY fecha_generacion DESC, id_informe DESC
    ');
    $stmtInformes->execute([$dni]);
    $informes = $stmtInformes->fetchAll();
} catch (PDOException $e) {
    $informes = [];
}

echo json_encode([
    'logueado'          => true,
    'dni'               => $cliente['dni'],
    'nombre'            => $cliente['nombre'],
    'email'             => $cliente['email'],
    'rol'               => $_SESSION['rol'],
    'foto_perfil'       => $cliente['foto_perfil'] ?? null,
    'tiene_suscripcion' => (bool)$sub,
    'plan_actual'       => $sub ? ($sub['plan'] ?? 'Plan Activo') : 'Sin suscripción activa',
    'fecha_suscripcion' => $sub['fecha_inicio'] ?? null,
    'equipos'           => $equipos,
    'notificaciones'    => $notificaciones,
    'informes'          => $informes
]);