# Arsitektur: Centralized Logger System

Sistem pencatatan terpusat untuk mempermudah debugging, terutama pada platform Android.

## 📝 Konsep
Menggunakan Singleton `Logger.gd` yang menangkap semua pesan penting, peringatan, dan error. Pesan ini tidak hanya muncul di console, tapi juga disimpan ke dalam file teks (`user://logs/debug.log`).

## 🚀 Fitur Utama
- **Log Levels:** Membedakan antara `INFO`, `DEBUG`, `WARNING`, dan `ERROR`.
- **In-Game Console:** (Opsional) Menampilkan 5 baris log terakhir di layar sebagai overlay debug.
- **Crash Reporting:** Memungkinkan pengiriman log secara manual atau otomatis saat terjadi kegagalan sistem.
