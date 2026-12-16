# Control de versiones

## Rama
Todo el trabajo va en una sola rama, `main`, organizado por carpetas. Lo que hay en `main` es lo que corre en la VM.

## Clave SSH de la VM (ed25519)
```bash
ssh-keygen -t ed25519 -C "vm-extagram"   # crea ~/.ssh/id_ed25519 (privada) y .pub (pública)
cat ~/.ssh/id_ed25519.pub                 # copiar en GitHub > Settings > SSH and GPG keys
ssh -T git@github.com                     # comprueba que GitHub nos reconoce
```

## Comandos básicos
```bash
git clone git@github.com:DidacEscoda-ITB2425/P0.1-ASIXc2gA-G08.git   # descarga el repo
git pull                                       # trae los cambios del compañero antes de empezar
git add fichero                                # prepara los cambios para el commit
git commit -m "Descripción del cambio"         # guarda los cambios en el historial local
git push                                       # sube los commits a main en GitHub
```
Si `git push` se rechaza porque el compañero ha subido algo antes, hacer `git pull` (fusiona sus cambios), resolver conflictos si los hay y volver a hacer `git push`.

## Subida a producción
En la VM:
```bash
cd ~/P0.1-ASIXc2gA-G08
git pull                                            # trae la última versión de main
cd configs/docker && docker compose up -d --build   # (sprints 2-3) recrea los contenedores
```

> Pendiente: capturas en `img/` (prefijo `git-`): clave en GitHub, `ssh -T`, `clone`, `push` y `log`.
