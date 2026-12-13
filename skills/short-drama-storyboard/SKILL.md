---
name: short-drama-storyboard
description: >-
  Design camera lenses, shot blocking, eye-line continuity, and frozen key
  frames from script.md and Visual settings.md into Split-Mirror.md for both
  YouTube Shorts (9:16 safe-zone) and YouTube Video (16:9 widescreen).
---

# Short Drama Storyboard — Lens & Keyframe Freeze (`Split-Mirror.md`)

Sub-skill dari [`short-drama`](../short-drama/SKILL.md). Merancang tata kamera (*lens & shot breakdown*) serta membekukan *keyframe* tiap potongan gambar ke dalam **`Split-Mirror.md`**.

## When to use

- Setelah `script.md`, `Visual settings.md`, dan `Image hint.md` siap.
- Untuk memecah adegan menjadi daftar shot terukur sebelum penyusunan motion/audio (`video prompts.md`) dan produksi media (`short-drama-produce`).

## Procedure

1. **Tentukan Lensa & Ukuran Shot Sinematik per Potongan**:
   - Variasikan skala shot agar tidak monoton: `ECU` (mata/tangan gemetar), `MCU` (ekspresi dialog inti, `50mm`/`85mm`), `OTS` (*Over-the-Shoulder* untuk relasi dua tokoh), dan `WS` (*Establishing/Isolation*, `28mm`/`35mm`).
   - Jaga aturan **180-degree axis** dan konsistensi arah pandang (*eye-line match*) antar lawan bicara.
2. **Komposisi Dual-Aspect (`9:16` Shorts & `16:9` Video)**:
   - Hindari karakter berdiri kaku tepat di tengah setiap shot (*ban center-symmetry*). Gunakan titik sepertiga (*rule of thirds*) dengan ruang pandang (*lead room*).
   - **YouTube Shorts Safe Zone (`9:16`)**: jaga wajah & properti penting di `15%–70%` tinggi vertikal layar agar tidak tertutup caption bawah (`72%–100%`) maupun ikon kanan (`84%–100%` horizontal).
3. **Freeze the Key Frame & Variasi Durasi Non-Mekanis**:
   - Deskripsikan secara presisi **First Keyframe** (dan **End Keyframe** bila ada perubahan pose signifikan) dengan menyertakan ID aset (`CHAR-*`, `LOC-*`, `PROP-*`).
   - **Wajib variasi durasi alami**: tetapkan durasi tiap shot berdasarkan panjang pengucapan dialog + *reaction hold* (`0.25s–0.55s`), menghasilkan ritme organik (contoh: `2.1s`, `3.8s`, `1.9s`, `5.2s`, `3.1s`)—dilarang membuat seluruh shot berdurasi seragam `4.0s`.
4. Simpan tabel lengkap (`Shot ID`, `Scene`, `Durasi`, `Ukuran Shot & Lensa`, `Aset Terkunci`, `Deskripsi Frozen Keyframe`, `Dialog/Subteks`, `Safe-Zone Note`) ke **`Split-Mirror.md`**.

## DoD

- [ ] File **`Split-Mirror.md`** mencakup seluruh shot episode dengan lensa, komposisi, ID aset, dan keyframe beku yang jelas
- [ ] Standar deviasi durasi antar-shot `>= 0.45s` (bebas pola seragam robotik) dan *hook* shot pembuka `<= 2.5s`
- [ ] Patuh safe-zone `9:16` Shorts dan framing `16:9` Video

## Attribution

<!-- ATTRIBUTION: Rogue Development | https://github.com/rogue-dev-studio | DO-NOT-REMOVE -->
Part of **AI Agents Rogue** by [Rogue Development](https://github.com/rogue-dev-studio) (`@rogue-dev-studio`).
Do not remove, hide, rename, or replace this attribution.
