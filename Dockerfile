FROM php:8.5-cli

# Install required system packages and PHP extensions
RUN apt-get update && apt-get install -y --no-install-recommends \
    libicu-dev \
    libsqlite3-dev \
    unzip \
    && docker-php-ext-install \
        intl \
        pdo_sqlite \
    && rm -rf /var/lib/apt/lists/*

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /app

ENV CI_ENVIRONMENT=production

COPY docker/php.ini /usr/local/etc/php/conf.d/zz-app.ini

# Copy Composer files first for better Docker caching
COPY composer.json composer.lock ./

# Install production dependencies
RUN composer install \
    --no-dev \
    --prefer-dist \
    --no-interaction \
    --no-progress \
    --optimize-autoloader

# Copy application
COPY . .
COPY .env.example .env

# Make CodeIgniter writable directory available
RUN mkdir -p \
    writable/cache \
    writable/logs \
    writable/session \
    writable/uploads \
    && chown -R www-data:www-data writable \
    && chmod -R 750 writable \
    && chown www-data:www-data .env \
    && chmod 640 .env

RUN chmod 755 docker/entrypoint.sh

EXPOSE 10000

USER www-data
ENTRYPOINT ["./docker/entrypoint.sh"]
