# S2 y S3: PHP-FPM con extagram.php (172.30.0.12 y .13)

Imagen propia construida desde [`configs/docker/php/Dockerfile`](../../configs/docker/php/Dockerfile) (`php:8.4-fpm` + `mysqli`). Los dos montan `configs/web/extagram.php` en `/var/www/html/`.

## Por qué dos
Son redundantes: S1 los balancea y, si uno cae, el otro sigue sirviendo la web (ver prueba de caída en el [juego de pruebas](../../joc-de-proves/proves.md)).

## Dockerfile
- `docker-php-ext-install mysqli`: la imagen oficial no trae la extensión para hablar con MySQL.
- `uploads.ini`: sube `upload_max_filesize` y `post_max_size`.
