FROM richarvey/nginx-php-fpm:latest

# Copy your application files into the container
COPY . .

# Set the web root to Laravel's public directory
ENV WEBROOT /var/www/html/public

# Set production environment variables
ENV APP_ENV production
ENV APP_DEBUG false
ENV LOG_CHANNEL stderr

# Allow composer to run as root
ENV COMPOSER_ALLOW_SUPERUSER 1

# Run the startup script
CMD ["/start.sh"]