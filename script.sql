drop database if exists prototype;
create database prototype;
USE prototype ;

CREATE TABLE Utilisateur (
    id_user INT PRIMARY KEY,
    nom VARCHAR(50),
    prenom VARCHAR(50)
);

CREATE TABLE Article (
    id_article INT PRIMARY KEY,
    titre VARCHAR(100),
    datepub DATE,
    status  enum ('publie','archive'),
    id_user INT,
    FOREIGN KEY (id_user) REFERENCES Utilisateur(id_user)
);

INSERT INTO Utilisateur VALUES
(1, 'Alami', 'Ahmed'),
(2, 'Benali', 'Youssef'),
(3, 'El Idrissi', 'Khalid'),
(4, 'Saidi', 'Omar'),
(5, 'Fassi', 'Amine'),
(6, 'Karimi', 'Sara'),
(7, 'El Mansouri', 'Hassan'),
(8, 'Tahiri', 'Imane'),
(9, 'Bennani', 'Ayoub'),
(10, 'El Amrani', 'Nadia');

INSERT INTO Article VALUES
(1, 'Apprendre SQL', '2025-01-10', 'publie', 1),
(2, 'Les bases des bases de données', '2025-01-18', 'publie', 1),
(3, 'MySQL avancé et optimisation', '2025-02-05', 'archive', 3),
(4, 'Introduction à PHP', '2025-02-20', 'publie', 4),
(5, 'Framework Laravel expliqué', '2025-03-01', 'publie', 5),
(6, 'HTML et CSS pour le web', '2025-03-18', 'archive', 6),
(7, 'JavaScript pour débutants', '2025-04-02', 'publie', 7),
(8, 'Développement avec React JS', '2025-04-15', 'publie', 8),
(9, 'Node JS et backend', '2025-05-01', 'archive', 9),
(10, 'Sécurité des applications web', '2026-05-20', 'publie', 10);

select * from article;
select * from utilisateur;