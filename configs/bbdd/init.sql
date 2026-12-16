-- Esquema del enunciado de extagram.
-- En Docker (S7) se ejecuta solo la primera vez que arranca MySQL,
-- porque se monta en /docker-entrypoint-initdb.d/.
CREATE DATABASE extagram_db;
CREATE USER 'extagram_admin'@'%' IDENTIFIED BY 'pass123';
GRANT ALL PRIVILEGES ON extagram_db.* TO 'extagram_admin'@'%';
FLUSH PRIVILEGES;
CREATE TABLE extagram_db.posts(post TEXT, photourl TEXT);
