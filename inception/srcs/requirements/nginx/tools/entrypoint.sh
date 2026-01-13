#!/bin/sh

# Fix ownership of the WordPress volume
chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

/usr/local/bin/generate_ssl.sh
/usr/local/bin/setup_nginx.sh

exec "$@"