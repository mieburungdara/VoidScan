# Arsitektur: Memory Budgeting & Streaming

Manajemen sumber daya sistem untuk memastikan stabilitas di perangkat Android dengan RAM terbatas.

## 📊 Strategi Budgeting
- **Texture Streaming:** Memuat tekstur resolusi tinggi hanya saat dibutuhkan (dekat kamera) dan menggunakan resolusi rendah untuk unit yang jauh.
- **Particle Capping:** Secara dinamis mengurangi jumlah partikel jika penggunaan memori mendekati ambang batas sistem.
- **Object Recycling:** Memastikan tidak ada memory leak dengan pengawasan ketat terhadap siklus hidup objek di Pool.

## 📱 Fokus Android
Menghindari "Out of Memory" (OOM) crash yang sering terjadi pada perangkat mobile saat simulasi menjadi terlalu masif.
