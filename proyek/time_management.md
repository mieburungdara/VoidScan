# Arsitektur: Global Time Management

Kontrol presisi terhadap kecepatan simulasi dunia.

## ⏳ Mekanik
Alih-alih mengubah `Engine.time_scale` global, kita menggunakan variabel `world_speed_multiplier` di GameManager.
- **Pause:** Multiplier = 0.
- **Slow-Mo:** Multiplier = 0.5.
- **Fast Forward:** Multiplier = 2.0 atau 4.0.

## 📈 Manfaat
Memungkinkan efek visual (seperti animasi menu atau transisi kamera) tetap berjalan mulus meskipun simulasi dunia sedang di-pause atau dipercepat.
