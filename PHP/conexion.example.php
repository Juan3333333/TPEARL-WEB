<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$host = '127.0.0.1';
$db   = 'seguridad_db';
$user = 'TU_USUARIO_MYSQL';
$pass = 'TU_CONTRASENA_MYSQL';
$charset = 'utf8mb4';
