#!/bin/sh

DB_ROOT_PASSWORD=$(cat "$DB_ROOT_PASSWORD_FILE")
DB_PASSWORD=$(cat "$DB_PASSWORD_FILE")

if [ ! -d "/var/lib/mysql/mysql" ]; then
    mysql_install_db --user=mysql --datadir=/var/lib/mysql
    mysqld --user=mysql --datadir=/var/lib/mysql --skip-networking &
    
    until mysqladmin ping --silent; do
        sleep 1
    done
    
    mysql << EOF
ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';
CREATE DATABASE IF NOT EXISTS ${DB_NAME};
DROP USER IF EXISTS '${DB_USER}'@'%';
DROP USER IF EXISTS '${DB_USER}'@'localhost';
CREATE USER '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'%';
FLUSH PRIVILEGES;
EOF
    mysqladmin -u root -p"${DB_ROOT_PASSWORD}" shutdown    
fi

exec "$@"
