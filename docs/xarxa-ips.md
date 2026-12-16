# Red y plan de direccionamiento

## Redes

| Red | Función | Subred | Uso |
|---|---|---|---|
| Isard (WireGuard VPN) | Acceso desde el PC | asignada por Isard | Navegar a la web y SSH a la VM |
| `extagram_net` (bridge Docker) | Red interna de los contenedores | 172.30.0.0/24 | S1 a S7 |

## Equipos (sprints 2 y 3)

| Contenedor | IP | Nombre / alias | Puertos |
|---|---|---|---|
| s1 | 172.30.0.11 | extagram.itb, static.extagram.itb, storage.extagram.itb | 80, 443 publicados en la VM |
| s2 | 172.30.0.12 | | 9000 (FastCGI, interno) |
| s3 | 172.30.0.13 | | 9000 (FastCGI, interno) |
| s4 | 172.30.0.14 | | 9000 (FastCGI, interno) |
| s5 | 172.30.0.15 | | 80 (interno) |
| s6 | 172.30.0.16 | | 80 (interno) |
| s7 | 172.30.0.17 | db.extagram.itb | 3306 (interno) |

## Resolución de nombres

- **Sprint 1, en la VM:** `/etc/hosts` con `127.0.0.1 extagram.itb static.extagram.itb storage.extagram.itb db.extagram.itb`.
- **Sprints 2 y 3:** `db.extagram.itb` es un alias de red de S7 en `docker-compose.yml`.
- **En el PC:** fichero hosts apuntando los tres nombres web a la IP VPN de la VM.
