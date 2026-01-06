# Arsitektur: Serialization System (Save/Load)

Fondasi untuk menyimpan status dunia dan progres faksi ke dalam file permanen.

## 💾 Mekanik
Setiap objek penting (Station, Ship, FactionData) memiliki fungsi:
- `to_dict()`: Mengubah status (posisi, HP, fuel, faksi) menjadi Dictionary.
- `from_dict(data)`: Memulihkan status dari Dictionary.

## 📂 Format Data
Data disimpan dalam format JSON atau format biner `.res` Godot untuk keamanan dan efisiensi ruang penyimpanan.
