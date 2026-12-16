# Manual de administrador

Cómo está montada la infraestructura y cómo mantenerla. Para la parte de cliente, ver el [manual de usuario](manual-usuari.md).

## Cómo está montado
Una sola VM de Isard VDI con Ubuntu Server 26.04 LTS. En los sprints 2 y 3 todo corre en Docker: ver [arquitectura](arquitectura.md) y [red e IPs](xarxa-ips.md). El MVP del sprint 1 está en [servidors/sprint1-mvp.md](servidors/sprint1-mvp.md).

## Antes de pasar a Docker
Parar los servicios nativos del sprint 1 para liberar los puertos 80/443/3306:
```bash
sudo systemctl disable --now nginx mysql php8.4-fpm   # los para y evita que arranquen al reiniciar
```

## Certificado autofirmado
```bash
cd configs/docker/certs
openssl req -x509 -nodes -newkey rsa:2048 -days 365 \
  -keyout extagram.key -out extagram.crt \
  -subj "/CN=extagram.itb" \
  -addext "subjectAltName=DNS:extagram.itb,DNS:*.extagram.itb"
```
`-x509` crea un certificado firmado por sí mismo, `-nodes` deja la clave sin contraseña (NGINX la lee al arrancar) y `subjectAltName` cubre el dominio y todos los subdominios. La `.key` no se sube a GitHub.

## Arranque
```bash
cd configs/docker
cp .env.example .env            # y poner la contraseña de root de MySQL
docker compose up -d --build    # construye la imagen PHP y levanta los 7 contenedores
docker compose ps               # todos deben estar "running"
```

## Operaciones habituales
| Qué | Comando |
|---|---|
| Ver logs de un contenedor | `docker compose logs -f s1` |
| Reiniciar un servicio | `docker compose restart s2` |
| Aplicar cambios de configuración | `docker compose up -d --build` |
| Pararlo todo (conserva datos) | `docker compose down` |
| Borrarlo todo, datos incluidos | `docker compose down -v` |

## Subida a producción
Ver [control de versiones](git.md#subida-a-producción).
