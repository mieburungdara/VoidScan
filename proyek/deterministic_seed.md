# Arsitektur: Deterministic Seed System

Menjamin konsistensi simulasi menggunakan angka acak yang terukur (Pseudo-Random).

## 🎲 Konsep
Menggunakan satu angka dasar (Seed) untuk semua fungsi acak dalam game. Jika seed-nya sama, maka hasil acaknya akan selalu sama.

## 🛠️ Kegunaan
- **World Sharing:** Pemain bisa membagikan "kode dunia" mereka ke teman.
- **Bug Debugging:** Pengembang bisa mengulang kondisi acak yang memicu bug tertentu untuk diperbaiki.
- **Fairness:** Menjamin faksi-faksi mendapatkan peluang spawn yang adil di awal permainan.
