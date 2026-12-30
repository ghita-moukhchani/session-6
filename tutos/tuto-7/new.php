
<?php

require_once 'db.php';

try {

    $sql2 = "
        SELECT articles.*
        FROM articles
        INNER JOIN categories
        ON articles.categorie_id = categories.id
        WHERE categories.libelle = 'UI / UX'
    ";

    $stmt2 = $pdo->query($sql2);
    $articlesUiUx = $stmt2->fetchAll();

    echo "<h2>Articles UI / UX</h2>";
    echo "<pre>";
    print_r($articlesUiUx);
    echo "</pre>";


    $sql1 = "
        SELECT *
        FROM articles
        WHERE date_creation >= '2022-01-01'
    ";

    $stmt1 = $pdo->query($sql1);
    $articlesDate = $stmt1->fetchAll();

    echo "<h2>Articles depuis 2022</h2>";
    echo "<pre>";
    print_r($articlesDate);
    echo "</pre>";

} catch (PDOException $e) {
    echo "Erreur SQL : " . $e->getMessage();
}

?>



