# WordPress untuk KantorHosting (dibangun agent KH di worker, lihat README).
FROM wordpress:6-php8.3-apache

# wp-cli: instalasi otomatis saat start pertama, jadi wizard install.php tidak
# pernah terbuka ke publik (bisa direbut bot yang memantau sertifikat baru).
ARG WP_CLI_VERSION=3.0.1
ARG WP_CLI_SHA512=1483f4d6e463633adf961044b8dee3d231e74a5b44351cc37705ae42d48314262bd8f026218347211fab8b515d270f678d9665b97359de90c050403c70b6b66d
RUN curl -fsSL -o /usr/local/bin/wp "https://github.com/wp-cli/wp-cli/releases/download/v${WP_CLI_VERSION}/wp-cli-${WP_CLI_VERSION}.phar" \
 && echo "${WP_CLI_SHA512}  /usr/local/bin/wp" | sha512sum -c - \
 && chmod +x /usr/local/bin/wp

COPY kh.ini /usr/local/etc/php/conf.d/kh.ini
COPY apache2-kh-init /usr/local/bin/apache2-kh-init

# Nama diawali "apache2": entrypoint resmi tetap menyalin WordPress ke
# /var/www/html dan membuat wp-config.php sebelum menjalankan skrip ini.
CMD ["apache2-kh-init"]
EXPOSE 80
