# P0.1 Desplegament aplicació extagram (G08)

Proyecto intermodular del módulo 0379 (ASIX, ITB). Desplegamos **extagram**, una aplicación PHP para publicar un texto con una imagen, sobre NGINX + PHP-FPM + MySQL, primero en una sola máquina (sprint 1) y después separada en 7 contenedores Docker con proxy inverso y balanceo (sprints 2 y 3).

## Equipo

| Rol | Responsabilidad |
|---|---|
| Persona A | Infraestructura y red (VM, NGINX, Docker, esquema de red) |
| Persona B | Aplicación y datos (PHP, MySQL, pruebas) |

Cada Pull Request lo revisa el miembro que no lo ha escrito.

## Arquitectura final (sprints 2 y 3)

| Servidor | Contenedor | Imagen | IP | Función |
|---|---|---|---|---|
| S1 | s1 | nginx:alpine | 172.30.0.11 | Proxy inverso (80/443), balancea S2/S3 |
| S2 | s2 | php:8.4-fpm + mysqli | 172.30.0.12 | extagram.php |
| S3 | s3 | php:8.4-fpm + mysqli | 172.30.0.13 | extagram.php |
| S4 | s4 | php:8.4-fpm + mysqli | 172.30.0.14 | upload.php, guarda en `uploads/` |
| S5 | s5 | nginx:alpine | 172.30.0.15 | Sirve las imágenes subidas (storage.extagram.itb) |
| S6 | s6 | nginx:alpine | 172.30.0.16 | Sirve style.css y preview.svg (static.extagram.itb) |
| S7 | s7 | mysql:8.4 | 172.30.0.17 | Base de datos (db.extagram.itb) |

## Estructura del repositorio

```
README.md            este fichero
CLAUDE.md            contexto del proyecto para el asistente
docs/                documentación técnica en Markdown
actas/               actas de sprint planning y sprint review (+ img/ con capturas de ProofHub)
src/                 código de la aplicación (extagram.php, upload.php, static/)
db/init.sql          creación de la base de datos, usuario y tabla
sprint1/nginx/       configuración de NGINX del MVP en una sola máquina
docker/              docker-compose, Dockerfile de PHP y configuración del proxy S1
```

## Documentación

1. [Análisis](docs/00-analisis.md)
2. [Flujo de trabajo con Git](docs/01-git.md)
3. [Sprint 1: instalación en una máquina](docs/02-sprint1-instalacion.md)
4. [Docker](docs/03-docker.md)
5. [Esquema de red](docs/04-esquema-red.md)
6. [Pruebas](docs/05-pruebas.md)

## Ramas

- `main`: producción. Lo que hay aquí es lo que corre en la VM.
- `develop`: integración. Las features se fusionan aquí tras la revisión.
- `feature/*`: una rama por tarea, con PR hacia `develop`.
