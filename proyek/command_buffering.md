# Arsitektur: Command Buffering System

Sistem antrean instruksi untuk memastikan setiap perintah pemain atau AI dieksekusi secara reliabel.

## 📥 Konsep
Alih-alih langsung mengubah status objek saat menerima input, perintah dimasukkan ke dalam antrean (Array). Objek akan mengambil dan mengeksekusi perintah tersebut satu per satu sesuai urutan (FIFO - First In First Out).

## 🚀 Kegunaan
- **Responsivitas:** Menghindari perintah yang "hilang" jika pemain mengklik terlalu cepat di perangkat mobile.
- **AI Sequencing:** Memungkinkan AI untuk merencanakan serangkaian aksi (misal: "Terbang ke titik X", lalu "Tunggu 5 detik", lalu "Mulai Patroli").
