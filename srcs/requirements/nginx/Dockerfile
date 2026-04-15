FROM debian:bookworm

# install nginx and openssl
# openssl is needed to generate our self-signed SSL certificate
RUN apt-get update && apt-get install -y \
    nginx \
    openssl \
    # gettext-base provides the envsubst command
    # we use it to replace ${DOMAIN_NAME} in our nginx config
    gettext-base \
    && rm -rf /var/lib/apt/lists/*

# copy our nginx config and setup script
COPY conf/nginx.conf /etc/nginx/nginx.conf
COPY tools/setup_nginx.sh /usr/local/bin/setup_nginx.sh
RUN chmod +x /usr/local/bin/setup_nginx.sh

# nginx listens on port 443 for https
EXPOSE 443

ENTRYPOINT ["setup_nginx.sh"]
