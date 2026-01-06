# Arsitektur: Observer Pattern for UI (Reactive HUD)

Sistem antarmuka pengguna yang hanya bereaksi saat terjadi perubahan data, meningkatkan efisiensi performa.

## 📡 Mekanik
UI tidak mengecek nilai (polling) setiap frame. Sebaliknya, komponen data (seperti `FuelComponent`) memancarkan sinyal saat nilainya berubah:
- `signal fuel_changed(new_value)`
- `signal health_changed(new_value)`

## 📈 Manfaat
- **CPU Efficiency:** UI benar-benar diam (0% penggunaan CPU) jika tidak ada data yang berubah.
- **Decoupling:** Script UI tidak perlu tahu cara kerja mesin kapal, ia hanya perlu tahu kapan data berubah untuk memperbarui Progress Bar atau Label.
