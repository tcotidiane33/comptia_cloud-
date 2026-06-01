# Utiliser l'image officielle Nginx légère basée sur Alpine Linux
FROM nginx:alpine

# Copier le fichier HTML personnalisé dans le répertoire par défaut de Nginx
COPY index.html /usr/share/nginx/html/index.html

# Exposer le port 80 pour le trafic HTTP
EXPOSE 80

# Commande par défaut exécutée au lancement du conteneur
CMD ["nginx", "-g", "daemon off;"]
