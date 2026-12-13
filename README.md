# My Kitchen — V1.0

PWA pengelola dapur pribadi: stok bahan, pencarian resep, jadwal menu, daftar belanja, dan opsi cloud backup.

## Upload lewat HP Android
1. Unduh dan ekstrak `my-kitchen-v1.0.zip` di HP.
2. Buat repository GitHub bernama `my-kitchen` (Public jika memakai GitHub Pages gratis).
3. Upload seluruh **isi folder** ke root repository. Jika GitHub Android hanya menerima file, upload file satu per satu; buat folder `assets`, `database`, dan `config` melalui tombol Add file > Create new file dengan nama `folder/.gitkeep`, lalu upload file terkait ke folder tersebut.
4. Buka Settings > Pages di repository.
5. Pada Build and deployment pilih Deploy from a branch, branch `main`, folder `/ (root)`, lalu Save.
6. Tunggu deployment selesai, buka URL GitHub Pages, lalu pilih Add to Home screen dari Chrome.

## Fitur V1.0
- Data stok, jadwal, dan belanja tersimpan otomatis di IndexedDB perangkat.
- PWA cache untuk akses ulang/offline.
- Cari resep online melalui TheMealDB.
- Pengurangan jumlah bahan secara manual melalui tombol Pakai.
- Daftar belanja dapat dibuat manual atau dari nama menu (bahan diinput sendiri).

## Mengaktifkan cloud sync Supabase
1. Buat project Supabase.
2. Buka SQL Editor dan jalankan `database/supabase-schema.sql`.
3. Salin `config/config.example.js` menjadi `config/config.js`.
4. Isi `supabaseUrl` dan `supabaseAnonKey` dari Project Settings > API.
5. Commit `config/config.js`, refresh aplikasi, lalu daftar/masuk dari tab Cloud.

Gunakan hanya Supabase anon/publishable key di browser. Jangan pernah memasukkan service_role key. Aktifkan verifikasi email dan gunakan password unik. Cloud sync saat ini dilakukan manual melalui tombol Sinkronkan. Saat memulihkan cloud, data lokal akan diganti; lakukan backup terlebih dahulu bila diperlukan.

## Catatan
- Resep TheMealDB memerlukan internet dan ketersediaan API pihak ketiga.
- V1.0 belum mengurai bahan resep secara otomatis ke stok; daftar belanja dari jadwal meminta input bahan secara manual.
- Simpan backup cloud secara berkala. Data lokal dapat hilang jika data browser dihapus.
