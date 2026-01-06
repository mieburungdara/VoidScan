# Arsitektur: Component-Based Logic Entities

Meningkatkan modularitas dengan memisahkan fitur kapal ke dalam komponen-komponen kecil yang dapat dipasang kembali.

## 🧱 Konsep
Alih-alih menulis semua logika di dalam satu script besar, kita membaginya menjadi Node komponen:
- **HealthComponent:** Mengurus HP, damage, dan kematian.
- **FuelComponent:** Mengurus konsumsi dan pengisian bahan bakar.
- **ShieldComponent:** Mengurus regenerasi pelindung energi.
- **WeaponComponent:** Mengurus cooldown dan penembakan proyektil.

## 🚀 Manfaat
- **Reusability:** Komponen `Health` dapat dipasang di Kapal, Stasiun, bahkan Asteroid.
- **Clean Code:** Script utama hanya perlu mengoordinasikan interaksi antar komponen.
- **Flexibility:** Sangat mudah untuk membuat jenis unit baru hanya dengan menempelkan komponen yang berbeda.
