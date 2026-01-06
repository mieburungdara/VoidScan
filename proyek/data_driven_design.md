# Arsitektur: Data-Driven Design

Memisahkan statistik permainan dari logika kode menggunakan Godot Custom Resources.

## 📦 Konsep
Membuat kelas `Resource` (misal: `ShipData.gd`) yang menyimpan variabel seperti `max_speed`, `hp`, dan `texture`. Data spesifik disimpan dalam file `.tres`.

## 🚀 Keunggulan
- **Balancing Cepat:** Mengubah statistik 10 jenis kapal tanpa membuka script.
- **Varian Mudah:** Membuat kapal "Elite" hanya dengan membuat file data baru.
- **Hemat Memori:** Ribuan kapal dengan tipe yang sama akan berbagi resource data yang sama di memori.
