<?php
require_once 'conexion.php';

if (!isset($_SESSION['dni']) || $_SERVER['REQUEST_METHOD'] !== 'POST') {
    redirigir('../HTML/index.html');
}

$dni    = $_SESSION['dni'];
$accion = $_POST['accion'] ?? '';

$cols = $pdo->query('SHOW COLUMNS FROM Dispositivo')->fetchAll(PDO::FETCH_COLUMN);
$colId = in_array('id_dispositivo', $cols) ? 'id_dispositivo' : (in_array('id_equipo', $cols) ? 'id_equipo' : 'id');

if ($accion === 'agregar_equipo') {
    $nombre = trim($_POST['nombre_equipo'] ?? '');
    $so     = trim($_POST['sistema_operativo'] ?? '');

    if ($nombre !== '' && $so !== '') {
        if (in_array('estado', $cols)) {
            $stmt = $pdo->prepare('INSERT INTO Dispositivo (dni, nombre_equipo, sistema_operativo, estado) VALUES (?, ?, ?, ?)');
            $stmt->execute([$dni, $nombre, $so, 'Protegido']);
        } else {
            $stmt = $pdo->prepare('INSERT INTO Dispositivo (dni, nombre_equipo, sistema_operativo) VALUES (?, ?, ?)');
            $stmt->execute([$dni, $nombre, $so]);
        }
        $_SESSION['notificacion'] = "Equipo '$nombre' ($so) añadido correctamente.";
    }
    redirigir('../HTML/index.html?vista=panel');
}

if ($accion === 'eliminar_equipo') {
    $idEquipo = (int)($_POST['id_equipo'] ?? 0);
    if ($idEquipo > 0) {
        $stmt = $pdo->prepare("DELETE FROM Dispositivo WHERE {$colId} = ? AND dni = ?");
        $stmt->execute([$idEquipo, $dni]);
        $_SESSION['notificacion'] = 'Equipo eliminado de tu cuenta.';
    }
    redirigir('../HTML/index.html?vista=panel');
}

redirigir('../HTML/index.html?vista=panel');