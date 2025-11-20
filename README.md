# Projet de Génération de Code-barres avec Barcode4J et Jakarta EE

Ce projet est une application web dynamique Maven conçue pour être déployée sur un serveur Wildfly 27. Elle permet de générer un code-barres 2D (Datamatrix) à partir d'un formulaire web.

## 1. Contexte Technique
- **Type de projet :** Maven Web Application
- **Serveur d'application :** Wildfly 27.0.0 (Jakarta EE 10)
- **Bibliothèque principale :** `net.sf.barcode4j:barcode4j:2.1`
- **IDE Cible :** Eclipse IDE for Enterprise Java and Web Developers

## 2. Prérequis
Avant de commencer, assurez-vous d'avoir installé les outils suivants :
- **Java JDK 11** ou supérieur.
- **Eclipse IDE for Enterprise Java and Web Developers**.
- **Wildfly 27.0.0** (ou une version compatible avec Jakarta EE 10) téléchargé et décompressé sur votre disque.
- **Apache Maven** (généralement intégré dans les versions récentes d'Eclipse).

## 3. Importation du Projet dans Eclipse

1.  Lancez Eclipse IDE.
2.  Allez dans le menu `File > Import...`.
3.  Dans la boîte de dialogue, choisissez `Maven > Existing Maven Projects` et cliquez sur `Next`.
4.  Cliquez sur `Browse...` et naviguez jusqu'au répertoire racine où se trouve ce projet (là où le fichier `pom.xml` est situé).
5.  Le projet `barcode-app` devrait apparaître dans la liste. Assurez-vous qu'il est coché.
6.  Cliquez sur `Finish`.

Eclipse va importer le projet et télécharger les dépendances Maven nécessaires.

## 4. Configuration du Serveur Wildfly dans Eclipse

1.  Ouvrez la vue **Servers** en allant dans `Window > Show View > Servers`.
2.  Si aucun serveur n'est configuré, cliquez sur le lien `No servers are available. Click this link to create a new server...`.
3.  Dans la liste, choisissez `JBoss > Wildfly 27` et cliquez sur `Next`.
    *   **Note :** Si vous ne voyez pas Wildfly dans la liste, vous devrez peut-être installer les "JBoss Tools" depuis l'Eclipse Marketplace (`Help > Eclipse Marketplace...`).
4.  Pour le `Home Directory`, cliquez sur `Browse...` et sélectionnez le répertoire où vous avez décompressé Wildfly.
5.  Cliquez sur `Next`, puis `Finish`. Le serveur est maintenant configuré.

## 5. Déploiement et Exécution de l'Application

1.  Dans la vue **Servers**, faites un clic droit sur votre serveur Wildfly 27 et choisissez `Add and Remove...`.
2.  Dans la boîte de dialogue, sélectionnez `barcode-app` dans la colonne de gauche (`Available`) et cliquez sur `Add >` pour le déplacer vers la colonne de droite (`Configured`).
3.  Cliquez sur `Finish`.
4.  Démarrez le serveur en faisant un clic droit dessus et en sélectionnant `Start`. Attendez que la console indique que le serveur a démarré et que l'application est déployée.
5.  Ouvrez votre navigateur web et accédez à l'URL suivante :
    [http://localhost:8080/barcode-app/](http://localhost:8080/barcode-app/)
6.  Le formulaire de saisie du code et du libellé produit doit s'afficher.
7.  Remplissez les champs et cliquez sur "Générer le code-barre". La page de résultat affichera le libellé et l'image du code-barres Datamatrix.

Le projet est maintenant prêt à être utilisé !
