#!/bin/sh

cd /var/www/html

echo "Waiting for database to be ready..."
until mysql -h "$WP_HOST" -u "$DB_USER" -p"$(cat $DB_PASSWORD_FILE)" -e "SELECT 1" > /dev/null 2>&1; do
    sleep 2
done
echo "Database is ready."

if [ ! -f "wp-settings.php" ]; then
    wp core download --allow-root --quiet
fi

if [ ! -f "wp-config.php" ]; then
    wp config create \
        --dbname=$DB_NAME \
        --dbuser=$DB_USER \
        --dbpass="$(cat $DB_PASSWORD_FILE)" \
        --dbhost=$WP_HOST \
        --allow-root \
        --quiet
fi

if ! wp core is-installed --allow-root; then
    wp core install \
        --url=$WP_URL \
        --title="$WP_TITLE" \
        --admin_user=$WP_ADMIN_USER \
        --admin_password="$(cat $WP_ADMIN_PASSWORD_FILE)" \
        --admin_email=$WP_ADMIN_EMAIL \
        --skip-email \
        --allow-root \
        --quiet

    if [ -n "$WP_USER" ] && [ -f "$WP_USER_PASSWORD_FILE" ]; then
        wp user create \
            $WP_USER \
            $WP_USER_EMAIL \
            --user_pass="$(cat $WP_USER_PASSWORD_FILE)" \
            --role=author \
            --allow-root \
            --quiet || true
    fi
fi

chown -R www-data:www-data /var/www/html

exec "$@"