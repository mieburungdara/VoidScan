# Arsitektur: Unit AI LOD (Level of Detail)

Optimasi pemrosesan AI berdasarkan kepentingan unit terhadap pengalaman pemain.

## 🧠 Konsep
Tidak semua unit membutuhkan kecerdasan yang sama di setiap detik. Unit yang jauh dari kamera atau di luar layar dapat diproses dengan frekuensi yang lebih rendah.

## 🚀 Implementasi
- **High Priority (On-Screen):** Update AI setiap frame (60Hz).
- **Medium Priority (Nearby):** Update AI setiap 5-10 frame (10-20Hz).
- **Low Priority (Far Away):** Update AI setiap 30-60 frame (1-2Hz).

## ⚡ Manfaat
Memungkinkan simulasi puluhan ribu unit dengan tetap menjaga FPS tinggi, karena CPU hanya fokus pada unit yang sedang dilihat pemain.
