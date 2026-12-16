# S7: base de datos (172.30.0.17)

`mysql:8.4`, alias de red `db.extagram.itb` (es el nombre que usa el código PHP).

- [`configs/bbdd/init.sql`](../../configs/bbdd/init.sql) se monta en `/docker-entrypoint-initdb.d/` y solo se ejecuta la primera vez, con el volumen `dbdata` vacío.
- La contraseña de root sale de `configs/docker/.env` (`MYSQL_ROOT_PASSWORD`), que no se sube a GitHub.
- Para repetir la inicialización: `docker compose down -v` (borra también los volúmenes y los datos).

Comprobación:
```bash
docker exec -it s7 mysql -u extagram_admin -ppass123 -e "SELECT * FROM extagram_db.posts;"
```
