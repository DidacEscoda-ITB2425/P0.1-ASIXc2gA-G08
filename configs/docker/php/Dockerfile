# Imagen común para S2, S3 y S4.
FROM php:8.4-fpm

# La imagen oficial no trae mysqli: hay que compilar la extensión.
RUN docker-php-ext-install mysqli

# Subir los límites de subida (por defecto 2 MB / 8 MB).
RUN printf "upload_max_filesize = 20M\npost_max_size = 25M\n" > /usr/local/etc/php/conf.d/uploads.ini

# Carpeta de subidas propiedad de www-data (usuario de PHP-FPM).
# Al montar un volumen con nombre vacío aquí, Docker copia estos permisos.
RUN mkdir -p /var/www/html/uploads && chown www-data:www-data /var/www/html/uploads

WORKDIR /var/www/html
