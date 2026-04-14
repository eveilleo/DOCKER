# Utilisation de l'image de base
FROM debian:bookworm-slim

# Ajout de métadonnées (Labels)
LABEL maintainer="leo.eveille@viacesi.fr"
LABEL description="Image personnalisée pour une stack LAMP"

# Environnement non interactif pour éviter les blocages lors de l'installation
ENV DEBIAN_FRONTEND=noninteractive

# Installation des paquets Apache et PHP
RUN apt-get update && apt-get install -y \
    apache2 \
    php \
    libapache2-mod-php \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Définition du dossier de travail
WORKDIR /var/www/html

# Suppression de la page par défaut d'Apache
RUN rm index.html

# Copie des fichiers locaux (suppose que vous avez un fichier index.php dans le même dossier)
COPY ./src/ .

# Exposition du port 80
EXPOSE 80

# Configuration pour obtenir les logs (redirection vers la sortie standard)
RUN ln -sf /proc/self/fd/1 /var/log/apache2/access.log && \
    ln -sf /proc/self/fd/1 /var/log/apache2/error.log

# Commande pour démarrer Apache au lancement du conteneur
RUN echo "ServerName localhost" >> /etc/apache2/apache2.conf
CMD ["apachectl", "-D", "FOREGROUND"]
