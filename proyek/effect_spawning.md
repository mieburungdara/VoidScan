# Arsitektur: Centralized Effect Spawning (VFX Hub)

Manajemen efek visual yang efisien untuk menangani ribuan partikel tanpa membebani GPU.

## 💥 Konsep
Alih-alih setiap peluru memiliki sistem partikelnya sendiri, semua permintaan VFX dikirim ke `EffectManager.gd`.

## 🛠️ Fitur
- **VFX Pooling:** Menggunakan kembali node partikel yang sudah selesai digunakan.
- **Particle Budgeting:** Membatasi jumlah partikel aktif berdasarkan performa perangkat (terutama penting untuk Android).
- **One-Shot Optimization:** Menjamin partikel segera dihapus atau dikembalikan ke pool setelah selesai beranimasi.

## 📈 Manfaat
- Mengurangi penggunaan memori dan beban draw calls secara signifikan.
- Memastikan performa tetap stabil di tengah ledakan massal.
