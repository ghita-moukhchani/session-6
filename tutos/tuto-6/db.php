
<?php

// 1. Informations de connexion
$host = '127.0.0.1';
$dbname = 'blog_n1';
$username = 'root';
$password = 'Ghita@2026';

// 2. Connexion avec PDO
try {

    $pdo = new PDO(
        "mysql:host=$host;dbname=$dbname;charset=utf8mb4",
        $username,
        $password
    );

    // 3. Gestion des erreurs
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    // 4. Mode de récupération des résultats
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
    echo "Connexion réussie avec succès !";
} catch (PDOException $e) {

    // 5. Message en cas d'erreur
    die("Erreur de connexion à la base de données.");

}

?>
