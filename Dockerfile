FROM php:8.2-apache

RUN docker-php-ext-install pdo_mysql \
    && a2enmod rewrite headers

# Serve the public/ directory as the website document root.
RUN sed -ri 's!/var/www/html!/var/www/html/public!g' \
      /etc/apache2/sites-available/*.conf \
      /etc/apache2/apache2.conf \
      /etc/apache2/conf-available/*.conf \
    && printf '<Directory /var/www/html/public>\n    AllowOverride All\n    Require all granted\n</Directory>\n' \
      > /etc/apache2/conf-available/public-directory.conf \
    && a2enconf public-directory

COPY . /var/www/html/
RUN chown -R www-data:www-data /var/www/html

EXPOSE 8080
CMD ["sh", "-c", "PORT=${PORT:-8080}; sed -i \"s/^Listen 80$/Listen 0.0.0.0:${PORT}/\" /etc/apache2/ports.conf; sed -i \"s#<VirtualHost \\*:80>#<VirtualHost *:${PORT}>#\" /etc/apache2/sites-available/000-default.conf; apache2-foreground"]
