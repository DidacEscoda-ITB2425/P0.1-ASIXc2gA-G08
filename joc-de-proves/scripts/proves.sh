#!/usr/bin/env bash
# Juego de pruebas G08 - extagram en Docker (sprints 2 y 3).
# Se ejecuta en la VM. Usa --resolve para no depender de /etc/hosts.
# Con --caiguda para y vuelve a arrancar s2 y s3 por turnos.
set -uo pipefail

HOST_IP="${HOST_IP:-127.0.0.1}"
CAIGUDA=0
[ "${1:-}" = "--caiguda" ] && CAIGUDA=1

OK=0; KO=0
ok() { echo "[OK] $1"; OK=$((OK+1)); }
ko() { echo "[KO] $1"; KO=$((KO+1)); }
check() { if eval "$2" >/dev/null 2>&1; then ok "$1"; else ko "$1"; fi; }

# curl con los tres nombres resueltos a la VM y aceptando el certificado autofirmado
C="curl -sk --noproxy extagram.itb --resolve extagram.itb:443:$HOST_IP --resolve static.extagram.itb:443:$HOST_IP --resolve storage.extagram.itb:443:$HOST_IP --resolve extagram.itb:80:$HOST_IP"
code() { $C -o /dev/null -w '%{http_code}' "$@"; }

echo "== 1. Contenedores =="
i=1
for s in s1 s2 s3 s4 s5 s6 s7; do
  check "C0$i $s en marcha" "[ \"\$(docker inspect -f '{{.State.Running}}' $s)\" = true ]"
  i=$((i+1))
done
check "C08 solo s1 publica puertos" "[ \"\$(docker ps --filter publish=443 --format '{{.Names}}')\" = s1 ]"

echo "== 2. Web =="
check "W01 HTTP -> HTTPS" "[ \"\$(code http://extagram.itb/)\" = 301 ]"
check "W02 portada 200 con formulario" "$C https://extagram.itb/ | grep -q 'upload.php'"
check "W03 style.css" "[ \"\$(code https://static.extagram.itb/style.css)\" = 200 ]"
check "W04 preview.svg" "[ \"\$(code https://static.extagram.itb/preview.svg)\" = 200 ]"

TMP=$(mktemp --suffix=.png)
printf '\x89PNG\r\n\x1a\n' > "$TMP"
TEXT="prova-$(date +%s)"
check "W05 subida redirige a /" "$C -o /dev/null -D - -F post=$TEXT -F photo=@$TMP https://extagram.itb/upload.php | grep -qi '^location: /'"
rm -f "$TMP"
ID=$(docker exec s7 mysql -N -u extagram_admin -ppass123 -e "SELECT photourl FROM extagram_db.posts WHERE post='$TEXT';" 2>/dev/null)
check "W06 imagen en storage" "[ -n \"$ID\" ] && [ \"\$(code https://storage.extagram.itb/$ID)\" = 200 ]"
check "W07 post en la BBDD" "[ -n \"$ID\" ]"

echo "== 3. Balanceo =="
BACKENDS=$(for n in $(seq 10); do $C -o /dev/null -D - https://extagram.itb/ | grep -i '^x-backend'; done | sort -u)
echo "$BACKENDS"
check "B01 responden S2 y S3" "echo \"$BACKENDS\" | grep -q 172.30.0.12 && echo \"$BACKENDS\" | grep -q 172.30.0.13"

if [ $CAIGUDA -eq 1 ]; then
  docker stop s2 >/dev/null
  check "B02 web con S2 parado" "[ \"\$(code https://extagram.itb/)\" = 200 ]"
  docker start s2 >/dev/null; docker stop s3 >/dev/null
  check "B03 web con S3 parado" "[ \"\$(code https://extagram.itb/)\" = 200 ]"
  docker start s3 >/dev/null
fi

echo "== Resumen: OK=$OK KO=$KO =="
[ $KO -eq 0 ]
