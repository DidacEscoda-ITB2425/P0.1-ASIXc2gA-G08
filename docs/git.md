# Control de versiones

## Ramas
- `main`: producción. Solo recibe merges desde `develop` cuando un sprint está probado.
- `develop`: integración.
- `feature/<tarea>`: una rama por tarea del tablero. Se abre un PR hacia `develop` y lo revisa el otro miembro.

## Clave SSH de la VM (ed25519)
```bash
ssh-keygen -t ed25519 -C "vm-extagram"   # crea ~/.ssh/id_ed25519 (privada) y .pub (pública)
cat ~/.ssh/id_ed25519.pub                 # copiar en GitHub > Settings > SSH and GPG keys
ssh -T git@github.com                     # comprueba que GitHub nos reconoce
```

## Comandos básicos
```bash
git clone git@github.com:DidacEscoda-ITB2425/P0.1-ASIXc2gA-G08.git   # descarga el repo
git switch develop && git pull                 # ponerse al día con develop
git switch -c feature/nombre-tarea             # crear rama para una tarea
git add fichero                                # preparar cambios para el commit
git commit -m "Descripción del cambio"         # guardar los cambios en el historial local
git push -u origin feature/nombre-tarea        # subir la rama a GitHub
```
Después se abre el Pull Request en GitHub hacia `develop` y lo revisa el compañero.

## Subida a producción
1. PR de `develop` a `main`, revisado por los dos.
2. En la VM:
```bash
cd ~/P0.1-ASIXc2gA-G08
git switch main && git pull                    # trae la versión de producción
cd configs/docker && docker compose up -d --build   # (sprints 2-3) recrea los contenedores
```

> Pendiente: capturas en `img/` (prefijo `git-`): clave en GitHub, `ssh -T`, `clone`, `push` y `log`.
