/*Exercice*/
/*1. Afficher les commandes d'une cliente*/
USE restaurant;
select numCommande,dateCommande
from client 
inner join Commande
ON client.idClient = commande.idClient
where nomClient= 'Amina benAli';
/*2. Afficher les plats d'une commande*/
USE restaurant;
select plat.*
from plat 
inner join comporte
on comporte.idPlat = plat.idPlat
where  numCommande = 101;
/* 3. Calculer le montant total d'une commande*/
USE restaurant;
select sum(PrixPlat * quantite) as montantotal
from plat 
inner join comporte 
on comporte.idplat = plat.idplat
where numCommande =101;
/* 4. Compter le nombre de commandes contenant Harira*/
USE restaurant;
select count(*)
from plat 
inner join comporte
on plat.idplat = comporte.idplat
where nomplat = 'harira';
/* 5. Quantité de plats pour chaque commande*/
USE restaurant;
SELECT nomClient,
       commande.numCommande,
       COUNT(*) AS nbPlats
FROM client
INNER JOIN commande
ON client.idClient = commande.idClient
INNER JOIN comporte
ON commande.numCommande = comporte.numCommande
GROUP BY nomClient, commande.numCommande;
/*join*/
USE blog_n1;

SELECT articles.titre,
       categories.libelle,
       categories.couleur
FROM articles
JOIN categories
ON articles.categorie_id = categories.id;

-- ==========================================
-- 1. Choisir la base de données
-- ==========================================

USE blog_n1;


-- ==========================================
-- 2. Sauvegarder l'ancien tableau articles
-- ==========================================

RENAME TABLE articles TO articles_ancienne;


-- ==========================================
-- 3. Créer le nouveau tableau articles
-- ==========================================

CREATE TABLE articles (
    id INT NOT NULL AUTO_INCREMENT,
    titre VARCHAR(255) NOT NULL,
    contenu TEXT NOT NULL,
    image VARCHAR(255),
    date_creation DATETIME NOT NULL,
    categorie_id INT NOT NULL,
    auteur_id INT NOT NULL,
    PRIMARY KEY (id)
);


-- ==========================================
-- 4. Ajouter des articles de test
-- ==========================================

INSERT INTO articles
(titre, contenu, image, date_creation, categorie_id, auteur_id)
VALUES
(
    'Le métier de développeur et ses principales missions',
    'Le développeur crée des applications web.',
    'article-example.png',
    '2026-02-14 10:00:00',
    1,
    1
),
(
    'Design UI/UX : Les bases pour commencer',
    'L’expérience utilisateur est importante.',
    'article-example.png',
    '2026-02-15 14:30:00',
    2,
    1
);


-- ==========================================
-- 5. Vérifier les articles
-- ==========================================

SELECT * FROM articles;


-- ==========================================
-- 6. Tester la jointure JOIN
-- ==========================================

SELECT
    articles.titre,
    categories.libelle,
    categories.couleur
FROM articles
INNER JOIN categories
ON articles.categorie_id = categories.id;


-- ==========================================
-- 7. Requête finale du tutoriel
-- ==========================================

SELECT
    a.*,
    c.libelle AS categorie_libelle,
    c.couleur AS categorie_couleur
FROM articles a
JOIN categories c ON a.categorie_id = c.id
ORDER BY a.date_creation DESC
LIMIT 6;
