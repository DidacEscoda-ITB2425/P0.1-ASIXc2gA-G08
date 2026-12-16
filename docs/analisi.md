# Análisis

> Pendiente de completar en el sprint 1.

## Qué es extagram
Aplicación PHP con dos scripts: `extagram.php` (formulario + listado de posts) y `upload.php` (guarda la imagen y el post). Usa MySQL para los posts y una carpeta `uploads/` para las imágenes.

## Requisitos
- Publicar un texto con una imagen y verlo en la portada.
- Alta disponibilidad de la parte que ejecuta `extagram.php` (S2/S3).
- Separar subidas (S4), imágenes (S5), estáticos (S6) y base de datos (S7).
- Fuera de alcance (P0.2): seguridad, caída de la BBDD o del servidor de imágenes.

## Decisiones técnicas
| Decisión | Motivo |
|---|---|
| NGINX + PHP-FPM en lugar de Apache | La misma configuración sirve después en Docker |
| Ubuntu Server 26.04 LTS en IsardVDI | Entorno del centro, acceso por VPN WireGuard |
| HTTPS autofirmado para `extagram.itb` y `*.extagram.itb` | El código carga recursos desde `https://static...` y `https://storage...` |

## Riesgos identificados
- La imagen `php:fpm` no trae `mysqli`.
- Límites de subida de NGINX y PHP demasiado bajos por defecto.
- Permisos de `uploads/` (debe ser de `www-data`).
- Puertos ocupados por los servicios nativos del sprint 1 al pasar a Docker.
