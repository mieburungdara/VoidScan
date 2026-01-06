# Arsitektur: UI Scaling & Scalability

Memastikan antarmuka pengguna (HUD) terlihat sempurna di berbagai perangkat (PC & Android).

## 📱 Strategi Scaling
- **Anchor System:** Mengunci posisi elemen UI (misal: HP bar di pojok kiri atas) agar tidak bergeser saat resolusi berubah.
- **Container Layouts:** Menggunakan `HBox`, `VBox`, dan `MarginContainer` agar teks tidak terpotong pada layar HP yang sempit.
- **Theme Resource:** Menggunakan satu file `.theme` global untuk mengatur font dan warna seluruh UI secara konsisten.

## 🖥️ Platform Adaptation
- **PC:** Menampilkan detail statistik saat hover mouse.
- **Mobile:** Memperbesar area tekan tombol agar nyaman untuk jari.
