# Contexto del proyecto: P0.1 Desplegament aplicació extagram

Módulo 0379, Projecte intermodular d'administració de sistemes informàtics en xarxa (ITB).
Equipo de 2 personas: Persona A (infraestructura y red) y Persona B (aplicación y datos).
Plan completo y guía paso a paso (Google Doc): https://docs.google.com/document/d/1-ZHOvRIEYTpdQmqOrhDJD2UbG1TgFjudKd7_nOGFaP0/edit

## Objetivo
Desplegar extagram (app PHP para publicar texto con imagen, con BBDD MySQL) con alta disponibilidad y escalabilidad.

Arquitectura final (sprints 2 y 3, todo con Docker en local en una sola VM, red bridge):

| Servidor | Contenedor | Imagen | IP (172.30.0.0/24) | Función |
|---|---|---|---|---|
| S1 | s1 | nginx:alpine | 172.30.0.11 | Proxy inverso, único con puertos 80/443. Balancea extagram.php entre S2 y S3, envía upload.php a S4, storage.* a S5, static.* a S6 |
| S2 | s2 | php:8.4-fpm + mysqli | 172.30.0.12 | Ejecuta extagram.php |
| S3 | s3 | php:8.4-fpm + mysqli | 172.30.0.13 | Ejecuta extagram.php |
| S4 | s4 | php:8.4-fpm + mysqli | 172.30.0.14 | Ejecuta upload.php, guarda imágenes en /var/www/html/uploads (volumen compartido con S5) |
| S5 | s5 | nginx:alpine | 172.30.0.15 | Sirve las imágenes subidas |
| S6 | s6 | nginx:alpine | 172.30.0.16 | Sirve style.css y preview.svg |
| S7 | s7 (alias db.extagram.itb) | mysql:8.4 | 172.30.0.17 | Base de datos. Más adelante (P0.2) guardará también las imágenes como BLOB |

## Sprints
- Sprint 1: análisis documentado en GitHub + MVP en UNA sola máquina (NGINX + PHP-FPM + MySQL nativos) que suba imágenes.
- Sprints 2 y 3: separar en Docker en local, red bridge, proxy inverso, balanceo S2/S3, segregación hacia S4/S5/S6. Esquema de red en Packet Tracer.
- Pruebas: web operativa y caída de nodos redundantes (S2/S3).
- Sin consideraciones de seguridad ni caída de BBDD/servidor de imágenes todavía (eso es P0.2).

## Decisiones técnicas tomadas
- Entorno: escritorio virtual de IsardVDI (Nuvulet), acceso desde el PC por VPN WireGuard de Isard.
- SO: Ubuntu Server 26.04 LTS.
- Web: NGINX + PHP-FPM (no Apache), para reaprovechar la configuración en Docker.
- HTTPS con certificado autofirmado para extagram.itb y *.extagram.itb (el código usa https://static.extagram.itb y https://storage.extagram.itb).
- Nombres: extagram.itb, static.extagram.itb, storage.extagram.itb, db.extagram.itb. En la VM vía /etc/hosts (sprint 1) o alias de Docker (sprint 2-3); en el PC, hosts apuntando a la IP VPN de la VM.
- Una sola VM de producción; GitHub sincroniza el trabajo.

## Gestión (pesa mucho en la rúbrica)
- GitHub: una sola rama, main, organizada por carpetas (decisión del equipo; sin develop ni feature/*). La VM se autentica en GitHub con clave SSH ed25519. Documentar git add/commit/push/pull/clone y la subida a producción.
- ProofHub: tablero Backlog / To do / In progress / Review / Done, tareas con responsable y estimación en horas.
- Actas en Markdown (actas/) de cada sprint planning y sprint review, con captura de ProofHub.
- Documentación en árbol Markdown (docs/).

## Estructura del repositorio
Inspirada en el repo del proyecto anterior (P0.0-ASIXc2gA-G08), adaptada a extagram:
```
README.md
docs/ arquitectura.md analisi.md xarxa-ips.md git.md manual-usuari.md manual-administrador.md
      servidors/ sprint1-mvp.md s1-proxy.md s2-s3-php.md s4-upload.md s5-storage.md s6-static.md s7-bbdd.md
      img/ (capturas)
configs/ web/ extagram.php upload.php static/style.css static/preview.svg
         bbdd/init.sql
         sprint1/extagram.conf
         docker/ docker-compose.yml .env.example php/Dockerfile s1-proxy/extagram.conf certs/
joc-de-proves/ proves.md resultats.md scripts/proves.sh
actas/ sprintN-planning.md sprintN-review.md img/
```
No subir: configs/docker/.env ni configs/docker/certs/*.key (van en .gitignore).

## Código y esquema del enunciado
Base de datos (configs/bbdd/init.sql):
```sql
CREATE DATABASE extagram_db;
CREATE USER 'extagram_admin'@'%' IDENTIFIED BY 'pass123';
GRANT ALL PRIVILEGES ON extagram_db.* TO 'extagram_admin'@'%';
FLUSH PRIVILEGES;
CREATE TABLE extagram_db.posts(post TEXT, photourl TEXT);
```
- extagram.php: formulario que hace POST a upload.php, enlaza https://static.extagram.itb/style.css y preview.svg, conecta a db.extagram.itb con mysqli y lista los posts con imágenes de https://storage.extagram.itb/<photourl>.
- upload.php: guarda la foto con move_uploaded_file en 'uploads/' + uniqid() (sin extensión), inserta (post, photoid) y redirige a "/".
- Corregir en extagram.php la comilla tipográfica value=”Publish” -> value="Publish".

## Puntos delicados ya identificados
- php:fpm oficial no trae mysqli: Dockerfile con `docker-php-ext-install mysqli`.
- Con FastCGI, NGINX solo envía la ruta del script: el .php debe existir en el contenedor PHP (SCRIPT_FILENAME /var/www/html/...).
- upload.php redirige a "/", así que "/" debe ir a extagram.php.
- Subir límites: client_max_body_size (NGINX), upload_max_filesize y post_max_size (PHP).
- uploads debe ser de www-data en S4; S4 y S5 comparten el volumen.
- Antes de Docker, parar nginx/mysql/php-fpm nativos para liberar puertos.
- Para ver el balanceo: cabecera `add_header X-Backend $upstream_addr always;` en S1.

## Cómo trabajar conmigo (Claude)
- Responde en español.
- Explica los comandos que propongas: los dos miembros tienen que poder defender todas las partes ante el profesorado.
- Cuando cambies configuración, actualiza también la documentación correspondiente en docs/.
