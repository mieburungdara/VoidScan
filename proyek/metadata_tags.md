# Arsitektur: Metadata & Tagging System

Cara fleksibel untuk mengelola status dan identitas unit secara dinamis.

## 🏷️ Konsep
Menyediakan sistem `Tags` (Array atau Set) pada setiap unit. Daripada menggunakan variabel boolean kaku (`is_cloaked`, `is_burning`), kita menggunakan tag.

## 🛠️ Contoh Penggunaan
- `ship.add_tag("EMP_DISABLED")`
- `if ship.has_tag("CLOAKED"): ...`
- `ship.remove_tag("REPAIRING")`

## 📈 Manfaat
- Sangat mudah untuk menambahkan efek status baru tanpa mengubah script dasar kapal.
- Memudahkan sistem deteksi radar atau senjata untuk menyaring target secara spesifik.
