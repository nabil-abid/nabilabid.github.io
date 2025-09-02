# Utiliser Nginx (léger et optimisé pour servir des fichiers statiques)
FROM nginx:alpine

# Supprimer la config par défaut
RUN rm -rf /usr/share/nginx/html/*

# Copier ton site statique (HTML/CSS/JS) dans le dossier nginx
COPY . /usr/share/nginx/html

# Exposer le port 80
EXPOSE 80

# Lancer nginx
CMD ["nginx", "-g", "daemon off;"]
