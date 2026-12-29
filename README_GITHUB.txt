PEMBUKUAN AKSARA SIRUP JAHE — VERSI SUPABASE

Isi paket:
- index.html: aplikasi web dengan login pemilik dan penyimpanan Supabase.
- PETUNJUK.txt: cara memperbarui GitHub dan mengaktifkan GitHub Pages.
- supabase_setup.sql: skrip database yang sebelumnya sudah dijalankan di SQL Editor.

KONFIGURASI
Project URL dan Publishable key Supabase sudah dimasukkan ke index.html. Publishable key memang boleh digunakan di browser; jangan pernah memasukkan Secret key atau service_role key.

FITUR YANG TERHUBUNG
- Login email dan kata sandi melalui Supabase Auth.
- Data transaksi tersimpan di tabel public.transactions.
- Nama usaha dan pemasukan awal tersimpan di public.business_settings.
- Akses data dibatasi oleh Row Level Security (RLS) berdasarkan user_id.
- Login dengan akun yang sama di HP dan komputer akan membaca database online yang sama.

PENTING
1. Pastikan skrip supabase_setup.sql sudah berhasil dijalankan pada project yang sama.
2. Unggah index.html dan file petunjuk ke ROOT repositori GitHub (bukan di dalam subfolder).
3. Aktifkan GitHub Pages dari Settings > Pages > Deploy from a branch > main > /(root).
4. Uji login, simpan transaksi percobaan, lalu buka situs dari perangkat kedua dan pastikan transaksi terlihat.
5. Jangan masukkan transaksi usaha sebenarnya sebelum pengujian lintas perangkat dan akses akun selesai.

VERSI INI TIDAK MEMINDAHKAN DATA LAMA DARI localStorage SECARA OTOMATIS. Jika sebelumnya sudah ada transaksi di versi demo pada browser, unduh backup dari versi lama terlebih dahulu dan minta bantuan migrasi sebelum menghapus data browser lama.
