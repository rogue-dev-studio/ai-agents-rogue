---
name: short-drama-novel-analyze
description: >-
  Analyze long-form original novels, webnovels, or prose stories for short drama
  adaptation: extract dramatic hooks, high-retention conflict peaks, character
  cores, compression strategy, and episode cut-points. Use only when the user
  needs source novel/story analysis.
---

# Short Drama Novel Analyze — Long-Form Original Breakdown

Sub-skill dari [`short-drama`](../short-drama/SKILL.md). Dipakai **hanya ketika user membutuhkan** analisis cerita panjang / novel asli sebelum diadaptasi menjadi naskah drama pendek.

## When to use

- User memberikan bab novel, cerpen panjang, atau sinopsis IP dan meminta analisis adaptasi ke format **Short Drama** (`9:16` Shorts / `16:9` YouTube Video).
- Memetakan bab mana yang harus dipadatkan, dibuang (eksposisi batin bertele-tele), atau dimajukan ke detik pertama sebagai *cold open*.

## When not to use

- Sumber sudah berupa naskah skenario siap pakai → gunakan [`short-drama-develop`](../short-drama-develop/SKILL.md) (batch index) atau [`short-drama-assets`](../short-drama-assets/SKILL.md).
- Membuat cerita orisinal dari nol tanpa teks sumber panjang → gunakan `short-drama-develop` atau `short-drama-write`.

## Procedure

1. **Structural Compression Audit**:
   - Identifikasi **Inciting Incident**, **Reversal Paling Emosional**, dan **Payoff Utama** dari teks asli.
   - Tandai monolog internal novel yang harus diubah menjadi **tindakan visual nyata atau subteks dialog** (karena drama layar tidak boleh mengandalkan voice-over penjelasan panjang yang terasa robotik).
2. **Character & Relationship Distillation**:
   - Gabungkan tokoh figuran berlebih agar tiap adegan `9:16` fokus pada maksimal 2–3 karakter kontras di layar.
3. **Episodic Cut-Point Mapping**:
   - Pecah alur novel menjadi paket episode `45–75 detik` (untuk Shorts) dan blok kompilasi `3–8 menit` (untuk YouTube Video `16:9`), lengkap dengan *0–2.5s Hook* dan *Cliffhanger* di ujung tiap episode.
4. Simpan hasil ke **`Novel-Analysis.md`**.

## DoD

- [ ] `Novel-Analysis.md` memuat peta pemadatan bab → episode, karakter inti, dan konversi monolog batin ke aksi visual
- [ ] Bebas ringkasan klise AI (`antislop`)
- [ ] Siap diserahkan ke `short-drama-develop` atau `short-drama-write`

## Attribution

<!-- ATTRIBUTION: Rogue Development | https://github.com/rogue-dev-studio | DO-NOT-REMOVE -->
Part of **AI Agents Rogue** by [Rogue Development](https://github.com/rogue-dev-studio) (`@rogue-dev-studio`).
Do not remove, hide, rename, or replace this attribution.
