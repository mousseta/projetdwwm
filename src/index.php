<?php
// FR : Page de test : http://<adresse du port 80>/projet/
//      Elle vérifie que PHP joint la base ludotheque avec la même ligne que les TP.
// EN : Test page: http://<port 80 address>/projet/
//      It checks that PHP reaches the ludotheque database with the same line as the labs.
$pdo = new PDO('mysql:host=localhost;dbname=ludotheque;charset=utf8mb4', 'root', '');
$nombre = $pdo->query('SELECT COUNT(*) FROM jeu')->fetchColumn();
?>
<!DOCTYPE html>
<html lang="fr">
<head><meta charset="UTF-8"><title>Environnement prêt</title></head>
<body>
    <h1>L'environnement fonctionne</h1>
    <p>PHP <?php echo PHP_VERSION; ?> est relié à la base ludotheque : <?php echo $nombre; ?> jeux.</p>
    <p>Créez vos dossiers ludotheque1, ludotheque2… dans le dossier <code>src</code>.<br>
    <em>Create your folders ludotheque1, ludotheque2… in the <code>src</code> folder.</em></p>
</body>
</html>
