# 🐳 Laboratoire 2 : Conteneurisation avec Docker

Ce laboratoire pratique vous permet d'assimiler les concepts du **Domaine 5 (DevOps)** concernant la conteneurisation et l'isolation des applications.

---

## 🎯 Objectifs pédagogiques
1.  Comprendre la structure d'un fichier `Dockerfile`.
2.  Construire (build) une image de conteneur personnalisée.
3.  Lancer (run) et tester un conteneur web localement.

---

## 💻 Instructions d'exécution

### Étape 1 : Prérequis
Installez [Docker Desktop](https://www.docker.com/products/docker-desktop/) sur votre machine (Windows, Mac ou Linux) et assurez-vous qu'il est en cours d'exécution.

### Étape 2 : Build de l'image
Depuis le répertoire de cet exercice, construisez l'image Docker nommée `comptia-nginx` :
```bash
docker build -t comptia-nginx .
```
*(Le `.` indique que le Dockerfile se trouve dans le répertoire courant)*

### Étape 3 : Lancement du conteneur
Lancez le conteneur en arrière-plan en associant le port 8080 de votre machine hôte au port 80 exposé par le conteneur :
```bash
docker run -d -p 8080:80 --name mon-web-comptia comptia-nginx
```

### Étape 4 : Test
Ouvrez votre navigateur web et accédez à l'adresse suivante :
👉 `http://localhost:8080`
Vous devriez voir s'afficher la page personnalisée "Lab Docker Réussi !".

### Étape 5 : Nettoyage
Arrêtez et supprimez le conteneur pour libérer le port et les ressources :
```bash
docker stop mon-web-comptia
docker rm mon-web-comptia
```

---

## 📝 Questions clés pour l'examen (À retenir)
*   **Quelle est l'instruction `FROM` ?** Elle spécifie l'image de base à partir de laquelle vous construisez (ici, une image Nginx légère).
*   **Quelle est la différence entre `COPY` et `ADD` dans un Dockerfile ?**
    *   `COPY` copie simplement des fichiers locaux vers le conteneur.
    *   `ADD` possède des fonctionnalités supplémentaires, comme le téléchargement de fichiers depuis des URL distantes ou l'extraction automatique d'archives tar.
*   **Quelle est la différence fondamentale entre conteneur et machine virtuelle ?** Les conteneurs partagent le système d'exploitation de l'hôte (le noyau Linux), ce qui les rend beaucoup plus légers, rapides à démarrer et économes en ressources qu'une VM qui embarque son propre système d'exploitation complet (OS invité).
