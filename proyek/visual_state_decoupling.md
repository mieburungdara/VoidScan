# Arsitektur: Visual State Decoupling

Memisahkan logika animasi dan visual dari logika cerdas (AI) kapal.

## 🎭 Konsep
Menggunakan Node `AnimationTree` atau `State-based Shader` untuk mengatur tampilan unit:
- Kapal tidak mengubah warnanya sendiri; ia hanya memberi tahu `VisualComponent` bahwa ia sedang dalam state `STRANDED`.
- `VisualComponent` yang akan menangani transisi warna, pendaran mesin, atau animasi partikel yang sesuai.

## 🚀 Manfaat
- AI tetap ringan dan fokus pada perhitungan matematika pergerakan.
- Memudahkan penambahan variasi visual tanpa menyentuh kode AI yang sensitif.
