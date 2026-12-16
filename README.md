# P0.1-ASIXc2gA-G08

Desplegament de l'aplicació extagram (Mòdul 0379, ITB).
Grup G08. Entorn: Isard VDI (Ubuntu Server 26.04 LTS).

## Arquitectura
extagram és una aplicació PHP per publicar un text amb una imatge (MySQL). Al sprint 1 funciona en una sola màquina (NGINX + PHP-FPM + MySQL). Als sprints 2 i 3 es separa en 7 contenidors Docker en una xarxa bridge `172.30.0.0/24`: proxy invers S1, PHP S2/S3 (balancejats), pujades S4, imatges S5, estàtics S6 i base de dades S7.

## Estructura del repositori
```
docs/             documentació (servidors/ i img/ amb les captures)
configs/          fitxers de configuració i codi de l'aplicació
joc-de-proves/    proves, resultats i scripts
actas/            actes de sprint planning i sprint review
```

## Branca
Una sola branca, `main`, organitzada per carpetes.
