# S4: PHP-FPM con upload.php (172.30.0.14)

Misma imagen que S2/S3. Monta `configs/web/upload.php` y el volumen `uploads` en `/var/www/html/uploads`.

- `upload.php` guarda la foto como `uploads/<uniqid>` (sin extensión), inserta el post en S7 y redirige a `/`.
- El Dockerfile crea `uploads/` con propietario `www-data`; al montar el volumen vacío por primera vez, Docker copia esos permisos.
- S5 monta el mismo volumen, así ve las imágenes en cuanto se suben.
