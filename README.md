# P0.1-ASIXc2gA-G08

Despliegue de la aplicación extagram (Módulo 0379, ITB).
Grupo G08. Entorno: Isard VDI (Ubuntu Server 26.04 LTS).

## Arquitectura
extagram es una aplicación PHP para publicar un texto con una imagen (MySQL). En el sprint 1 corre en una sola máquina (NGINX + PHP-FPM + MySQL). En los sprints 2 y 3 se separa en 7 contenedores Docker en una red bridge `172.30.0.0/24`: proxy inverso S1, PHP S2/S3 (balanceados), subidas S4, imágenes S5, estáticos S6 y base de datos S7.

## Documentación
- [Arquitectura](docs/arquitectura.md)
- [Análisis](docs/analisi.md)
- [Red e IPs](docs/xarxa-ips.md)
- Servidores: [Sprint 1 (MVP)](docs/servidors/sprint1-mvp.md) · [S1 proxy](docs/servidors/s1-proxy.md) · [S2/S3 PHP](docs/servidors/s2-s3-php.md) · [S4 subidas](docs/servidors/s4-upload.md) · [S5 storage](docs/servidors/s5-storage.md) · [S6 static](docs/servidors/s6-static.md) · [S7 BBDD](docs/servidors/s7-bbdd.md)
- [Control de versiones](docs/git.md)
- [Manual de usuario](docs/manual-usuari.md)
- [Manual de administrador](docs/manual-administrador.md)
- [Juego de pruebas](joc-de-proves/proves.md) · [Resultados](joc-de-proves/resultats.md)
- [Actas de los sprints](actas/)

## Estructura del repositorio
```
docs/             documentación (servidors/ y img/ con las capturas)
configs/web/      código de la aplicación (extagram.php, upload.php, static/)
configs/bbdd/     init.sql
configs/sprint1/  NGINX del MVP en una sola máquina
configs/docker/   docker-compose.yml, php/Dockerfile, s1-proxy/, certs/
joc-de-proves/    pruebas, resultados y scripts/
actas/            actas de sprint planning y sprint review
```

## Ramas
`main` (producción) · `develop` (integración) · `feature/*` (una por tarea, con PR hacia `develop` revisado por el otro miembro).
