/*créer base et ses quatre tables  */
USE blog_n1;
/* 1ere chose  insérer l'utlisateur */
INSERT INTO utilisateurs (nom, prenom, email, mot_de_passe) VALUES
('Admin', 'Super', 'admin@blog.local', '$2y$10$e3MG7k/3i2t6YK2qj0Q4rOQcwwcBQVzOkWnE9CA/4O..p4P8656/W');
/* insérer les catégories*/
insert into categories (libelle , couleur) values
('Développement','blue'),
('UI / UX','rose'),
('Management','Vert');
/* insérer l'auteur*/
insert into auteurs (nom, prenom , image_profil) values 
('Ali', 'Madani', 'author.jpg');
/*insérer les articles */
insert into articles (titre, contenu, image, date_creation, categorie_id, auteur_id) VALUES
('Le métier de développeur et ses principales missions', 'Le développeur crée des applications...', 'article-example.png', '2026-02-14 10:00:00', 1, 1),
('Design UI/UX : Les bases pour commencer', 'L’expérience utilisateur est primordiale...', 'article-example.png', '2026-02-15 14:30:00', 2, 1);
