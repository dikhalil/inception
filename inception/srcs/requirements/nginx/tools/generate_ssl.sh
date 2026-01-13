#!/bin/sh

SSL_DIR="/etc/nginx/ssl"

mkdir -p $SSL_DIR

if [ ! -f "$SSL_DIR/server.crt" ] || [ ! -f "$SSL_DIR/server.key" ]; then
  openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout $SSL_DIR/server.key \
    -out $SSL_DIR/server.crt \
    -subj "/C=JO/ST=Amman/L=Amman/O=42/OU=42/CN=${DOMAIN_NAME}"
fi

