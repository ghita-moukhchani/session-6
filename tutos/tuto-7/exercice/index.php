<?php
require_once 'db.php';

$sql2 = "
SELECT *
FROM articles
INNER JOIN categories
ON articles.categorie_id = categories.id
WHERE categories.libelle = 'UI / UX'
";

$stmt2 = $pdo->query($sql2);
$articlesUiUx = $stmt2->fetchAll();

print_r($articlesUiUx);


$sql1 = "
SELECT *
FROM articles
WHERE date_creation >= '2022-01-01'
";

$stmt1 = $pdo->query($sql1);
$articlesDate = $stmt1->fetchAll();

print_r($articlesDate);
