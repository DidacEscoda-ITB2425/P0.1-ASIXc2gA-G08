<!doctype html>
<html lang="ca">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>extagram</title>
  <link rel="stylesheet" href="https://static.extagram.itb/style.css">
</head>
<body>
  <form method="POST" enctype="multipart/form-data" action="upload.php">
    <input type="text" name="post" placeholder="Write something...">
    <input id="file" type="file" name="photo" onchange="document.getElementById('preview').src=window.URL.createObjectURL(event.target.files[0])">
    <label for="file">
      <img id="preview" src="https://static.extagram.itb/preview.svg">
    </label>
    <!-- Corregido: en el enunciado venía value=”Publish” con comillas tipográficas -->
    <input type="submit" value="Publish">
  </form>
<?php
$db = new mysqli("db.extagram.itb", "extagram_admin", "pass123", "extagram_db");
foreach ($db->query("SELECT * FROM posts") as $row) {
    echo "<div class='post'>";
    echo "<p>" . $row['post'] . "</p>";
    if (!empty($row['photourl'])) {
        echo "<img src='https://storage.extagram.itb/" . $row['photourl'] . "'>";
    }
    echo "</div>";
}
?>
</body>
</html>
