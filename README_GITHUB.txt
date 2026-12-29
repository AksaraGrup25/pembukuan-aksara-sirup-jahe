PEMBUKUAN AKSARA SIRUP JAHE
Paket persiapan penerbitan GitHub Pages

ISI PAKET
- index.html: aplikasi dengan identitas baru Pembukuan Aksara Sirup Jahe.
- PETUNJUK_SINKRONISASI.txt: petunjuk sinkronisasi Google Drive versi sebelumnya.
- PETUNJUK_GOOGLE_DRIVE.txt: petunjuk konfigurasi Google Drive versi sebelumnya.

PENTING — STATUS INTEGRASI
Paket ini baru merupakan persiapan identitas dan sumber aplikasi untuk repositori.
Aplikasi di dalamnya BELUM terhubung ke Supabase dan BELUM memiliki login pemilik
yang aman. Karena itu, JANGAN menerbitkan atau menggunakan aplikasi ini secara
publik untuk mencatat transaksi nyata sebelum tahap autentikasi dan database
Supabase selesai dipasang dan diuji.

RENCANA DEPLOYMENT
1. Buat akun GitHub.
2. Buat repositori bernama pembukuan-aksara-sirup-jahe.
3. Unggah isi folder aplikasi ke repositori.
4. Aktifkan GitHub Pages setelah aplikasi siap produksi.
5. Buat proyek Supabase, lalu konfigurasi Auth dan Row Level Security (RLS).
6. Integrasikan aplikasi dengan Supabase, migrasikan data lama, dan uji akses.
7. Setelah uji keamanan berhasil, baru bagikan URL publik aplikasi.

ARSITEKTUR YANG DITUJU
- GitHub Pages: hosting tampilan aplikasi.
- Supabase Auth: login pemilik.
- Supabase PostgreSQL + RLS: database transaksi pribadi.
- Google Drive: cadangan data, bukan database utama.

KEAMANAN
Repositori GitHub Pages bersifat publik pada paket GitHub Free. Jangan masukkan
password, service_role key, token admin, atau rahasia apa pun ke dalam HTML/JS.
Kunci Supabase anon/publishable hanya boleh digunakan bersama kebijakan RLS
yang benar-benar membatasi seluruh data kepada akun pemilik.

Data lokal lama dan data Google Drive perlu dicadangkan sebelum migrasi.
