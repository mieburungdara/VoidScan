# Arsitektur: Object Pooling

Optimasi performa untuk menangani ribuan objek berumur pendek (proyektil, partikel).

## ♻️ Cara Kerja
Alih-alih menggunakan `instantiate()` dan `queue_free()` yang membebani CPU:
1. Buat "gudang" (Pool) berisi objek pasif di awal.
2. Saat butuh peluru, ambil dari gudang dan aktifkan (`visible = true`).
3. Saat peluru mengenai target, kembalikan ke gudang (`visible = false`).

## ⚡ Dampak Performa
- Menghilangkan *stutter* (lag kecil) saat pertempuran besar meletus.
- Memungkinkan simulasi puluhan ribu proyektil di perangkat Mobile.
