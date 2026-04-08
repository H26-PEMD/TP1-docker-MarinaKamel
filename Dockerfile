# 1. une image légère dédiée au service Web
FROM nginx:alpine

# 2. Métadonnées 
LABEL maintainer="marinakamel909@gmail.com"
LABEL version="1.0"
LABEL description="Image pour le TP Docker - Site Statique"

# 3. Nginx cherche les fichiers à diffuser dans ce dossier précis :
# /usr/share/nginx/html/
COPY ./index.html /usr/share/nginx/html/index.html

# 4. Exposer le port 80 pour documenter le fonctionnement
EXPOSE 80

# Pas besoin de CMD, l'image de base 'nginx:alpine' contient déjà la commande pour démarrer le serveur.