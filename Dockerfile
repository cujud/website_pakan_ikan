FROM php:8.3-apache
RUN mv "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini" \
 && echo "date.timezone=Asia/Makassar" > "$PHP_INI_DIR/conf.d/timezone.ini" \
 && a2dismod -f autoindex
COPY index.html style.css script.js /var/www/html/
COPY image/ /var/www/html/image/
COPY Logo/ /var/www/html/Logo/
COPY backend-php/ /var/www/html/backend-php/