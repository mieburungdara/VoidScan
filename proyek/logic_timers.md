# Arsitektur: Event-Driven & Timer Optimization

Optimasi beban kerja CPU dengan menjalankan logika non-kritis di luar loop frame utama.

## ⏱️ Mekanik
Memindahkan fungsi yang tidak perlu dihitung 60 kali per detik ke dalam node `Timer`:
- **Pengecekan Fuel:** Cukup setiap 0.5 detik.
- **Update Statistik UI:** Cukup setiap 1.0 detik.
- **Pencarian Target Radar:** Cukup setiap 0.3 - 0.5 detik.

## ⚡ Dampak Performa
- Mengurangi penggunaan CPU secara signifikan, sangat krusial untuk perangkat Android agar tidak cepat panas.
- Menjaga FPS tetap stabil (60 FPS) meskipun jumlah unit bertambah.
