# S5: servidor de imágenes (172.30.0.15)

`nginx:alpine` con el volumen `uploads` montado en `/usr/share/nginx/html` (solo lectura). Sirve `https://storage.extagram.itb/<id>` a través de S1.

Las imágenes no tienen extensión: NGINX las envía como `application/octet-stream` y el navegador las muestra igualmente dentro de `<img>`.

## Incidencia: S4 no podía guardar las imágenes
Al arrancar, Docker rellena un volumen vacío con el contenido de la carpeta donde se monta. Si S5 (nginx) se creaba antes que S4, copiaba su `index.html` y `50x.html` al volumen `uploads` y lo dejaba propiedad de `root`; entonces `move_uploaded_file` fallaba en S4 por permisos y el aviso de PHP impedía la redirección a `/`.

Solución en `docker-compose.yml`: S5 monta el volumen con `nocopy: true` y `depends_on: [s4]`, así lo inicializa S4 con propietario `www-data`. Si ya se había creado mal, hay que borrar el volumen: `docker compose down -v`.
