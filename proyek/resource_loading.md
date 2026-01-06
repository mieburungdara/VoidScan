# Arsitektur: Asynchronous Resource Loading

Mencegah lag atau pembekuan layar (freezing) saat memuat aset besar di tengah permainan.

## 🧵 Konsep
Menggunakan thread latar belakang untuk menyiapkan resource sebelum digunakan di scene utama.

## 🚀 Mekanik Godot
- `ResourceLoader.load_threaded_request(path)`: Memulai proses pemuatan aset tanpa menghentikan game.
- `ResourceLoader.load_threaded_get_status()`: Mengecek apakah aset sudah siap.
- `ResourceLoader.load_threaded_get()`: Mengambil aset yang sudah jadi untuk di-instantiate.

## 📈 Manfaat
- Spawning stasiun atau armada massal terasa sangat mulus tanpa ada frame drop mendadak.
- Pengalaman transisi antar galaksi atau sistem surya yang profesional.
