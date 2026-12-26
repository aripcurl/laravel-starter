# Image siap pakai: PHP 8.4 + Nginx + Composer (serversideup/php) + Node 22 untuk Vite.
# Tidak ada kompilasi ekstensi, jadi build cepat dan jarang gagal.
FROM node:22-trixie-slim AS node
FROM serversideup/php:8.4-fpm-nginx

USER root

# Node + npm untuk build aset Vite (Tailwind, Flux UI)
COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=node /usr/local/lib/node_modules /usr/local/lib/node_modules
RUN ln -s /usr/local/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
 && ln -s /usr/local/lib/node_modules/npm/bin/npx-cli.js /usr/local/bin/npx

# Samakan UID/GID www-data dengan user di laptop kamu (Linux/WSL),
# supaya file dari container tetap bisa kamu edit.
ARG USER_ID=1000
ARG GROUP_ID=1000
RUN docker-php-serversideup-set-id www-data ${USER_ID}:${GROUP_ID} \
 && docker-php-serversideup-set-file-permissions --owner ${USER_ID}:${GROUP_ID} --service fpm-nginx

COPY docker/php/php.ini /usr/local/etc/php/conf.d/zz-app.ini
COPY --chmod=755 docker/setup.sh /etc/entrypoint.d/40-laravel-setup.sh

USER www-data
