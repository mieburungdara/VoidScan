# Arsitektur: VFX & SFX Decoupling

Memisahkan logika gameplay dari presentasi visual dan suara.

## 💥 Konsep
Kapal atau peluru tidak boleh men-spawn partikel ledakan sendiri secara langsung. Mereka harus mengirim sinyal melalui `SignalBus` (misal: `emit_signal("request_vfx", "explosion_small", position)`).

## 🚀 EffectManager
Satu node pusat (`EffectManager.gd`) mendengarkan sinyal tersebut dan:
1. Mengambil partikel dari Pool.
2. Memutar suara yang sesuai dari AudioBus.
3. Menempatkannya di posisi yang diminta.

## 📈 Manfaat
- Memudahkan penggantian gaya visual seluruh game di satu tempat.
- Mencegah memory leak karena manajemen partikel terpusat.
