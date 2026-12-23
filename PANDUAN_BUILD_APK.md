# Panduan Membuat File APK — DompetKu

Proyek ini berisi aplikasi web lengkap **DompetKu — Pengelolaan Keuangan Bulanan** (sudah termasuk seluruh 326 transaksi asli dari `Pengeluaran Bulanan MoneyLover Terbaru.xlsx`, 15 kategori, 5 dompet, 6 anggaran Oktober 2026, serta penyimpanan lokal `localStorage`).

## Opsi 1 (Termudah, Tanpa Install Android Studio): GitHub Actions Otomatis
1. Buat repository baru di **GitHub** (boleh *Private* atau *Public*).
2. Ekstrak seluruh isi file ZIP ini dan upload ke repository tersebut (pastikan folder `.github/workflows/build-apk.yml` ikut ter-upload).
3. Buka tab **Actions** di repository GitHub Anda.
4. Pilih workflow **Build DompetKu Android APK** → klik **Run workflow** (otomatis jalan juga setiap kali Anda `push`).
5. Tunggu sekitar 2–4 menit sampai selesai (centang hijau).
6. Klik hasil run tersebut lalu unduh **DompetKu-APK** (`DompetKu-debug.apk`) di bagian **Artifacts**.
7. Kirim file `.apk` ke HP Android Anda, buka, dan izinkan *Install from unknown sources*.

## Opsi 2: Build Lokal di Komputer (Windows / Mac / Linux)
**Prasyarat:** Node.js (v18+), Java JDK 17, dan Android Studio / Android SDK.
- **Windows:** Jalankan `build-apk.bat`.
- **Mac / Linux / WSL:** Jalankan `bash build-apk.sh`.
- File `DompetKu-debug.apk` akan otomatis tersimpan di folder utama proyek.
- Untuk membuat APK versi *Release* (signed): jalankan `npx cap open android`, lalu di Android Studio pilih menu **Build → Generate Signed Bundle / APK → APK**.

## Opsi 3: Install Instan di HP Android (PWA Tanpa APK)
Folder `www/` sudah dilengkapi `manifest.json`, `sw.js`, dan ikon PNG.
- Upload isi folder `www/` ke hosting gratis (misalnya **Netlify Drop**, **Vercel**, atau **GitHub Pages**).
- Buka tautan HTTPS tersebut di **Google Chrome Android**.
- Ketuk menu titik tiga (⋮) → **Tambahkan ke layar utama / Install app**.
- DompetKu akan terpasang dengan ikon sendiri dan berjalan layar penuh seperti aplikasi native.

## Catatan Penyimpanan Data & Koneksi
- Semua data transaksi yang Anda tambah/edit tersimpan di **`localStorage`** perangkat Anda.
- Gunakan tombol **Backup JSON / Ekspor CSV** di menu **Laporan & Data** secara berkala agar data aman jika aplikasi di-uninstall atau dibersihkan cache-nya.
- Aplikasi memerlukan koneksi internet pada pemuatan pertama untuk mengambil pustaka tampilan (Tailwind CSS, Chart.js, Lucide Icons, dan font Inter). Setelah termuat di mode PWA, Service Worker akan menyimpannya di cache.
