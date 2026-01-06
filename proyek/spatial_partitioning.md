# Arsitektur: Spatial Partitioning Grid

Sistem optimasi navigasi dan deteksi tetangga untuk skala ribuan unit.

## 🏁 Konsep
Membagi dunia menjadi grid virtual (misal: 100x100 piksel). Setiap kapal hanya mendaftarkan ID-nya ke dalam sel grid tempat ia berada.

## 🚀 Cara Kerja
- **Update:** Setiap kali kapal bergerak, ia memperbarui posisinya di grid.
- **Query:** Saat mencari musuh, kapal hanya mengecek daftar ID di sel grid-nya sendiri dan 8 sel di sekelilingnya.

## ⚡ Manfaat
- Mengurangi kompleksitas pencarian dari O(N^2) menjadi O(N).
- Menghilangkan lag saat ribuan unit mencoba saling menghindari (Separation) secara bersamaan.
