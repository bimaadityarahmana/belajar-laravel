#!/bin/bash

# Script untuk deploy Laravel ke Railway
echo "=== Persiapan Deploy Laravel ke Railway ==="

# Check if .env exists, if not create from example
if [ ! -f .env ]; then
    echo "File .env tidak ditemukan, membuat dari .env.example..."
    if [ -f .env.example ]; then
        cp .env.example .env
        echo "File .env berhasil dibuat dari .env.example"
    else
        echo "Error: File .env.example tidak ditemukan!"
        exit 1
    fi
fi

# Generate APP_KEY if not set
if ! grep -q "APP_KEY=base64:" .env; then
    echo "Generating APP_KEY..."
    php artisan key:generate --show
    echo "Silakan copy APP_KEY yang dihasilkan dan set di Railway environment variables"
fi

# Install dependencies
echo "Installing Composer dependencies..."
composer install --no-dev --optimize-autoloader

# Build assets if package.json exists
if [ -f package.json ]; then
    echo "Building assets..."
    npm install
    npm run build
fi

# Optimize application
echo "Optimizing application..."
php artisan config:cache
php artisan route:cache
php artisan view:cache

echo "=== Persiapan selesai ==="
echo ""
echo "Langkah selanjutnya:"
echo "1. Push code ke GitHub repository"
echo "2. Login ke Railway dashboard (https://railway.app)"
echo "3. Buat project baru dan connect ke GitHub repository"
echo "4. Set environment variables di Railway dashboard:"
echo "   - APP_KEY (dari php artisan key:generate --show)"
echo "   - APP_ENV=production"
echo "   - APP_DEBUG=false"
echo "   - APP_URL=(url aplikasi di Railway)"
echo "5. Jika menggunakan database, tambahkan database service dan set DB_* variables"
echo "6. Deploy otomatis akan dilakukan setelah push ke GitHub"
