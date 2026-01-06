# Arsitektur: Localization System (I18n)

Mempersiapkan game untuk audiens global dengan dukungan multi-bahasa sejak awal.

## 🌏 Mekanik
Menggunakan fitur **Internationalization** bawaan Godot:
- **Translation CSV:** Menyimpan teks dalam format tabel (ID, Indonesian, English).
- **tr() Function:** Menggunakan kode `tr("KEY_SPAWN_STATION")` pada label UI alih-alih teks langsung.

## 📈 Manfaat
- Memudahkan distribusi game ke pasar internasional (Google Play Store global).
- Mengelola ribuan baris teks narasi dan log sejarah secara terorganisir di satu file eksternal.
