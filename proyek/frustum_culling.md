# Arsitektur: Camera Frustum Culling AI

Optimasi rendering dan pemrosesan untuk unit yang berada di luar jangkauan pandangan pemain.

## 📷 Konsep
Menggunakan `VisibleOnScreenNotifier2D` untuk mendeteksi apakah unit sedang berada di dalam layar atau tidak.

## 🚀 Fitur Optimasi
- **Visual Culling:** Mematikan partikel (thrusters) dan menyembunyikan sprite saat unit berada di luar layar.
- **Update Skipping:** Mengurangi frekuensi kalkulasi visual non-kritis saat unit tidak terlihat.

## ⚡ Dampak
Pengurangan drastis pada *Draw Calls* dan beban GPU, memungkinkan ribuan unit aktif di latar belakang tanpa menurunkan FPS pemain.
