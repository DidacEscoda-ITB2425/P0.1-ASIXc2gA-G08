# S6: servidor de estáticos (172.30.0.16)

`nginx:alpine` con `configs/web/static/` montado en `/usr/share/nginx/html`. Sirve `style.css` y `preview.svg` en `https://static.extagram.itb/` a través de S1.
