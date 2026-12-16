# Context del projecte: P0.1 Desplegament aplicació extagram

Mòdul 0379, Projecte intermodular d'administració de sistemes informàtics en xarxa (ITB).
Equip de 2 persones: Persona A (infraestructura i xarxa) i Persona B (aplicació i dades).
Pla complet i guia pas a pas (Google Doc): https://docs.google.com/document/d/1-ZHOvRIEYTpdQmqOrhDJD2UbG1TgFjudKd7_nOGFaP0/edit

## Normes del repositori
- **Tota la documentació que es pugi a GitHub ha d'estar en català** (README, docs/, actes, joc de proves i comentaris dels fitxers de configuració).
- Es treballa només a la branca `main`, organitzada per carpetes: sense altres branques ni Pull Requests.
- Tot el treball ha d'apuntar al nivell **Expert** de la rúbrica de P0.1/P0.2.

## Objectiu
Desplegar extagram (aplicació PHP per publicar text amb imatge, amb BBDD MySQL) amb alta disponibilitat i escalabilitat.

Arquitectura final (sprints 2 i 3, tot amb Docker en local en una sola VM, xarxa bridge):

| Servidor | Contenidor | Imatge | IP (172.30.0.0/24) | Funció |
|---|---|---|---|---|
| S1 | s1 | nginx:alpine | 172.30.0.11 | Proxy invers, l'únic amb els ports 80/443. Balanceja extagram.php entre S2 i S3, envia upload.php a S4, storage.* a S5 i static.* a S6 |
| S2 | s2 | php:8.4-fpm + mysqli | 172.30.0.12 | Executa extagram.php |
| S3 | s3 | php:8.4-fpm + mysqli | 172.30.0.13 | Executa extagram.php |
| S4 | s4 | php:8.4-fpm + mysqli | 172.30.0.14 | Executa upload.php, desa les imatges a /var/www/html/uploads (volum compartit amb S5) |
| S5 | s5 | nginx:alpine | 172.30.0.15 | Serveix les imatges pujades |
| S6 | s6 | nginx:alpine | 172.30.0.16 | Serveix style.css i preview.svg |
| S7 | s7 (àlies db.extagram.itb) | mysql:8.4 | 172.30.0.17 | Base de dades. Més endavant (P0.2) també desarà les imatges com a BLOB |

## Sprints
- Sprint 1: anàlisi documentada a GitHub + MVP en UNA sola màquina (NGINX + PHP-FPM + MySQL natius) que pugi imatges.
- Sprints 2 i 3: separar en Docker en local, xarxa bridge, proxy invers, balanceig S2/S3, segregació cap a S4/S5/S6. Esquema de xarxa a Packet Tracer.
- Proves: web operativa i caiguda dels nodes redundants (S2/S3).
- Encara sense consideracions de seguretat ni caiguda de la BBDD o del servidor d'imatges (això és P0.2).

## Decisions tècniques preses
- Entorn: escriptori virtual d'IsardVDI (Nuvulet), accés des del PC per la VPN WireGuard d'Isard.
- SO: Ubuntu Server 26.04 LTS.
- Web: NGINX + PHP-FPM (no Apache), per reaprofitar la configuració a Docker.
- HTTPS amb certificat autosignat per a extagram.itb i *.extagram.itb (el codi fa servir https://static.extagram.itb i https://storage.extagram.itb).
- Noms: extagram.itb, static.extagram.itb, storage.extagram.itb, db.extagram.itb. A la VM per /etc/hosts (sprint 1) o àlies de Docker (sprints 2-3); al PC, fitxer hosts apuntant a la IP VPN de la VM.
- Una sola VM de producció; GitHub sincronitza la feina.

## Gestió (pesa molt a la rúbrica)
- GitHub: una sola branca, main, organitzada per carpetes. La VM s'autentica a GitHub amb una clau SSH ed25519. Cal documentar git add/commit/push/pull/clone i la pujada a producció.
- ProofHub: tauler Backlog / To do / In progress / Review / Done, tasques amb responsable i estimació en hores.
- Actes en Markdown (actas/) de cada sprint planning i sprint review, amb captura de ProofHub.
- Documentació en arbre Markdown (docs/).

## Estructura del repositori
Inspirada en el repositori del projecte anterior (P0.0-ASIXc2gA-G08), adaptada a extagram:
```
README.md
CLAUDE.md
docs/            documentació (servidors/, img/ amb les captures)
configs/         configuració i codi (web/, bbdd/, sprint1/, docker/)
joc-de-proves/   proves.md, resultats.md, scripts/
actas/           sprintN-planning.md, sprintN-review.md, img/
```
No s'ha de pujar: configs/docker/.env ni configs/docker/certs/*.key (estan al .gitignore).

## Codi i esquema de l'enunciat
Base de dades (configs/bbdd/init.sql):
```sql
CREATE DATABASE extagram_db;
CREATE USER 'extagram_admin'@'%' IDENTIFIED BY 'pass123';
GRANT ALL PRIVILEGES ON extagram_db.* TO 'extagram_admin'@'%';
FLUSH PRIVILEGES;
CREATE TABLE extagram_db.posts(post TEXT, photourl TEXT);
```
- extagram.php: formulari que fa POST a upload.php, enllaça https://static.extagram.itb/style.css i preview.svg, es connecta a db.extagram.itb amb mysqli i llista els posts amb imatges de https://storage.extagram.itb/<photourl>.
- upload.php: desa la foto amb move_uploaded_file a 'uploads/' + uniqid() (sense extensió), insereix (post, photoid) i redirigeix a "/".
- Corregir a extagram.php la cometa tipogràfica value=”Publish” -> value="Publish".

## Punts delicats ja identificats
- La imatge oficial php:fpm no porta mysqli: Dockerfile amb `docker-php-ext-install mysqli`.
- Amb FastCGI, NGINX només envia la ruta de l'script: el .php ha d'existir al contenidor PHP (SCRIPT_FILENAME /var/www/html/...).
- upload.php redirigeix a "/", així que "/" ha d'anar a extagram.php.
- Pujar els límits: client_max_body_size (NGINX), upload_max_filesize i post_max_size (PHP).
- uploads ha de ser de www-data a S4; S4 i S5 comparteixen el volum. S5 ha de muntar-lo amb `nocopy` i crear-se després de S4, o el volum queda propietat de root i S4 no hi pot escriure.
- Abans de Docker, aturar nginx/mysql/php-fpm natius per alliberar els ports.
- Per veure el balanceig: capçalera `add_header X-Backend $upstream_addr always;` a S1.

## Com treballar amb mi (Claude)
- Respon a l'usuari en castellà; la documentació del repositori, en català.
- Explica les ordres que proposis: els dos membres han de poder defensar totes les parts davant del professorat.
- Quan canviïs una configuració, actualitza també la documentació corresponent a docs/.
