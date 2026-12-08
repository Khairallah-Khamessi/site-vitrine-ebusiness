-- 1. Création des tables
CREATE TABLE Clients (
    id_client INT PRIMARY KEY,
    nom VARCHAR(50),
    ville VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE Produits (
    id_produit INT PRIMARY KEY,
    nom_produit VARCHAR(100),
    categorie VARCHAR(50),
    prix DECIMAL(10, 2)
);

CREATE TABLE Commandes (
    id_commande INT PRIMARY KEY,
    id_client INT,
    id_produit INT,
    quantite INT,
    date_commande DATE,
    FOREIGN KEY (id_client) REFERENCES Clients(id_client),
    FOREIGN KEY (id_produit) REFERENCES Produits(id_produit)
);

-- 2. Insertion de données d'exemple
INSERT INTO Clients VALUES (1, 'Sami Ben Ali', 'Tunis', 'sami@email.tn');
INSERT INTO Clients VALUES (2, 'Ines Trabelsi', 'Sousse', 'ines@email.tn');

INSERT INTO Produits VALUES (101, 'PC Portable Pro', 'Informatique', 2400.00);
INSERT INTO Produits VALUES (102, 'Souris Sans Fil', 'Accessoires', 45.00);

INSERT INTO Commandes VALUES (1001, 1, 101, 1, '2026-11-15');
INSERT INTO Commandes VALUES (1002, 2, 102, 2, '2026-11-20');

-- 3. Requête d'analyse : Chiffre d'affaires par client
SELECT c.nom, SUM(p.prix * cmd.quantite) AS total_depense
FROM Clients c
JOIN Commandes cmd ON c.id_client = cmd.id_client
JOIN Produits p ON cmd.id_produit = p.id_produit
GROUP BY c.nom;
