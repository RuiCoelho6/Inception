#!/bin/bash
set -e

# Load passwords from Docker secrets
MYSQL_PASSWORD=$(cat /run/secrets/db_password)
WP_ADMIN_PASSWORD=$(grep 'WP_ADMIN_PASSWORD' /run/secrets/credentials | cut -d'=' -f2)
WP_USER_PASSWORD=$(grep 'WP_USER_PASSWORD' /run/secrets/credentials | cut -d'=' -f2)

# wait for mariadb to be ready
until mariadb -h mariadb -u "${MYSQL_USER}" -p"${MYSQL_PASSWORD}" "${MYSQL_DATABASE}" -e "SELECT 1;" > /dev/null 2>&1; do
    echo "waiting for mariadb to be ready..."
    sleep 2
done

# only install wordpress if it hasn't been installed yet
if [ ! -f /var/www/wordpress/wp-config.php ]; then

    # download wordpress into our working directory
    wp core download --allow-root

    # mariadb is the hostname because that's the container name in docker-compose
    wp config create \
        --allow-root \
        --dbname="${MYSQL_DATABASE}" \
        --dbuser="${MYSQL_USER}" \
        --dbpass="${MYSQL_PASSWORD}" \
        --dbhost=mariadb

    # install wordpress with our site settings
    wp core install \
        --allow-root \
        --url="${DOMAIN_NAME}" \
        --title="Inception" \
        --admin_user="${WP_ADMIN_USER}" \
        --admin_password="${WP_ADMIN_PASSWORD}" \
        --admin_email="${WP_ADMIN_EMAIL}"

    # create a second regular user
    # the subject requires two users in the database
    wp user create \
        --allow-root \
        "${WP_USER}" "${WP_USER_EMAIL}" \
        --user_pass="${WP_USER_PASSWORD}" \
        --role=author
fi

# configure php-fpm to listen on port 9000
CONF_FILE=$(find /etc/php -name www.conf)
sed -i 's|listen = /run/php/php.*-fpm.sock|listen = 9000|' "$CONF_FILE"

# start php-fpm in the foreground as PID 1
# we need to find the right version dynamically since it's in a versioned folder
PHP_FPM_BIN=$(ls /usr/sbin/php-fpm* | head -n 1)
echo "Starting PHP-FPM: $PHP_FPM_BIN"
exec "$PHP_FPM_BIN" -F
