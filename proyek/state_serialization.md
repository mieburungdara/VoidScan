# Arsitektur: State Serialization & Replay System

Fondasi untuk pencatatan sejarah dunia dan mekanisme pemutaran ulang (replay) kejadian penting.

## 💾 Konsep
Setiap perubahan status unit (posisi, faksi, HP) dicatat sebagai "Delta" (hanya perubahannya saja) untuk menghemat ruang penyimpanan.

## 🚀 Fitur Utama
- **Snapshotting:** Menyimpan seluruh kondisi dunia pada interval tertentu.
- **Delta Recording:** Mencatat instruksi dan perubahan status di antara snapshot.
- **Replay Engine:** Kemampuan untuk memutar kembali pertempuran epik dari file rekaman yang sangat kecil.

## 📈 Manfaat
- Fondasi untuk fitur "Sejarah Galaksi" yang bisa ditonton ulang oleh pemain.
- Dasar teknis untuk sinkronisasi data pada mode Multiplayer di masa depan.
