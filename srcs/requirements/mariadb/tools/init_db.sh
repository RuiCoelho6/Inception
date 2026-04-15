#!/bin/bash
set -e

# create the folder mariadb needs for its socket file
# it doesn't exist by default in the container
mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld

# Load secrets into variables [cite: 118]
# These paths are where Docker mounts the secret files inside the container
if [ -f "/run/secrets/db_password" ]; then
    MYSQL_PASSWORD=$(cat /run/secrets/db_password)
fi

if [ -f "/run/secrets/db_root_password" ]; then
    MYSQL_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)
fi

# Only run the setup if the database doesn't exist yet
if [ ! -d "/var/lib/mysql/${MYSQL_DATABASE}" ]; then

    # Create the raw database files [cite: 97]
    mysql_install_db --user=mysql --datadir=/var/lib/mysql > /dev/null

    # Start MariaDB in bootstrap mode to run setup SQL [cite: 105]
    mysqld --user=mysql --bootstrap << EOF
FLUSH PRIVILEGES;

-- Set the root password
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';

-- Create the WordPress database [cite: 87, 88]
CREATE DATABASE IF NOT EXISTS ${MYSQL_DATABASE};

-- Create the user (ensure no 'admin' in username per subject) 
CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';

-- Give that user full access to the WordPress database
GRANT ALL PRIVILEGES ON ${MYSQL_DATABASE}.* TO '${MYSQL_USER}'@'%';

FLUSH PRIVILEGES;
EOF

fi

# Start the real MariaDB server as PID 1 [cite: 105]
# 'exec' ensures the script is replaced by the mysqld process [cite: 97, 102]
exec mysqld --user=mysql --bind-address=0.0.0.0
