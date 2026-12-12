# MedCare – Gestion d'un cabinet médical

## 1. Présentation du projet

MedCare est une application web destinée à la gestion d'un cabinet médical. Elle permet aux patients de demander des rendez-vous et au personnel médical de gérer les demandes.

## 2. Technologies utilisées

- Java 17
- Jakarta EE
- JSP / Servlets
- JDBC
- MySQL
- HTML / CSS / JavaScript
- Maven
- Apache Tomcat 10

## 3. Prérequis

Avant d'exécuter le projet, installer :

- JDK 17
- Apache Maven
- MySQL Server
- Apache Tomcat 10
- Visual Studio Code

## 4. Installation de la base de données

1. Ouvrir MySQL Workbench.
2. Exécuter le fichier `database/schema.sql`.
3. Exécuter ensuite le fichier `database/data.sql`.

La base de données utilisée est : `MedCare`.

## 5. Configuration de la connexion

Ouvrir le fichier `ConnexionDB.java` et vérifier les paramètres de connexion :

- URL : `jdbc:mysql://localhost:3306/MedCare`
- Username : `root`
- Password : `0000`

Modifier ces paramètres selon la configuration locale de MySQL.

## 6. Compilation du projet

Ouvrir le terminal dans le dossier contenant `pom.xml`, puis exécuter :

```bash
mvn clean package
```

Le fichier WAR sera généré dans le dossier `target`.

## 7. Déploiement sur Tomcat 10

1. Copier le fichier WAR généré dans le dossier `webapps` de Tomcat.
2. Démarrer le serveur Tomcat.
3. Accéder à l'application depuis le navigateur.

## 8. Comptes de démonstration

Les comptes de démonstration doivent être configurés dans la table `utilisateur`.

Les mots de passe doivent être enregistrés sous forme de hash BCrypt valide.

## 9. Structure du projet


MedCare/
├── database/
│   ├── schema.sql
│   └── data.sql
├── src/
├── pom.xml
└── README.md


## 10. Dépôt GitHub

Lien du dépôt GitHub : À compléter.