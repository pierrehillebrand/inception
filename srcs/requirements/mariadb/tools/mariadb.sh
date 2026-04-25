#!/bin/bash

set -e

MYSQL_ROOT_PASSWORD=$(cat /run/secrets/mysql_root_password)
MYSQL_PASSWORD=$(cat /run/secrets/mysql_password)

# Verif env
if [ -z "$MYSQL_DATABASE" ] || [ -z "$MYSQL_USER" ] || [ -z "$MYSQL_PASSWORD" ] || [ -z "$MYSQL_ROOT_PASSWORD" ]; then
    echo "Error: environment variables not available"
    exit 1
fi

# Start MariaDB
mysqld_safe --skip-grant-tables --skip-networking --datadir=/var/lib/mysql &

# Wait for MariaDB
echo "waiting for MariaDB"
while ! mysqladmin ping --silent; do
    sleep 1
done
echo "MariaDB started"

echo "FLUSH PRIVILEGES;" >> create_db.sql
echo "ALTER USER 'root'@'localhost' IDENTIFIED BY '$MYSQL_ROOT_PASSWORD';" >> create_db.sql
echo "CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;" >> create_db.sql
echo "CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';" >> create_db.sql
echo "GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%';" >> create_db.sql
echo "FLUSH PRIVILEGES;" >> create_db.sql

mariadb -u root -p"$MYSQL_ROOT_PASSWORD" < create_db.sql
rm create_db.sql
echo "ici?"

mysqladmin -u root -p"$MYSQL_ROOT_PASSWORD" shutdown
echo "after"

exec mysqld_safe --port=3306 --bind-address=0.0.0.0 --datadir=/var/lib/mysql
