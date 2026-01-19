\# Rapport TP Séance 6 - SQL Avancé \& Sécurité



\## TP 1 : Requêtes Avancées

\* Utilisation de `LEFT JOIN` pour identifier les utilisateurs inactifs (sans commandes).

\* Utilisation de fonctions d'agrégation (`SUM`, `COUNT`) avec `GROUP BY` pour les statistiques de vente.



\## TP 2 : Injection SQL \& Prévention

\* \*\*Constat :\*\* Les requêtes concaténant directement les entrées utilisateur (ex: `... WHERE id = ` + input) sont vulnérables aux injections (ex: `1 OR 1=1`).

\* \*\*Solution :\*\* Mise en œuvre des \*\*Requêtes Préparées\*\*.

&nbsp;   \* Le SGBD sépare le code SQL des données.

&nbsp;   \* Les données injectées sont traitées comme du texte brut et non comme du code exécutable.



\## TP 3 : Vues et Transactions

\* \*\*Vues :\*\* Création de `VueCommandesDetails` pour simplifier l'accès aux données complexes et masquer la structure réelle des tables.

\* \*\*Transactions :\*\* Simulation d'un achat avec `START TRANSACTION`, `COMMIT` et `ROLLBACK` pour garantir l'intégrité des données (le stock n'est décrémenté que si la commande est créée avec succès).



\## TP 4 : Audit

\* Vérification du principe de moindre privilège pour l'utilisateur `app\_ecommerce`.

\* Confirmation que les tris dynamiques (`ORDER BY`) doivent être validés par une liste blanche (whitelist) côté applicatif.

