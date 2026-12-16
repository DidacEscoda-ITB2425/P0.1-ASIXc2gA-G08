<?php
// Guarda la foto (si hay) en uploads/ con un nombre único sin extensión
// y registra el post en la base de datos. Después vuelve a la portada.
$photoid = null;
if (!empty($_FILES["photo"]["name"])) {
    $photoid = uniqid();
    move_uploaded_file($_FILES["photo"]["tmp_name"], "uploads/" . $photoid);
}

$db = new mysqli("db.extagram.itb", "extagram_admin", "pass123", "extagram_db");
$stmt = $db->prepare("INSERT INTO posts VALUES (?, ?)");
$stmt->bind_param("ss", $_POST["post"], $photoid);
$stmt->execute();
$stmt->close();

header("Location: /");
