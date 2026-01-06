# Arsitektur: Unit Stat Modifier System

Sistem fleksibel untuk menangani perubahan statistik sementara (Buff & Debuff).

## 🧪 Konsep
Daripada mengubah `max_speed` secara langsung, kita menggunakan sistem **Modifiers**:
- Kapal memiliki daftar modifier aktif (misal: `SpeedBoost +20%`, `IonStorm -50%`).
- Nilai akhir statistik dihitung secara dinamis: `BaseValue * (TotalMultipliers) + TotalAdditions`.

## 📈 Kegunaan
- Efek lingkungan (Nebula, Badai Ion) dapat diterapkan dengan sangat mudah.
- Memudahkan implementasi "Elite Units" yang memiliki statistik berbeda dari unit standar.
