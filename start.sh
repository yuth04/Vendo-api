#!/usr/bin/env bash

# Install dependencies
composer install --no-dev --working-dir=/var/www/html

# 1. Clear any old cached files from previous deploys
php artisan optimize:clear

# 2. Create fresh caches
php artisan config:cache
php artisan route:cache

# 3. Run database migrations
php artisan migrate --force