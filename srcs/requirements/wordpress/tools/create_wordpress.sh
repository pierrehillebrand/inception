#!/bin/bash

set -e

MYSQL_ROOT_PASSWORD=$(cat /run/secrets/mysql_root_password)
MYSQL_PASSWORD=$(cat /run/secrets/mysql_password)
WP_ADMIN_PASSWORD=$(cat /run/secrets/wp_admin_password)
WP_USER_PASSWORD=$(cat /run/secrets/wp_user_password)

if [ -z "$MYSQL_DATABASE" ] || [ -z "$MYSQL_USER" ] || [ -z "$MYSQL_PASSWORD" ] || [ -z "$WP_ADMIN_USER" ] || [ -z "$WP_ADMIN_PASSWORD" ] || [ -z "$WP_ADMIN_EMAIL" ]; then
    echo "Error: Required environment variables MYSQL, MYSQL_USER, MYSQL_PASSWORD, BASE_HOST, WP_ADMIN_USER, WP_ADMIN_PASSWORD, or WP_ADMIN_EMAIL are not set."
    exit 1
fi

# Create PHP-FPM socket directory
mkdir -p /run/php
chown www-data:www-data /run/php

# Test database connection
echo "Testing database connection..."
while ! mysqladmin ping -h"mariadb" -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" --silent; do
    echo "Database connection test failed. Retrying..."
    sleep 2
done
echo "Database connection successful!"

# Download WordPress if not present
if [ ! -f /var/www/html/wp-config.php ]; then
    echo "Setting up WordPress..."
    wp core download    --path=/var/www/html \
                        --allow-root

    wp config create    --path=/var/www/html \
                        --dbname=$MYSQL_DATABASE \
                        --dbuser=$MYSQL_USER \
                        --dbpass=$MYSQL_PASSWORD \
                        --dbhost=mariadb \
                        --allow-root

    wp core install     --path=/var/www/html \
                        --url="https://${DOMAIN_NAME}" \
                        --title="???" \
                        --admin_user="$WP_ADMIN_USER" \
                        --admin_password="$WP_ADMIN_PASSWORD" \
                        --admin_email="$WP_ADMIN_EMAIL" \
                        --allow-root

    wp user create      --path=/var/www/html \
                        "$WP_USER" \
                        "$WP_USER_EMAIL" \
                        --role=editor \
                        --user_pass="$WP_USER_PASSWORD" \
                        --allow-root
    
    echo "WordPress setup completed!"
else
    echo "WordPress already configured."
fi

sed -i 's/listen = \/run\/php\/php8.2-fpm.sock/listen = 0.0.0.0:9000/' /etc/php/8.2/fpm/pool.d/www.conf


# Start PHP-FPM in the foreground
exec php-fpm8.2 -F
