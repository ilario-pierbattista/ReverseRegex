ARG BASE=php:7.4-cli-alpine
FROM $BASE

RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer
RUN apk add --no-cache python3 git
# Some official images (e.g. 8.6) are built without mbstring, required by PHPUnit.
RUN php -m | grep -qix mbstring || { \
    apk add --no-cache oniguruma-dev $PHPIZE_DEPS && \
    docker-php-ext-install mbstring; }

RUN addgroup -g 1000 appuser && \
    adduser -D -u 1000 -G appuser -h /home/appuser appuser

USER 1000:1000
