# Arsitektur: Global Signal Bus

Sistem komunikasi terpusat untuk mengurangi ketergantungan antar objek (Decoupling).

## 🛰️ Konsep
Menggunakan Singleton (Autoload) `SignalBus.gd` sebagai pusat lalu lintas informasi. Objek pengirim hanya memancarkan sinyal, dan objek penerima yang tertarik akan mendengarkannya.

## 🛠️ Contoh Sinyal Global
- `ship_destroyed(ship_node, faction_id)`
- `enemy_detected(target_node, station_node)`
- `resource_updated(faction_id, new_amount)`
- `low_fuel_warning(ship_node)`

## 📈 Manfaat
- Memudahkan penambahan UI (seperti skor atau peringatan) tanpa mengubah kode kapal.
- Mencegah error "null reference" saat objek yang direferensikan hancur.
