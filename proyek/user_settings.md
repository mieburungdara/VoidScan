# Arsitektur: User Settings Resource

Sistem penyimpanan preferensi pemain yang persisten dan terorganisir.

## ⚙️ Mekanik
Menggunakan file Resource `.tres` khusus untuk menyimpan pengaturan:
- **Audio:** Master, SFX, dan Music volume.
- **Graphics:** Bloom toggle, Particle limit, dan Resolution scale.
- **Input:** Sensitivity dan keybindings.

## 💾 Manfaat
- Pengaturan tersimpan secara otomatis di folder `user://` dan dimuat setiap kali aplikasi dibuka.
- Memudahkan pemain Android untuk menurunkan kualitas grafis secara instan demi performa.
