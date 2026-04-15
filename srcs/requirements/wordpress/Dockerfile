FROM debian:bookworm

# install php-fpm and the php extensions wordpress needs
# also install wget and tar to download wordpress
# and mariadb-client to check if the database is ready
RUN apt-get update && apt-get install -y \
    php-fpm \
    php-mysql \
    php-redis \
    wget \
    tar \
    mariadb-client \
    && rm -rf /var/lib/apt/lists/*

# install wp-cli, the wordpress command line tool
RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar \
    && mv wp-cli.phar /usr/local/bin/wp

# copy our setup script
COPY tools/setup_wp.sh /usr/local/bin/setup_wp.sh
RUN chmod +x /usr/local/bin/setup_wp.sh

# wordpress will live here
WORKDIR /var/www/wordpress

# php-fpm listens on port 9000
EXPOSE 9000

ENTRYPOINT ["setup_wp.sh"]
