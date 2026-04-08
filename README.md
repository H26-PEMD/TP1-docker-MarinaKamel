# TP 1 Docker — Construction, Publication et Transfert d'Image

## 1. Présentation du projet
Ce projet consiste en la création d'une image Docker personnalisée servant un mini-site statique HTML. L'objectif est de démontrer la compréhension du cycle de vie des images (build, push, pull) ainsi que les mécanismes de sauvegarde locale (save/load) et d'exportation de conteneurs (export/import).

## 2. Image de base choisie
J'ai choisi l'image officielle **`nginx:alpine`**.
* **Justification :** Nginx est un serveur web standard, léger et extrêmement performant pour servir des fichiers statiques. La version **Alpine** est basée sur une distribution Linux très réduite, ce qui permet d'avoir une image finale compacte (environ 40 Mo), optimisant ainsi les temps de transfert sur Docker Hub.

## 3. Commandes principales utilisées
Voici les commandes clés exécutées durant le TP :

* **Construction :** `docker build -t marinakamel/premier-site-docker:1.0 .`
* **Exécution :** `docker run -d --name premier-site-docker-container -p 8080:80 marinakamel/premier-site-docker:1.0`
* **Tagging :** `docker tag [IMAGE_ID] marinakamel/premier-site-docker:1.0`
* **Publication :** `docker push marinakamel/premier-site-docker:1.0`
* **Sauvegarde :** `docker image save -o image_archive.tar marinakamel/premier-site-docker:1.0`
* **Exportation :** `docker container export premier-site-docker-container > export_fs.tar`

## 4. Vérification du fonctionnement
Le fonctionnement a été validé en accédant à l'URL `http://localhost:8080` via mon navigateur web. La page affichait correctement le titre "TP Docker - Marina" et le contenu HTML défini dans le fichier `index.html`. 
*Vérification interne :* `docker container ls` confirme que le conteneur `premier-site-docker-container` est bien "Up".

## 5. Publication sur Docker Hub
L'image est disponible publiquement sur mon registre Docker Hub :
* **Repository :** `marinakamel/premier-site-docker`
* **Tag :** `1.0`

## 6. Sauvegarde et restauration
Pour tester la portabilité hors-ligne, j'ai utilisé :
1. **Save :** Création d'un fichier `image_archive.tar` contenant toutes les couches de l'image.
2. **Suppression :** Suppression de l'image locale via `docker rmi`.
3. **Load :** Restauration de l'image à partir du fichier `.tar`. L'image est réapparue dans `docker image ls` avec tout son historique.

## 7. Export et import
J'ai manipulé le système de fichiers d'un conteneur :
1. **Export :** Extraction de l'état actuel du conteneur `premier-site-docker-container` vers `export_fs.tar`.
2. **Import :** Création d'une nouvelle image nommée `mon_image_importee:1.0`. 
*Note : Contrairement à la sauvegarde (save), cette image est "plate" et ne contient plus l'historique des commandes du Dockerfile original.*

## 8. Différences conceptuelles (Partie 10)

| Comparaison | Explication |
| :--- | :--- |
| **push** vs **save** | `push` synchronise l'image avec un registre distant (Cloud). `save` crée une archive physique locale sur le disque dur. |
| **load** vs **pull** | `load` importe une image depuis un fichier local. `pull` télécharge l'image depuis Docker Hub. |
| **save** vs **export** | `save` conserve les couches et métadonnées de l'image. `export` ne sauvegarde que le système de fichiers actuel (instantané). |
| **load** vs **import** | `load` restaure une image complète (avec couches). `import` crée une nouvelle image à partir d'un système de fichiers brut. |
| **Image** vs **Conteneur** | L'image est une archive statique (le plan). Le conteneur est l'instance vivante et isolée qui exécute l'image. |

## 9. Conclusion
Ce TP m'a permis de maîtriser les étapes essentielles de la gestion des images Docker, de la construction à la publication, en passant par les mécanismes de sauvegarde et d'exportation. J'ai également compris les différences fondamentales entre les commandes de gestion d'images et de conteneurs, ce qui est crucial pour une utilisation efficace de Docker dans des environnements de développement et de production.