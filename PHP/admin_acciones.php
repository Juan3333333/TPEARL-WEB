<?php
require_once 'conexion.php';

if (!isset($_SESSION['dni']) || ($_SESSION['rol'] ?? 'cliente') !== 'admin') {
    $_SESSION['notificacion'] = 'Acceso denegado. Se requieren permisos de administrador.';
    redirigir('../HTML/index.html');
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    redirigir('../HTML/index.html?vista=admin');
}

$accion = $_POST['accion'] ?? '';

switch ($accion) {
    case 'cambiar_rol':
        $dniObjetivo = trim($_POST['dni'] ?? '');
        $nuevoRol    = ($_POST['nuevo_rol'] ?? '') === 'admin' ? 'admin' : 'cliente';

        if ($dniObjetivo === $_SESSION['dni'] && $nuevoRol !== 'admin') {
            $_SESSION['notificacion'] = 'No puedes quitarte a ti mismo el rol de administrador.';
        } elseif ($dniObjetivo !== '') {
            $stmt = $pdo->prepare('UPDATE Cliente SET rol = ? WHERE dni = ?');
            $stmt->execute([$nuevoRol, $dniObjetivo]);
            $_SESSION['notificacion'] = "Rol de $dniObjetivo actualizado a $nuevoRol.";
        }
        break;

    case 'eliminar_cliente':
        $dniObjetivo = trim($_POST['dni'] ?? '');
        if ($dniObjetivo === $_SESSION['dni']) {
            $_SESSION['notificacion'] = 'No puedes eliminar tu propia cuenta de administrador.';
        } elseif ($dniObjetivo !== '') {
            $pdo->prepare('DELETE FROM Notificacion WHERE dni = ?')->execute([$dniObjetivo]);
            $pdo->prepare('DELETE FROM Dispositivo WHERE dni = ?')->execute([$dniObjetivo]);
            $pdo->prepare('DELETE FROM Suscripcion WHERE dni = ?')->execute([$dniObjetivo]);
            $pdo->prepare('DELETE FROM Cliente WHERE dni = ?')->execute([$dniObjetivo]);
            $_SESSION['notificacion'] = "Usuario $dniObjetivo y registros asociados eliminados.";
        }
        break;

    case 'eliminar_equipo':
        $idEquipo = (int)($_POST['id_dispositivo'] ?? 0);
        if ($idEquipo > 0) {
            $stmt = $pdo->prepare('DELETE FROM Dispositivo WHERE id_dispositivo = ?');
            $stmt->execute([$idEquipo]);
            $_SESSION['notificacion'] = "Dispositivo #$idEquipo eliminado del sistema.";
        }
        break;

    case 'enviar_alerta':
        $destinatario = trim($_POST['destinatario'] ?? 'TODOS');
        $mensaje      = trim($_POST['mensaje'] ?? '');

        if ($mensaje !== '') {
            $textoAlerta = '[ALERTA ADMIN] ' . $mensaje;
            if ($destinatario === 'TODOS') {
                $dnis = $pdo->query('SELECT dni FROM Cliente')->fetchAll(PDO::FETCH_COLUMN);
                foreach ($dnis as $dniDestino) {
                    registrarNotificacion($pdo, $dniDestino, $textoAlerta);
                }
                $_SESSION['notif_ya_guardada'] = true;
                $_SESSION['notificacion'] = 'Alerta enviada a todos los clientes (' . count($dnis) . ').';
            } else {
                registrarNotificacion($pdo, $destinatario, $textoAlerta);
                $_SESSION['notif_ya_guardada'] = true;
                $_SESSION['notificacion'] = "Alerta enviada al usuario $destinatario.";
            }
        }
        break;
}

redirigir('../HTML/index.html?vista=admin');