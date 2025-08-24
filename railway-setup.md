# Panduan Hosting Aplikasi Laravel di Railway

## Prasyarat

1. Akun GitHub
2. Akun Railway (https://railway.app)
3. Railway CLI (opsional, untuk deploy dari lokal)

## Langkah-langkah Deployment

### 1. Persiapkan Repository GitHub

-   Pastikan aplikasi Laravel sudah di-push ke repository GitHub
-   File yang sudah disiapkan untuk Railway:
    -   `railway.json` - Konfigurasi build dan environment variables
    -   `Procfile` - Perintah untuk menjalankan aplikasi
    -   `railway.toml` - Konfigurasi Railway
    -   `.env` - Environment variables (akan diatur di Railway dashboard)

### 2. Deploy melalui GitHub Integration

1. Login ke Railway dashboard (https://railway.app)
2. Klik "New Project"
3. Pilih "Deploy from GitHub repo"
4. Pilih repository yang berisi aplikasi Laravel
5. Railway akan otomatis mendeteksi dan melakukan deploy

### 3. Konfigurasi Environment Variables di Railway

Setelah deploy, atur environment variables di Railway dashboard:

**Required Variables:**

-   `APP_KEY` - Generate dengan: `php artisan key:generate --show`
-   `APP_ENV` - Set ke `production`
-   `APP_DEBUG` - Set ke `false`
-   `APP_URL` - URL aplikasi Anda di Railway

**Database Variables (jika menggunakan database):**

-   `DB_CONNECTION` - `mysql` atau `pgsql`
-   `DB_HOST` - Host database dari Railway
-   `DB_PORT` - Port database
-   `DB_DATABASE` - Nama database
-   `DB_USERNAME` - Username database
-   `DB_PASSWORD` - Password database

### 4. Setup Database (Opsional)

Jika aplikasi membutuhkan database:

1. Di Railway dashboard, tambahkan service "MySQL" atau "PostgreSQL"
2. Railway akan otomatis menyediakan connection string
3. Copy environment variables yang dihasilkan ke aplikasi

### 5. Run Migrations dan Seeders

Setelah deploy, jalankan perintah berikut melalui Railway dashboard atau CLI:

```bash
php artisan migrate --force
php artisan db:seed --force
```

### 6. Build Assets (jika menggunakan Vite)

Pastikan untuk build assets production:

```bash
npm run build
```

## File Konfigurasi yang Telah Disiapkan

### railway.json

Mengatur pengaturan build dan environment variables default.

### Procfile

Menentukan perintah untuk menjalankan aplikasi Laravel.

### railway.toml

Konfigurasi Railway dengan builder Nixpacks.

### .env

File environment variables template yang dapat disesuaikan.

## Troubleshooting

### Common Issues:

1. **APP_KEY tidak ada** - Pastikan untuk generate dan set APP_KEY di environment variables
2. **Database connection error** - Periksa database credentials di Railway
3. **Storage permissions** - Pastikan storage folder writable
4. **Asset tidak loading** - Pastikan sudah run `npm run build`

### Perintah Berguna:

```bash
# Generate APP_KEY
php artisan key:generate --show

# Run migrations
php artisan migrate --force

# Clear cache
php artisan config:clear
php artisan cache:clear
php artisan view:clear
```

## Support

-   Railway Documentation: https://docs.railway.app
-   Laravel Deployment: https://laravel.com/docs/deployment
