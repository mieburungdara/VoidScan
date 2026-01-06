# Arsitektur: Game Management (Singleton)

Pusat kendali logika permainan dan data global yang persisten.

## 🧠 Peran GameManager
- **Ekonomi:** Menyimpan saldo Mineral dan Energi setiap faksi.
- **Diplomasi:** Mengatur tabel relasi (Faksi A menganggap Faksi B musuh/teman).
- **Time Scale:** Mengatur kecepatan simulasi (Pause, Fast Forward).
- **Spawn Logic:** Memastikan stasiun tidak tumpang tindih saat ditempatkan.

## 📁 Data Global
- `factions_data = { 1: {"minerals": 1000, "energy": 500}, 2: {...} }`
- `relations = { (1, 2): "WAR", (1, 3): "ALLY" }`
