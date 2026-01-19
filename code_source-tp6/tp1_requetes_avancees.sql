-- TP 1 : Requêtes SQL Avancées

-- 1. Utilisateurs sans commande (LEFT JOIN + IS NULL)
SELECT U.nom, U.email
FROM Utilisateurs U
LEFT JOIN Commandes C ON U.id_utilisateur = C.id_utilisateur
WHERE C.id_commande IS NULL;

-- 2. Montant total dépensé par utilisateur (GROUP BY)
SELECT U.nom, U.prenom, SUM(C.montant_total) as total_depense
FROM Utilisateurs U
JOIN Commandes C ON U.id_utilisateur = C.id_utilisateur
GROUP BY U.id_utilisateur;

-- TP 3 : Vues et Transactions

-- Création de la Vue (Sécurité : Masque la complexité et les tables sources)
CREATE OR REPLACE VIEW VueCommandesDetails AS
SELECT 
    C.id_commande, 
    C.date_commande, 
    C.montant_total, 
    U.nom AS nom_client, 
    U.email
FROM Commandes C
JOIN Utilisateurs U ON C.id_utilisateur = U.id_utilisateur;

-- Test de la vue
SELECT * FROM VueCommandesDetails;

-- Simulation de Transaction (Achat produit)
START TRANSACTION;
    -- Etape 1 : Décrémenter le stock (ID Produit 1)
    UPDATE Produits SET stock = stock - 1 WHERE id_produit = 1;
    
    -- Etape 2 : Créer la commande
    INSERT INTO Commandes (id_utilisateur, montant_total) VALUES (1, 99.99);
    
    -- Si tout est OK :
    COMMIT;
    -- En cas d'erreur, on ferait : ROLLBACK;