\# Rapport TP Séance 4 - HTTP \& Sécurité



\## TP 1 : Analyse Wireshark

\* Capture du trafic sur le port 80.

\* \*\*Constat :\*\* Les identifiants envoyés via le formulaire de connexion (POST) sont visibles en clair dans les paquets TCP/HTTP. Cela confirme la vulnérabilité du protocole HTTP.



\## TP 2 : Configuration HTTPS

\* Génération des clés et du certificat auto-signé via OpenSSL.

\* Activation du module `mod\_ssl` sur Apache.

\* \*\*Résultat :\*\* Accès réussi à `https://localhost`. Le navigateur affiche un avertissement de sécurité (normal pour un certificat auto-signé), mais la connexion est chiffrée.



\## TP 3 : Simulation MITM

\* Compréhension des risques d'interception. Sur un flux HTTP, un attaquant peut modifier le contenu à la volée. HTTPS empêche cela grâce à l'intégrité des données garantie par TLS.



\## TP 4 : Headers de Sécurité

\* Ajout des directives dans la configuration Apache.

\* \*\*Vérification :\*\* L'inspecteur réseau (DevTools) montre bien la présence des headers :

&nbsp;   \* `Strict-Transport-Security` (Force HTTPS)

&nbsp;   \* `X-Frame-Options: SAMEORIGIN` (Anti-Clickjacking)

&nbsp;   \* `Content-Security-Policy` (Anti-XSS)

