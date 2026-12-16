# Arquitectura

![Diagrama de arquitectura](img/diagrama.png)

> Pendiente: exportar el esquema de Packet Tracer a `img/diagrama.png`.

## Descripción

Todo corre en una sola VM de Isard VDI (Ubuntu Server 26.04 LTS), a la que accedemos desde el PC por la VPN WireGuard de Isard.

- **Sprint 1 (MVP):** NGINX + PHP-FPM + MySQL nativos en la misma máquina. Ver [servidors/sprint1-mvp.md](servidors/sprint1-mvp.md).
- **Sprints 2 y 3:** 7 contenedores Docker en una red bridge. S1 es el único con puertos publicados (80/443) y reparte el tráfico.

## Flujo de la aplicación

- `https://extagram.itb/` → S1 → S2 o S3 (balanceo, `extagram.php`) → S7 (MySQL)
- `POST /upload.php` → S1 → S4 (guarda la imagen en el volumen `uploads` e inserta en S7)
- `https://storage.extagram.itb/<id>` → S1 → S5 (lee el mismo volumen `uploads`)
- `https://static.extagram.itb/style.css` → S1 → S6

## Servicios

| Servidor | Contenedor | Imagen | IP | Función |
|---|---|---|---|---|
| S1 | s1 | nginx:alpine | 172.30.0.11 | Proxy inverso, HTTPS, balanceo S2/S3 |
| S2 | s2 | php:8.4-fpm + mysqli | 172.30.0.12 | `extagram.php` |
| S3 | s3 | php:8.4-fpm + mysqli | 172.30.0.13 | `extagram.php` |
| S4 | s4 | php:8.4-fpm + mysqli | 172.30.0.14 | `upload.php` |
| S5 | s5 | nginx:alpine | 172.30.0.15 | Imágenes subidas |
| S6 | s6 | nginx:alpine | 172.30.0.16 | `style.css`, `preview.svg` |
| S7 | s7 | mysql:8.4 | 172.30.0.17 | Base de datos (`db.extagram.itb`) |

Detalle de cada servidor en [`servidors/`](servidors/).
