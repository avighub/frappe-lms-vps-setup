#!/bin/bash
set -e

cd /home/frappe

if [ -d "frappe-bench/apps/frappe" ]; then
    echo "Bench already exists, starting Frappe..."
    cd frappe-bench
    bench start
    exit 0
fi

echo "Creating new bench..."
bench init --skip-redis-config-generation frappe-bench --version version-15
cd frappe-bench

# Configure services
bench set-mariadb-host mariadb
bench set-redis-cache-host redis:6379
bench set-redis-queue-host redis:6379
bench set-redis-socketio-host redis:6379

# Clean Procfile
sed -i '/redis/d' Procfile
sed -i '/watch/d' Procfile

# Install LMS
bench get-app lms
bench new-site ${SITE_NAME} \
  --mariadb-root-password ${MYSQL_ROOT_PASSWORD} \
  --admin-password ${FRAPPE_ADMIN_PASSWORD} \
  --no-mariadb-socket

bench --site ${SITE_NAME} install-app lms
bench --site ${SITE_NAME} clear-cache
bench use ${SITE_NAME}

bench start