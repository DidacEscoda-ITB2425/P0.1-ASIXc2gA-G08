# 03. Sprints 2 y 3: Docker

Ficheros en [docker/](../docker/).

## Antes de empezar
Parar los servicios nativos del sprint 1 para liberar los puertos 80/443/3306:
```bash
sudo systemctl disable --now nginx mysql php8.4-fpm   # para y evita que arranquen al reiniciar
```

## Certificado autofirmado
```bash
cd docker/certs
openssl req -x509 -nodes -newkey rsa:2048 -days 365 \
  -keyout extagram.key -out extagram.crt \
  -subj "/CN=extagram.itb" \
  -addext "subjectAltName=DNS:extagram.itb,DNS:*.extagram.itb"
```
`-x509` crea un certificado firmado por sí mismo, `-nodes` deja la clave sin contraseña (NGINX la lee al arrancar) y `subjectAltName` cubre el dominio y todos los subdominios. La `.key` no se sube a GitHub.

## Arranque
```bash
cd docker
cp .env.example .env        # y editar la contraseña de root de MySQL
docker compose up -d --build
docker compose ps
```

## Puntos clave
- `php/Dockerfile` instala `mysqli` y sube `upload_max_filesize` / `post_max_size`.
- S1 usa `fastcgi_pass` hacia S2/S3/S4: el `.php` tiene que estar en `/var/www/html` del contenedor PHP.
- S4 y S5 comparten el volumen `uploads`.
- S7 tiene el alias de red `db.extagram.itb` y ejecuta `db/init.sql` la primera vez.
