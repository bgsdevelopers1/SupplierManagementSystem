FROM php:8.2-apache

# Enable Apache mod_rewrite and configure PHP for production + legacy header() compatibility
RUN a2enmod rewrite \
    && { \
        echo "display_errors = Off"; \
        echo "log_errors = On"; \
        echo "output_buffering = 4096"; \
        echo "session.use_strict_mode = 1"; \
    } > /usr/local/etc/php/conf.d/app.ini

# Block direct HTTP access to SQL dumps, env files, and markdown/readme files
RUN { \
        echo '<FilesMatch "\.(sql|env|md|txt)$">'; \
        echo '    Require all denied'; \
        echo '</FilesMatch>'; \
    } > /etc/apache2/conf-available/security-files.conf \
    && a2enconf security-files

WORKDIR /var/www/html

COPY Supply_Management_System/ /var/www/html/

RUN chown -R www-data:www-data /var/www/html

# Render sets $PORT dynamically at runtime; bind Apache to it
CMD ["sh", "-c", "PORT=${PORT:-80}; sed -i \"s/Listen 80/Listen ${PORT}/g\" /etc/apache2/ports.conf && sed -i \"s/<VirtualHost \\*:80>/<VirtualHost *:${PORT}>/g\" /etc/apache2/sites-available/000-default.conf && exec apache2-foreground"]
