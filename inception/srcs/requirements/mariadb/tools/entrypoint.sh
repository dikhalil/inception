#!/bin/sh

export DB_NAME=${DB_NAME:-wordpress};
export DB_USER=${DB_USER:dikhalil};
export DB_ROOT_PASSWORD=123456789;
export DB_PASSWORD=987654321
# export DB_ROOT_PASSWORD=$(cat /secrets/db_root_password.txt)  
# export DB_PASSWORD=$(cat /secrets/db_password.txt)          
mariadb-install-db --user=mysql --basedir=/usr --datadir=/var/lib/mysql
mysqld_safe --user=mysql &

if [ ! -d "/var/lib/mysql/mysql" ]; then
    mariadb <<EOF
CREATE DATABASE IF NOT EXISTS wordpress;
CREATE USER IF NOT EXISTS 'wp_user'@'%' IDENTIFIED BY '$DB_PASSWORD';
CREATE USER IF NOT EXISTS 'wp_user'@'localhost' IDENTIFIED BY '$DB_PASSWORD';
GRANT ALL PRIVILEGES ON wordpress.* TO 'wp_user'@'%';
GRANT ALL PRIVILEGES ON wordpress.* TO 'wp_user'@'localhost';
FLUSH PRIVILEGES;
EOF
fi
killall mysqld_safe
exec "$@"
