#!/usr/bin/env bash
set -e

echo "Installing Composer dependencies..."
composer install --no-dev --optimize-autoloader --working-dir=/var/www/html

echo "Caching Laravel config and routes..."
php artisan config:cache
php artisan route:cache

echo "Running database migrations..."
php artisan migrate --force