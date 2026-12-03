# TPearl — Sistema de Seguridad y Ransomware

Aplicación web para la gestión de suscripciones, dispositivos protegidos, alertas de seguridad y administración de clientes.

## Requisitos
- XAMPP (Apache + PHP 8.x + MariaDB/MySQL)

## Puesta en marcha
1. Clona este repositorio dentro de la carpeta `htdocs` (o enlázalo en tu servidor Apache).
2. Copia `PHP/conexion.example.php` a `PHP/conexion.php` y configura tus credenciales de MariaDB.
3. Crea la base de datos `seguridad_db` e importa `SQL/seguridad_db.sql`.
4. Abre `http://localhost/TPEARL-WEB-DEFINITIVA/HTML/index.html` en tu navegador.