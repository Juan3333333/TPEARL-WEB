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

        case 'responder_soporte':
        $idSoporte = (int)($_POST['id_soporte'] ?? 0);
        $respuesta = trim($_POST['respuesta'] ?? '');

        if ($idSoporte > 0 && $respuesta !== '') {
            $stmtGet = $pdo->prepare('SELECT dni, nombre, email, mensaje FROM Soporte WHERE id_soporte = ? LIMIT 1');
            $stmtGet->execute([$idSoporte]);
            $consulta = $stmtGet->fetch();

            if ($consulta) {
                $stmtUpd = $pdo->prepare('UPDATE Soporte SET respuesta = ?, fecha_respuesta = NOW() WHERE id_soporte = ?');
                $stmtUpd->execute([$respuesta, $idSoporte]);

                if (!empty($consulta['dni'])) {
                    registrarNotificacion($pdo, $consulta['dni'], '[RESPUESTA SOPORTE] ' . $respuesta);
                }

                $destinatarioEmail = trim($consulta['email']);
                $remitenteEmail    = 'hssuskkd@gmail.com';
                $asunto = '=?UTF-8?B?' . base64_encode("Respuesta de Soporte TPearl - Consulta #$idSoporte") . '?=';

                $cuerpo = "Hola {$consulta['nombre']},\r\n\r\n"
                        . "Hemos respondido a tu consulta de soporte en TPearl.\r\n\r\n"
                        . "Tu consulta:\r\n"
                        . "{$consulta['mensaje']}\r\n\r\n"
                        . "Respuesta del equipo técnico:\r\n"
                        . "$respuesta\r\n\r\n"
                        . "Si necesitas añadir más información, puedes responder directamente a este correo.\r\n\r\n"
                        . "Atentamente,\r\n"
                        . "Equipo de Soporte Técnico - TPearl";

                $messageId = '<tpearl-' . $idSoporte . '-' . time() . '-' . bin2hex(random_bytes(4)) . '@gmail.com>';
                $fechaRfc  = date('r');

                $cabeceras = "From: Soporte TPearl <$remitenteEmail>\r\n"
                           . "Reply-To: $remitenteEmail\r\n"
                           . "Return-Path: $remitenteEmail\r\n"
                           . "Date: $fechaRfc\r\n"
                           . "Message-ID: $messageId\r\n"
                           . "MIME-Version: 1.0\r\n"
                           . "Content-Type: text/plain; charset=UTF-8\r\n"
                           . "Content-Transfer-Encoding: 8bit\r\n";

                $enviadoMail = @mail($destinatarioEmail, $asunto, $cuerpo, $cabeceras, "-f $remitenteEmail");

                $_SESSION['notif_ya_guardada'] = true;
                $_SESSION['notificacion'] = $enviadoMail
                    ? "Respuesta enviada por correo a $destinatarioEmail."
                    : "Respuesta guardada en el sistema (el servidor local no pudo enviar el correo a $destinatarioEmail).";
            }
        }
        break;

    case 'eliminar_soporte':
        $idSoporte = (int)($_POST['id_soporte'] ?? 0);
        if ($idSoporte > 0) {
            $stmt = $pdo->prepare('DELETE FROM Soporte WHERE id_soporte = ?');
            $stmt->execute([$idSoporte]);
            $_SESSION['notificacion'] = "Consulta de soporte #$idSoporte eliminada.";
        }
        break;
}

redirigir('../HTML/index.html?vista=admin');