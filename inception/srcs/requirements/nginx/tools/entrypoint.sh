#!/bin/sh

/usr/local/bin/generate_ssl.sh
/usr/local/bin/setup_nginx.sh

exec "$@"