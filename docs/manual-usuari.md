# Manual de usuario

## Acceso
1. Conectar la VPN WireGuard de Isard.
2. Añadir al fichero hosts del PC (`/etc/hosts` en Linux, `C:\Windows\System32\drivers\etc\hosts` en Windows):
   ```
   <IP-VPN-de-la-VM>  extagram.itb static.extagram.itb storage.extagram.itb
   ```
3. Abrir `https://extagram.itb` y aceptar el aviso del certificado autofirmado. Hay que aceptarlo también en `https://static.extagram.itb` y `https://storage.extagram.itb`, o el CSS y las imágenes no cargarán.

## Publicar
1. Escribir un texto en el campo superior.
2. Clicar la imagen de vista previa para elegir una foto.
3. Pulsar **Publish**. La página vuelve a la portada con el post publicado.

> Pendiente: capturas en `img/` (prefijo `usuari-`).
