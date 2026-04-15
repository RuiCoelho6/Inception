#!/bin/bash

# if anything fails, stop immediately
set -e

# create the folder to store our ssl certificate
mkdir -p /etc/nginx/ssl

# generate a self-signed ssl certificate valid for 365 days
# -x509 means self-signed
# -nodes means no password on the key
# -subj fills in the certificate info without prompting
openssl req -x509 -nodes -days 365 \
    -newkey rsa:2048 \
    -keyout /etc/nginx/ssl/nginx.key \
    -out /etc/nginx/ssl/nginx.crt \
    -subj "/CN=${DOMAIN_NAME}"

# replace the ${DOMAIN_NAME} placeholder in our nginx config
# with the actual domain name from the environment variable
envsubst '${DOMAIN_NAME}' < /etc/nginx/nginx.conf > /etc/nginx/nginx_final.conf
mv /etc/nginx/nginx_final.conf /etc/nginx/nginx.conf

# start nginx in the foreground as PID 1
exec nginx -g 'daemon off;'
