ARG PHP_VERSION=8.5
FROM php:${PHP_VERSION}-cli-alpine

RUN set -eux; \
    apk add --no-cache --virtual .build-deps \
        $PHPIZE_DEPS \
        oniguruma-dev \
    ; \
    docker-php-ext-install -j"$(nproc)" pdo pdo_mysql mbstring; \
    apk del .build-deps; \
    apk add --no-cache oniguruma

COPY php.ini /usr/local/etc/php/conf.d/99-doctrine.ini
