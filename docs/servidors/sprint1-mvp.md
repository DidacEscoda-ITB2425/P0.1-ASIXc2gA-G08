# Sprint 1: MVP en una sola máquina

NGINX + PHP-FPM + MySQL nativos en la VM. Configuración de NGINX: [`configs/sprint1/extagram.conf`](../../configs/sprint1/extagram.conf).

> Pendiente: añadir capturas en `../img/` (prefijo `s1mvp-`).

## Paquetes
```bash
sudo apt update
sudo apt install -y nginx php-fpm php-mysql mysql-server   # servidor web, intérprete PHP con mysqli y MySQL
```

## Base de datos
```bash
sudo mysql < configs/bbdd/init.sql   # crea extagram_db, el usuario extagram_admin y la tabla posts
```

## Código
```bash
sudo mkdir -p /var/www/extagram/uploads
sudo cp -r configs/web/* /var/www/extagram/
sudo chown www-data:www-data /var/www/extagram/uploads   # PHP-FPM corre como www-data y tiene que escribir aquí
```

## NGINX y límites de subida
```bash
sudo cp configs/sprint1/extagram.conf /etc/nginx/sites-available/
sudo ln -s /etc/nginx/sites-available/extagram.conf /etc/nginx/sites-enabled/
ls /run/php/                 # comprobar el nombre real del socket de PHP-FPM
sudo nginx -t && sudo systemctl reload nginx
```
En `/etc/php/<versión>/fpm/php.ini` subir `upload_max_filesize` y `post_max_size`, y reiniciar PHP-FPM.

## Certificado y nombres
El certificado se genera igual que en Docker (ver [manual de administrador](../manual-administrador.md)) y se copia a `/etc/nginx/certs/`. Los nombres van en `/etc/hosts` (ver [red e IPs](../xarxa-ips.md)).
