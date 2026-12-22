# =====================================================================
# FR : Dockerfile du conteneur "web" : Apache + PHP 8.3
# EN : Dockerfile of the "web" container: Apache + PHP 8.3
# =====================================================================

# FR : Image officielle : Apache déjà configuré avec PHP 8.3
# EN : Official image: Apache already set up with PHP 8.3
FROM php:8.3-apache

# FR : Outils utiles dans le terminal de VS Code :
#      git (versionner et pousser sur GitHub), git-lfs (le dépôt est
#      configuré pour Git LFS : sans lui, git push est refusé), le client
#      mysql (taper du SQL en ligne de commande), unzip
# EN : Useful tools in the VS Code terminal:
#      git (version and push to GitHub), git-lfs (the repository is set up
#      for Git LFS: without it, git push is refused), the mysql client
#      (type SQL on the command line), unzip
RUN apt-get update \
    && apt-get install -y --no-install-recommends git git-lfs unzip default-mysql-client \
    && git lfs install --system \
    && rm -rf /var/lib/apt/lists/*

# FR : L'extension PDO MySQL : sans elle, new PDO('mysql:...') échoue
#      avec "could not find driver"
# EN : The PDO MySQL extension: without it, new PDO('mysql:...') fails
#      with "could not find driver"
RUN docker-php-ext-install pdo_mysql

# FR : Réglages PHP pour l'apprentissage :
#      - afficher les erreurs dans la page (comme XAMPP)
#      - avec host=localhost, PDO passe par le socket partagé avec MySQL
#      - fuseau horaire français
# EN : PHP settings for learning:
#      - show errors in the page (as XAMPP does)
#      - with host=localhost, PDO goes through the socket shared with MySQL
#      - French time zone
RUN { \
        echo 'display_errors = On'; \
        echo 'error_reporting = E_ALL'; \
        echo 'pdo_mysql.default_socket = /var/run/mysqld/mysqld.sock'; \
        echo 'mysqli.default_socket = /var/run/mysqld/mysqld.sock'; \
        echo 'date.timezone = Europe/Paris'; \
    } > /usr/local/etc/php/conf.d/ludotheque.ini

# FR : Le client mysql du terminal utilise lui aussi le socket partagé :
#      il suffit de taper "mysql -u root" dans le terminal
# EN : The mysql client in the terminal also uses the shared socket:
#      just type "mysql -u root" in the terminal
RUN mkdir -p /etc/mysql/conf.d \
    && printf '[client]\nsocket=/var/run/mysqld/mysqld.sock\n' > /etc/mysql/conf.d/socket.cnf

# FR : Page d'accueil http://<adresse>/ : redirige vers le dossier du projet
# EN : Home page http://<address>/: redirects to the project folder
RUN echo '<?php header("Location: /projet/");' > /var/www/html/index.php