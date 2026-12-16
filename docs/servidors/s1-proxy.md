# S1: proxy inverso (172.30.0.11)

`nginx:alpine`. Único contenedor con puertos publicados (80 y 443). Configuración: [`configs/docker/s1-proxy/extagram.conf`](../../configs/docker/s1-proxy/extagram.conf).

## Qué hace
- Redirige HTTP a HTTPS y termina el TLS con el certificado autofirmado.
- `/` y `/extagram.php` → upstream `extagram_php` (S2 y S3, round robin) por FastCGI.
- `/upload.php` → S4 por FastCGI.
- `storage.extagram.itb` → S5 y `static.extagram.itb` → S6 por HTTP (`proxy_pass`).
- Añade la cabecera `X-Backend` para ver qué backend ha respondido.

## Puntos clave
- Con FastCGI, NGINX solo envía la ruta (`SCRIPT_FILENAME /var/www/html/...`): el `.php` está en S2/S3/S4, no en S1.
- `client_max_body_size 20M` para permitir subir fotos.

> Pendiente: capturas de `docker compose ps` y de la cabecera `X-Backend`.
