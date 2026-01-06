# Arsitektur: Dynamic Navigation Grid

Sistem penghindaran rintangan cerdas untuk navigasi armada massal.

## 🧭 Konsep
Membangun peta navigasi (NavMesh atau A* Grid) yang diperbarui secara dinamis saat ada objek statis besar (seperti stasiun baru atau asteroid) muncul.

## 🚀 Fitur
- **Pathfinding:** Kapal tahu jalur terpendek menuju target tanpa menabrak nebula berbahaya atau stasiun musuh.
- **Flow Fields:** Mengarahkan ribuan unit sekaligus menggunakan "arus" navigasi tunggal alih-alih menghitung jalur untuk setiap unit secara individual.
