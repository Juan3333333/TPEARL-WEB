<?php
require_once 'conexion.php';
header('Content-Type: application/json; charset=utf-8');

// Clave compartida entre la VM del honeypot y la web
const HONEYPOT_API_KEY = '3fd9cc65e8451e48fc33324fbcfac829954bc122e05b4e4d';

$apiKeyRecibida = $_SERVER['HTTP_X_API_KEY'] ?? ($_POST['api_key'] ?? '');
if (!hash_equals(HONEYPOT_API_KEY, $apiKeyRecibida)) {
    http_response_code(401);
    echo json_encode(['ok' => false, 'error' => 'API Key inválida']);
    exit;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST' || !isset($_FILES['informe_pdf'])) {
    http_response_code(400);
    echo json_encode(['ok' => false, 'error' => 'Falta el archivo informe_pdf']);
    exit;
}

$archivo = $_FILES['informe_pdf'];
if ($archivo['error'] !== UPLOAD_ERR_OK) {
    http_response_code(400);
    echo json_encode(['ok' => false, 'error' => 'Error en la subida: código ' . $archivo['error']]);
    exit;
}

// Validar que sea realmente un PDF
$finfo = new finfo(FILEINFO_MIME_TYPE);
$mime = $finfo->file($archivo['tmp_name']);
if ($mime !== 'application/pdf') {
    http_response_code(415);
    echo json_encode(['ok' => false, 'error' => 'Solo se admiten archivos PDF']);
    exit;
}

$directorioDestino = dirname(__DIR__) . '/Informes_Honeypot';
if (!is_dir($directorioDestino)) {
    mkdir($directorioDestino, 0750, true);
}

$nombreOriginal = basename($archivo['name']);
$nombreLimpio   = preg_replace('/[^a-zA-Z0-9._-]/', '_', $nombreOriginal);
$nombreGuardado = date('Ymd_His') . '_' . bin2hex(random_bytes(4)) . '_' . $nombreLimpio;
$rutaFisica     = $directorioDestino . '/' . $nombreGuardado;

if (!move_uploaded_file($archivo['tmp_name'], $rutaFisica)) {
    http_response_code(500);
    echo json_encode(['ok' => false, 'error' => 'No se pudo guardar el PDF en el servidor']);
    exit;
}

$titulo         = trim($_POST['titulo'] ?? pathinfo($nombreOriginal, PATHINFO_FILENAME));
$origenHoneypot = trim($_POST['origen'] ?? 'Honeypot VM');
$dniCliente     = trim($_POST['dni'] ?? '');
$dniFinal       = ($dniCliente !== '') ? $dniCliente : null;

$stmt = $pdo->prepare("
    INSERT INTO Informe_Honeypot (dni, titulo, nombre_archivo, ruta_relativa, origen_honeypot, tamano_bytes)
    VALUES (?, ?, ?, ?, ?, ?)
");
$stmt->execute([
    $dniFinal,
    $titulo,
    $nombreOriginal,
    'Informes_Honeypot/' . $nombreGuardado,
    $origenHoneypot,
    filesize($rutaFisica)
]);

// Notificar al cliente si el informe está asociado a un DNI concreto
if ($dniFinal !== null && function_exists('registrarNotificacion')) {
    registrarNotificacion($pdo, $dniFinal, "Nuevo informe técnico del Honeypot disponible: $titulo");
}

echo json_encode([
    'ok' => true,
    'id_informe' => (int)$pdo->lastInsertId(),
    'archivo' => $nombreGuardado
]);