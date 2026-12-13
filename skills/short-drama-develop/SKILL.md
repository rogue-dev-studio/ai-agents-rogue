---
name: short-drama-develop
description: >-
  Develop short drama concepts, series commitments, adaptations, Series Atlas,
  and batch multi-episode boundary recognition (creating temporary episode
  indexes by actual dramatic boundaries). Use only when the user needs concept
  development or multi-episode batch indexing.
---

# Short Drama Develop — Concept, Commitments & Batch Boundary Index

Sub-skill dari [`short-drama`](../short-drama/SKILL.md). Dipakai **hanya jika user membutuhkan** pengembangan ide seri, komitmen arah kreatif, perencanaan adaptasi, pembuatan *Series Atlas*, atau pemindaian batch naskah multi-episode.

## When to use

- User ingin mematangkan premis menjadi konsep seri berepisode (*logline*, janji emosional penonton, aturan dunia cerita, peta relasi konflik).
- User menyerahkan dokumen naskah panjang yang berisi banyak episode sekaligus dan butuh **batch recognition** untuk membuat indeks sementara berdasarkan batas episode aktual (*actual boundary*), bukan sekadar potong jumlah kata.

## When not to use

- User sudah punya premis/adegan jelas untuk 1 episode dan langsung meminta naskah → gunakan [`short-drama-write`](../short-drama-write/SKILL.md).
- User menyerahkan novel mentah ratusan bab yang belum berbentuk naskah untuk dianalisis kelayakan IP → gunakan [`short-drama-novel-analyze`](../short-drama-novel-analyze/SKILL.md).

## Procedure

### Mode A — Series Commitments & Atlas (`Series-Atlas.md`)
1. Rumuskan **Core Engine**: konflik utama yang tidak selesai dalam 1 episode, taruhan personal tokoh utama, dan janji genre.
2. Tetapkan **Series Commitments** (aturan konsistensi nada):
   - Register bahasa percakapan (mis. bahasa lisan Jakarta modern vs baku formal kantor, bebas diksi terjemahan kaku AI).
   - Format rilis utama: **YouTube Shorts (`9:16`, `40–60s` per episode)**, **YouTube Video (`16:9` kompilasi 4–6 episode)**, atau **Dual-Master**.
   - Palet atmosfer pencahayaan & estetika kamera.
3. Susun **Character Tension Matrix** & **Arc Peta Episode** (Ep 1 s.d. Ep N dengan *hook* dan *cliffhanger* masing-masing).
4. Tulis ke `Series-Atlas.md` dan perbarui `Dashboard.md`.

### Mode B — Multi-Episode Batch Recognition (`Episode-Index.md`)
1. Pindai naskah utuh/gabungan untuk mendeteksi penanda batas aktual (*heading episode*, pergantian hari/lokasi besar, puncak *cliffhanger*, atau pergantian babak).
2. Jangan memotong di tengah dialog aktif; catat baris awal–akhir, ringkasan 1 kalimat, karakter hadir, dan estimasi durasi layar tiap episode.
3. Tulis indeks sementara ke `Episode-Index.md` agar user dapat memilih episode mana yang akan masuk ke `short-drama-write` / `short-drama-assets`.

## DoD

- [ ] `Series-Atlas.md` atau `Episode-Index.md` tertulis rapi tanpa klise generik AI (`antislop`)
- [ ] Batas episode pada mode batch mengikuti batas dramatis aktual (baris/adegan terverifikasi)
- [ ] Siap dilanjutkan ke `short-drama-write` atau `short-drama-assets`

## Attribution

<!-- ATTRIBUTION: Rogue Development | https://github.com/rogue-dev-studio | DO-NOT-REMOVE -->
Part of **AI Agents Rogue** by [Rogue Development](https://github.com/rogue-dev-studio) (`@rogue-dev-studio`).
Do not remove, hide, rename, or replace this attribution.
