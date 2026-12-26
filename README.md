# Laravel Starter (Docker + MySQL + skill AI)

Starter web app siap pakai: **Laravel 13 + Livewire 4 + Flux UI**, jalan di **Docker** dengan **MySQL 8.4**.
Sudah ada login, register, verifikasi email, 2FA, halaman profil, dan dashboard.
Ditambah skill untuk Claude Code supaya AI bisa langsung bikin fitur di project ini.

## Yang perlu ada di laptop

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (Windows/Mac) atau Docker Engine + Compose (Linux)
- Git
- Opsional: [Claude Code](https://claude.com/claude-code) kalau mau dibantu AI

Tidak perlu install PHP, Composer, Node, atau MySQL di laptop.

## Langkah jalanin

```bash
git clone <url-repo-ini> laravel-starter
cd laravel-starter
docker compose up -d --build
docker compose logs -f app
```

Tunggu sampai muncul `[setup] Selesai`. Pertama kali agak lama (download image, composer install, npm build).
Setelah itu buka **http://localhost:8000** dan klik Register.
Email verifikasi masuk ke **Mailpit** di **http://localhost:8025** (kotak surat lokal). Klik tombol Verify di email itu, lalu kamu masuk ke dashboard.

Pengguna Linux/WSL: kalau ada error izin file, jalankan
`USER_ID=$(id -u) GROUP_ID=$(id -g) docker compose up -d --build`.

## Install skill AI (Laravel Boost)

```bash
docker compose exec app php artisan boost:install --guidelines --skills
```

Perintah ini memasang aturan dan skill resmi Laravel untuk AI (Livewire, Flux UI, Tailwind, Fortify, testing) ke `CLAUDE.md` dan `.claude/skills/`.
Skill `laravel-starter` (cara kerja di Docker dan resep bikin CRUD) sudah ada di repo ini.

## Bikin fitur pakai Claude Code

Buka folder project di terminal, jalankan `claude`, lalu minta misalnya:

> Buat fitur catatan: judul dan isi, tiap user hanya lihat catatannya sendiri. Tambahkan menu di sidebar dan test-nya.

Claude akan membuat migration, model, halaman Livewire, route, menu, dan test, lalu menjalankan semuanya di dalam Docker.
Refresh http://localhost:8000 untuk lihat hasilnya.

## Perintah yang sering dipakai

| Keperluan | Perintah |
|---|---|
| Jalankan | `docker compose up -d` |
| Berhenti | `docker compose down` |
| Artisan | `docker compose exec app php artisan <perintah>` |
| Test | `docker compose exec app php artisan test` |
| Build ulang CSS/JS | `docker compose exec app npm run build` |
| Reset total (hapus database) | `docker compose down -v && docker compose up -d --build` |

Port: web 8000, Mailpit 8025, MySQL 3307 (user `laravel`, password `secret`, database `laravel`).
Kalau port bentrok, tambahkan `APP_PORT=8080` atau `DB_PORT_HOST=3308` di `.env`, lalu `docker compose up -d`.

## Isi repo

- Starter kit resmi Laravel Livewire (MIT) dari https://github.com/laravel/livewire-starter-kit
- `Dockerfile`, `docker-compose.yml`, `docker/setup.sh`: Docker dan setup otomatis, image dasar `serversideup/php:8.4-fpm-nginx`
- `.claude/skills/laravel-starter/`: skill Claude Code untuk project ini
- Laravel Boost (MIT) sebagai dev dependency

Lisensi: MIT. Password di atas hanya untuk lokal, ganti sebelum dipakai di server.
