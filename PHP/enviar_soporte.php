<?php
require_once 'conexion.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    redirigir('../HTML/index.html');
}

$dni     = $_SESSION['dni'] ?? null;
$nombre  = trim($_POST['nombre'] ?? ($_SESSION['nombre'] ?? ''));
$email   = strtolower(trim($_POST['email'] ?? ($_SESSION['email'] ?? '')));
$mensaje = trim($_POST['mensaje'] ?? '');

if ($nombre === '' || $email === '' || $mensaje === '') {
    $_SESSION['notificacion'] = 'Por favor, completa todos los campos del formulario de soporte.';
    redirigir('../HTML/index.html');
}

// 1. Guardar la consulta en la tabla Soporte
$stmt = $pdo->prepare('INSERT INTO Soporte (dni, nombre, email, mensaje, fecha) VALUES (?, ?, ?, ?, NOW())');
$stmt->execute([$dni, $nombre, $email, $mensaje]);

// 2. Avisar a los administradores en su bandeja de notificaciones
$admins = $pdo->query("SELECT dni FROM Cliente WHERE rol = 'admin'")->fetchAll(PDO::FETCH_COLUMN);
$avisoAdmin = "[SOPORTE] $nombre ($email): " . mb_strimwidth($mensaje, 0, 90, '...');
foreach ($admins as $dniAdmin) {
    registrarNotificacion($pdo, $dniAdmin, $avisoAdmin);
}

// 3. Confirmar al usuario si tiene sesión iniciada
if ($dni) {
    $_SESSION['notificacion'] = 'Tu consulta de soporte se ha enviado correctamente.';
}

redirigir('../HTML/index.html');