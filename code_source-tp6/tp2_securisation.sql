-- TP 2 : Identification et Correction des Vulnérabilités

-- SCÉNARIO 1 : Authentification
-- [VULNÉRABLE]
-- SELECT * FROM Utilisateurs WHERE email = '$email' AND pass = '$pass';
-- Risque : Injection ' OR '1'='1 permet de se connecter sans mot de passe.

-- [SÉCURISÉ - Requête Préparée (Syntaxe SQL Standard)]
PREPARE login_safe FROM 'SELECT * FROM Utilisateurs WHERE email = ? AND mot_de_passe_hache = ?';
-- Les variables sont envoyées séparément, impossible d'altérer la logique SQL
SET @email = 'admin@example.com';
SET @pass = 'HashedPassword123';
EXECUTE login_safe USING @email, @pass;


-- SCÉNARIO 2 : Recherche
-- [VULNÉRABLE]
-- SELECT * FROM Produits WHERE nom LIKE '%$recherche%';
-- Risque : Injection UNION SELECT pour extraire des données d'autres tables.

-- [SÉCURISÉ]
PREPARE search_safe FROM 'SELECT * FROM Produits WHERE nom_produit LIKE ?';
SET @recherche = '%Laptop%';
EXECUTE search_safe USING @recherche;


-- SCÉNARIO 3 : Suppression
-- [VULNÉRABLE] 
-- DELETE FROM Utilisateurs WHERE id = $id;

-- [SÉCURISÉ]
PREPARE delete_safe FROM 'DELETE FROM Utilisateurs WHERE id_utilisateur = ?';
SET @id_to_delete = 5;
EXECUTE delete_safe USING @id_to_delete;