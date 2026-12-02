#!/usr/bin/env bash
set -e

echo "Running composer..."
composer install --no-dev --no-interaction --prefer-dist --optimize-autoloader --working-dir=/var/www/html

if [ ! -f /var/www/html/vendor/autoload.php ]; then
    echo "ERROR: Composer install failed, vendor/autoload.php not found!"
    exit 1
fi

echo "Caching config..."
php artisan config:cache

echo "Caching routes..."
php artisan route:cache

echo "Running migrations..."
php artisan migrate --force