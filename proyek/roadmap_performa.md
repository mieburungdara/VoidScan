# Roadmap: Performa & Optimasi AAA

## ⚡ Optimasi Rendering (Skala Besar)
- [ ] **RenderingServer Migration:** Memindahkan visual unit dari Node ke Server untuk mendukung >10.000 unit.
- [ ] **MultiMeshInstance:** Penggunaan MultiMesh untuk asteroid dan peluru massal.
- [ ] **LOD (Level of Detail):** Menyederhanakan visual kapal saat kamera di-zoom out sangat jauh.

## 🧠 Optimasi AI & Fisika
- [ ] **Spatial Partitioning:** Menggunakan sistem grid untuk deteksi tetangga (Separation/Targeting) agar lebih efisien dari Area2D.
- [ ] **Compute Shaders:** Eksperimen penggunaan GPU untuk kalkulasi pergerakan ribuan unit secara paralel.
- [ ] **Threaded AI:** Menjalankan logika keputusan AI di thread terpisah.
