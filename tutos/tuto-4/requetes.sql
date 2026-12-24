/*créer data */
USE blog_n1;
/*sélectionner toutes les colonnes*/
SELECT * FROM articles;
/*Afficher uniquement ces 5 colonnes de la table articles*/
SELECT id, titre, date_creation, image, categorie_id FROM articles;
/*Afficher les 6 articles les plus récents en sélectionnant uniquement les colonnes id, titre, date_creation, image et categorie_id.*/
SELECT id, titre, date_creation, image, categorie_id
FROM articles
ORDER BY date_creation DESC
LIMIT 6;





