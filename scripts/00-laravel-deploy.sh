#!/usr/bin/env bash
set -e  # Exit immediately on any error

echo "Running composer..."

# hirak/prestissimo is deprecated and only works with Composer 1.x.
# Skip it unless you're pinned to Composer 1; it will error on Composer 2.
# composer global require hirak/prestissimo

composer install --no-dev --no-interaction --prefer-dist --optimize-autoloader --working-dir=/var/www/html

# Verify vendor was actually created before running artisan
if [ ! -f /var/www/html/vendor/autoload.php ]; then
  echo "ERROR: vendor/autoload.php still missing after composer install"
  exit 1
fi

echo "Caching config..."
php /var/www/html/artisan config:cache

echo "Caching routes..."
php /var/www/html/artisan route:cache

echo "Running migrations..."
php /var/www/html/artisan migrate --force

echo "Deploy complete."