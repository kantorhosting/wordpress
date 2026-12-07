# WordPress KantorHosting

Image WordPress untuk fitur **WordPress 1-klik** di [KantorHosting](https://kantorhosting.com).
Agent KH membangunnya langsung di worker dari repo ini, tanpa registry.

Isi:
- `wordpress:6-php8.3-apache` resmi + [wp-cli](https://wp-cli.org) (versi & checksum dipatok).
- `apache2-kh-init`:
  - jumlah proses Apache mengikuti batas memori container;
  - WordPress dipasang otomatis (`wp core install`) sebelum Apache menerima trafik, sehingga wizard `install.php` tidak pernah terbuka ke publik.
- `kh.ini`: unggah maks 64 MB, `memory_limit` 128 MB.

Env yang diisi KantorHosting:
- `WORDPRESS_DB_*`: koneksi ke DB MySQL managed;
- `KH_WP_URL`, `KH_WP_TITLE`, `KH_WP_ADMIN_USER`, `KH_WP_ADMIN_EMAIL`;
- `KH_WP_ADMIN_PASSWORD`: hanya sampai instalasi pertama.

File WordPress (`/var/www/html`) disimpan di volume permanen per situs.
