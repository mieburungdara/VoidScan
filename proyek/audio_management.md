# Arsitektur: Audio Management System

Sistem pengatur suara terpusat untuk menjaga kejernihan audio di tengah pertempuran massal.

## 🔊 Fitur Utama
- **Sound Prioritization:** Memberikan prioritas tinggi pada suara ledakan dekat kamera dan menurunkan volume tembakan yang jauh.
- **Voice Limiting:** Membatasi jumlah suara tembakan yang boleh diputar secara bersamaan (misal: max 10 suara laser) untuk mencegah suara pecah (clipping).
- **Global Audio Bus:** Pemisahan saluran Master, Music, dan SFX agar pemain bisa mengatur volume secara independen.

## 🎵 Dynamic BGM
Mengatur transisi musik berdasarkan jumlah unit musuh yang terdeteksi oleh radar stasiun (State: Peace -> Combat -> Intense).
