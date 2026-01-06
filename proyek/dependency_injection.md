# Arsitektur: Dependency Injection & Node Referencing

Strategi bersih untuk menghubungkan antar objek tanpa menggunakan jalur folder yang kaku (Hardcoded Paths).

## 🧩 Konsep
Menghindari penggunaan `get_node("/root/Main/Station/...")`. Sebagai gantinya, gunakan:
- **Export Variables:** Menyeret node referensi di editor.
- **Service Locator:** Mengambil Singleton yang sudah terdaftar (seperti `GameManager`).
- **Dependency Injection:** Memberikan referensi yang dibutuhkan saat objek dibuat (seperti `cl.setup(self)` pada CombatLogic).

## 🚀 Manfaat
- **Robustness:** Kode tidak akan rusak jika Anda memindahkan posisi node di dalam scene tree.
- **Testing:** Memudahkan pengujian unit (Unit Testing) karena komponen dapat diuji secara terisolasi.
