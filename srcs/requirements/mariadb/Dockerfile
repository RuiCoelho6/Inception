# Start from a fresh Debian 12 system
FROM debian:bookworm

# Install MariaDB and clean up the cache after
RUN apt-get update && apt-get install -y mariadb-server && \
    rm -rf /var/lib/apt/lists/*

# copy our custom mariadb configuration
COPY conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

# Copy setup script into the container because it's its own mini-system so it can't access outisde files
# Why /usr/local/bin/? That folder is in the system's PATH inside the container, meaning you can run init_db.sh from anywhere without typing the full path
COPY tools/init_db.sh /usr/local/bin/init_db.sh

# Make the script executable
RUN chmod +x /usr/local/bin/init_db.sh

# The database listens on port 3306
EXPOSE 3306

# When the container starts, run the script
ENTRYPOINT ["init_db.sh"]
