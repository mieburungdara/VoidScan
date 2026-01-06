# Arsitektur: Visual Layering & Sorting

Standardisasi hierarki visual untuk menjaga kejelasan tampilan di tengah keramaian unit.

## 📑 Aturan Z-Index
Untuk menghindari tumpang tindih yang membingungkan, ditetapkan standar `z_index` berikut:
- **-100:** Background (Nebula, Bintang).
- **-50:** Debris (Bangkai kapal, Partikel latar).
- **0:** Proyektil (Peluru, Laser).
- **10:** Kapal Kecil (Fighter, Scout).
- **15:** Kapal Support (Tanker).
- **20:** Stasiun & Bangunan Besar.
- **30:** UI dalam dunia (Health bars, Radar visual).
- **100+:** UI Overlay (HUD, Menu).

## 🎨 Manfaat
- Objek penting tidak akan tertutup oleh objek dekoratif.
- Memudahkan pemain mengikuti pergerakan unit tempur di atas stasiun.
