\# Rapport TP Séance 5 - Bases de Données \& SQL



\## TP 1 : Modélisation Sécurisée

\* Conception d'un modèle pour e-commerce (Utilisateurs, Commandes, Produits).

\* \*\*Sécurité par design :\*\*

&nbsp;   \* Séparation des données d'authentification.

&nbsp;   \* Minimisation des données (pas de stockage complet des cartes bancaires).



\## TP 2 : Création SQL

\* Écriture du script SQL (voir `code\_source/script\_creation.sql`).

\* Utilisation de contraintes fortes :

&nbsp;   \* `UNIQUE` sur les emails pour éviter les doublons.

&nbsp;   \* `NOT NULL` sur les champs obligatoires.

&nbsp;   \* Stockage des mots de passe prévu pour être haché (`VARCHAR(255)`).



\## TP 3 : Chiffrement

\* Identification des champs sensibles nécessitant un chiffrement (ex: PII, données fiscales).

\* Choix technique : Utilisation de fonctions de hachage (Argon2/Bcrypt) pour les mots de passe avant insertion.



\## TP 4 : Gestion des Privilèges

\* Création d'un utilisateur applicatif `app\_ecommerce` avec droits limités.

\* Commandes appliquées :

&nbsp;   \* `GRANT SELECT, INSERT, UPDATE, DELETE` (CRUD uniquement).

&nbsp;   \* Refus des droits administratifs (`DROP`, `ALTER`) pour limiter l'impact en cas d'injection SQL.

