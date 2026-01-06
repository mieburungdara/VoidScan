# Arsitektur: Asset Preload & Caching

Mencegah gangguan performa (stuttering) saat memuat aset baru di tengah permainan.

## 📦 Strategi Caching
Menggunakan Singleton `AssetManager.gd` untuk melakukan `preload()` semua resource penting saat inisialisasi awal (Loading Screen):
- Scene kapal (`fighter.tscn`, `tanker.tscn`).
- Efek suara ledakan dan tembakan.
- Partikel dan tekstur proyektil.

## 🚀 Manfaat
- Game terasa lebih mulus karena semua aset sudah siap di memori (RAM) sebelum dibutuhkan.
- Menghindari *lag spike* saat stasiun men-spawn armada besar secara mendadak.
