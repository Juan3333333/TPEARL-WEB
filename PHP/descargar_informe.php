<?php
require_once 'conexion.php';

if (!isset($_SESSION['dni'])) {
    http_response_code(403);
    exit('Acceso denegado. Debes iniciar sesión.');
}

$idInforme = (int)($_GET['id'] ?? 0);
$modo      = ($_GET['modo'] ?? 'descargar') === 'ver' ? 'inline' : 'attachment';
$esAdmin   = ($_SESSION['rol'] ?? 'cliente') === 'admin';

if ($idInforme <= 0) {
    http_response_code(400);
    exit('ID de informe no válido.');
}

$stmt = $pdo->prepare('SELECT * FROM Informe_Honeypot WHERE id_informe = ? LIMIT 1');
$stmt->execute([$idInforme]);
$informe = $stmt->fetch();

if (!$informe) {
    http_response_code(404);
    exit('Informe no encontrado.');
}

// Control de permisos: admin accede a todos; cliente solo a los suyos o generales (dni NULL)
if (!$esAdmin && $informe['dni'] !== null && $informe['dni'] !== $_SESSION['dni']) {
    http_response_code(403);
    exit('No tienes permiso para acceder a este informe.');
}

$rutaCompleta = dirname(__DIR__) . '/' . $informe['ruta_relativa'];
if (!is_file($rutaCompleta)) {
    http_response_code(404);
    exit('El archivo PDF no existe en el servidor.');
}

// Limpiar el buffer de salida para no corromper el binario del PDF
if (ob_get_level()) {
    ob_end_clean();
}

$nombreSeguro = preg_replace('/[^a-zA-Z0-9._-]/', '_', basename($informe['nombre_archivo']));

header('Content-Type: application/pdf');
header('Content-Disposition: ' . $modo . '; filename="' . $nombreSeguro . '"');
header('Content-Length: ' . filesize($rutaCompleta));
header('Cache-Control: private, max-age=0, must-revalidate');

readfile($rutaCompleta);
exit;