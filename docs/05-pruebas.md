# 05. Pruebas

> Pendiente de completar con capturas y resultados.

| # | Prueba | Comando / acción | Resultado esperado | Resultado |
|---|---|---|---|---|
| 1 | Web operativa | Abrir `https://extagram.itb` | Se ve el formulario | |
| 2 | Subida de imagen | Publicar texto + foto | Aparece el post con la imagen | |
| 3 | Balanceo | `curl -skI https://extagram.itb/ \| grep X-Backend` varias veces | Alterna 172.30.0.12 y .13 | |
| 4 | Caída de S2 | `docker stop s2` y recargar | La web sigue funcionando vía S3 | |
| 5 | Caída de S3 | `docker start s2 && docker stop s3` | La web sigue funcionando vía S2 | |
