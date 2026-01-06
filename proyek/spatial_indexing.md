# Arsitektur: Custom Spatial Indexing (Quadtree)

Optimasi pencarian objek tingkat lanjut untuk menangani puluhan ribu unit dengan distribusi yang tidak merata.

## 🌳 Konsep Quadtree
Membagi ruang 2D secara dinamis menjadi empat kuadran. Jika sebuah kuadran terlalu padat, ia akan dibagi lagi menjadi empat sub-kuadran yang lebih kecil.

## ⚡ Keunggulan dibandingkan Grid
- **Efisiensi:** Lebih cepat dalam mencari unit di area yang sangat luas dengan kepadatan yang bervariasi (misal: gerombolan besar vs ruang hampa).
- **Memory Scaling:** Hanya menggunakan memori di area yang memiliki unit aktif.

## 🛠️ Penggunaan
Digunakan untuk sistem tabrakan massal (Collision), deteksi target, dan kalkulasi gaya pemisahan (Separation) pada skala ribuan unit.
