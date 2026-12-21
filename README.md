# TP 24 — Conteneurisation Spring Boot et Angular

Récupérer le [projet Smart Home du professeur](https://github.com/lachgar/smarthouse) avec `./prepare.sh`. Les projets se trouvent dans `Smart_Home_back` et `smartHome-front`.

## Test local

Ouvrir `Smart_Home_back` comme projet Maven dans IntelliJ avec Java 17. Renseigner localement `DB_USER` et `DB_PASSWORD` pour la base `smart-house` sur MariaDB. Lancer Angular depuis `smartHome-front` avec `npm ci` puis `npm start` sous Node.js 18.

![Démarrage de Smart Home dans IntelliJ](captures/00-intellij-backend.png)

Le bouton **Run** lance `AppareilApplication` sur le port 8085. Le journal confirme la connexion à MariaDB.

![Catégorie Éclairage dans le frontend Angular local](captures/01-categorie-angular.png)

Le formulaire Angular ajoute la catégorie Éclairage pendant le test local.

## Conteneurisation

Renseigner `DB_PASSWORD` dans un fichier local `.env`, puis lancer `podman-compose up -d --build`. Nginx écoute sur le port 80, Spring Boot sur 8085 et phpMyAdmin sur 8081. Le compte phpMyAdmin de cette composition est `lab`.

Sur ce poste, le serveur web et MariaDB occupent déjà les ports 80 et 3306. Définir `FRONTEND_PORT=8024` et `MARIADB_HOST_PORT=13324` pour ce test.

![Lampe du salon dans le frontend conteneurisé](captures/02-appareil-angular.png)

La lampe du salon est ajoutée depuis le frontend et associée à la catégorie Éclairage.

![Lampe du salon dans la table appareil de MariaDB](captures/03-appareil-mariadb.png)

phpMyAdmin affiche l’appareil enregistré dans `smart-house`.
