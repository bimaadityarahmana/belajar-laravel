# Panduan Push ke Repository GitHub

## Langkah 1: Inisialisasi Git Repository (jika belum)

### Periksa status Git

```bash
git status
```

### Jika belum ada repository Git, inisialisasi:

```bash
git init
git add .
git commit -m "Initial commit: Laravel application with Railway configuration"
```

## Langkah 2: Buat Repository di GitHub

1. Login ke GitHub (https://github.com)
2. Klik tombol "+" di pojok kanan atas
3. Pilih "New repository"
4. Isi informasi repository:
    - Repository name: (nama project Anda, contoh: `belajar-laravel`)
    - Description: (opsional) Deskripsi aplikasi
    - Public atau Private (pilih sesuai kebutuhan)
    - JANGAN centang "Initialize this repository with a README" (karena sudah ada file)
5. Klik "Create repository"

## Langkah 3: Hubungkan Local Repository dengan GitHub

### Tambahkan remote origin

```bash
git remote add origin https://github.com/USERNAME/REPOSITORY-NAME.git
```

Contoh:

```bash
git remote add origin https://github.com/username/belajar-laravel.git
```

### Push ke GitHub

```bash
git branch -M main
git push -u origin main
```

## Langkah 4: Verifikasi

1. Buka repository GitHub Anda di browser
2. Pastikan semua file sudah terupload dengan benar
3. File yang harus ada:
    - `railway.json`, `railway.toml`, `Procfile` (konfigurasi Railway)
    - `composer.json`, `package.json` (dependencies)
    - File aplikasi Laravel lainnya

## Langkah 5: Setup GitHub untuk Railway Deployment

### Setelah push berhasil:

1. Buka Railway dashboard (https://railway.app)
2. Login dengan akun GitHub Anda
3. Klik "New Project"
4. Pilih "Deploy from GitHub repo"
5. Pilih repository yang baru saja dibuat
6. Railway akan otomatis mendeteksi dan melakukan deploy

## Troubleshooting

### Jika ada error permission:

```bash
# Set username dan email Git
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### Jika ingin menghapus remote yang salah:

```bash
git remote remove origin
git remote add origin https://github.com/USERNAME/REPOSITORY-NAME.git
```

### Jika ada conflict:

```bash
# Pull perubahan terbaru
git pull origin main

# Resolve conflict, lalu commit
git add .
git commit -m "Resolve conflicts"
git push origin main
```

## File yang Tidak Boleh Di-push (sudah diatur di .gitignore)

-   `.env` (berisi informasi sensitif)
-   `vendor/` (akan diinstall otomatis oleh Railway)
-   `node_modules/` (akan diinstall otomatis oleh Railway)
-   File cache dan log

## Tips

1. Selalu test aplikasi secara lokal sebelum push
2. Gunakan commit messages yang deskriptif
3. Push perubahan secara teratur
4. Monitor deployment status di Railway dashboard

Setelah push berhasil, Railway akan otomatis melakukan deploy setiap kali ada perubahan yang di-push ke repository.
