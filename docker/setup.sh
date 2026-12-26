#!/bin/sh
# Setup otomatis saat container "app" jalan. Langkah yang sudah beres akan dilewati.
set -e
cd /var/www/html

if [ ! -f .env ]; then
  echo "[setup] Membuat .env dari .env.example"
  cp .env.example .env
fi

if [ ! -f vendor/autoload.php ]; then
  echo "[setup] composer install (pertama kali agak lama)"
  composer install --no-interaction --prefer-dist --no-progress
fi

if ! grep -q '^APP_KEY=base64:' .env; then
  echo "[setup] php artisan key:generate"
  php artisan key:generate --force
fi

echo "[setup] Menunggu MySQL siap..."
i=0
until php -r 'try { new PDO("mysql:host=".getenv("DB_HOST").";port=3306", getenv("DB_USERNAME"), getenv("DB_PASSWORD")); } catch (Exception $e) { exit(1); }' 2>/dev/null; do
  i=$((i+1))
  if [ "$i" -ge 60 ]; then echo "[setup] MySQL belum bisa dihubungi"; exit 1; fi
  sleep 2
done

echo "[setup] php artisan migrate"
php artisan migrate --force

if [ ! -f public/build/manifest.json ]; then
  echo "[setup] npm install && npm run build (pertama kali agak lama)"
  npm install --no-audit --no-fund
  npm run build
fi

php artisan storage:link >/dev/null 2>&1 || true
echo "[setup] Selesai. Buka http://localhost:${APP_PORT:-8000}"
