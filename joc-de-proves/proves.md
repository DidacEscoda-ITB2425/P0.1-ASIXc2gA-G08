# Juego de pruebas G08

Pruebas de los sprints 2 y 3. Las automáticas las lanza [`scripts/proves.sh`](scripts/proves.sh) desde la VM; el resultado de cada ejecución se apunta en [resultats.md](resultats.md).

```bash
bash joc-de-proves/scripts/proves.sh            # pruebas de funcionamiento y balanceo
bash joc-de-proves/scripts/proves.sh --caiguda  # además para y arranca S2 y S3 por turnos
```

## 1. Contenedores y red

| ID | Comprobación |
|---|---|
| C01–C07 | Los contenedores s1 a s7 están en marcha |
| C08 | S1 es el único con puertos publicados (80/443) |

## 2. Web operativa

| ID | Comprobación |
|---|---|
| W01 | `http://extagram.itb` redirige a HTTPS (301) |
| W02 | `https://extagram.itb/` responde 200 y muestra el formulario |
| W03 | `https://static.extagram.itb/style.css` responde 200 |
| W04 | `https://static.extagram.itb/preview.svg` responde 200 |
| W05 | Subir un post con imagen (`POST /upload.php`) redirige a `/` |
| W06 | La imagen subida se descarga desde `https://storage.extagram.itb/<id>` |
| W07 | El post aparece en la tabla `posts` de S7 |

## 3. Balanceo y redundancia

| ID | Comprobación |
|---|---|
| B01 | En 10 peticiones, la cabecera `X-Backend` muestra 172.30.0.12 y 172.30.0.13 |
| B02 | Con S2 parado, la web sigue respondiendo 200 (vía S3) |
| B03 | Con S3 parado, la web sigue respondiendo 200 (vía S2) |

## 4. Pruebas manuales desde el PC

| ID | Comprobación |
|---|---|
| M01 | La web carga con estilos desde el navegador del PC (VPN) |
| M02 | Publicar un post con foto desde el navegador y verlo en la portada |
