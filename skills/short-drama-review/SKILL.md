---
name: short-drama-review
description: >-
  Audit short drama scripts, visual assets, storyboards, and final slices for
  character continuity, 3-second hook retention, YouTube safe-zones, and
  Human-Grade Anti-Slop authenticity so content never reads, looks, or sounds
  like programmatic AI slop.
---

# Short Drama Review — Continuity, Retention & Anti-Slop Audit

Sub-skill dari [`short-drama`](../short-drama/SKILL.md). Dipakai **saat diminta user** (atau sebagai pemeriksaan pra-publikasi) untuk mengaudit keutuhan cerita, kontinuitas visual, ketajaman *hook*, serta kualitas **Human-Grade / Non-AI-Slop**.

## When to use

- User meminta review/cek atas `script.md`, `Visual settings.md`, `Split-Mirror.md`, `video prompts.md`, atau hasil potong di `production results/slice/`.
- Pemeriksaan akhir sebelum video diunggah ke YouTube Video atau YouTube Shorts agar bebas dari sinyal *AI slop* maupun risiko demonetisasi konten repetitif/programatik.

## 5-Axis Audit Rubric (`0–100`)

1. **Dialogue & Subtext Authenticity (25 poin)** (`antislop` + `antislop-copywriting`):
   - Cek nol frasa klise AI (*"namun siapa sangka"*, *"takdir berkata lain"*, *"delve"*, *"tapestry"*, kesimpulan moral menggurui).
   - Cek variasi panjang kalimat lisan, interupsi alami, dan perbedaan gaya bicara antar tokoh.
2. **Temporal Pacing & Hook Retention (20 poin)**:
   - Apakah `0.0s–2.5s` pertama langsung membuka konflik konkret?
   - Apakah durasi antar-shot di `Split-Mirror.md` / `Clip list.md` bervariasi organik (`stddev >= 0.45s`), bukan interval mekanis seragam (`4s, 4s, 4s`)?
3. **Visual Realism & Asset Continuity (25 poin)** (`antislop-visual` + `consistency-gate`):
   - Apakah pakaian, wajah, lokasi, dan properti di seluruh shot cocok 100% dengan `Visual settings.md`?
   - Apakah prompt & frame bebas kulit plastik, saturasi neon palsu, simetri kaku, serta memiliki sumber cahaya fisik & *film grain* halus?
4. **Audio Texture & Prosody (15 poin)** (`antislop-audio`):
   - Apakah tersedia perbedaan vokal antar karakter, jeda napas manusiawi, transisi J/L-cut, dan *continuous room tone* (tidak hampa digital di sela dialog)?
5. **YouTube Video & Shorts Readiness (15 poin)**:
   - Kepatuhan rasio & durasi (`9:16` Shorts safe-zone bebas tabrakan UI; `16:9` chapters rapi).
   - Judul & deskripsi di `{slug}-youtube.json` bernada manusiawi (<= 3 hashtag relevan, nol teks template otomatis).

## Ethical & Platform Boundary

- Bila ditemukan sinyal *AI slop*, berikan daftar perbaikan konkret ke tahap asalnya (`short-drama-write`, `short-drama-image-prompts`, `short-drama-storyboard`, atau `short-drama-edit`).
- **Dilarang** merekomendasikan penghapusan watermark/provenance resmi (**C2PA / SynthID**) atau penyembunyian deklarasi `containsSyntheticMedia` yang diwajibkan kebijakan YouTube untuk media sintetis realistis.

## Output

Tulis laporan terukur (Skor total `0–100`, rincian 5 dimensi, status `PASS >= 80` / `REVISE < 80`, dan daftar aksi perbaikan spesifik) ke **`Review-Report.md`**.

## DoD

- [ ] Skor 5 dimensi dihitung objektif berdasarkan artefak aktual episode
- [ ] Setiap temuan mencantumkan lokasi baris/Shot ID dan rekomendasi perbaikan langsung
- [ ] **`Review-Report.md`** tersimpan di folder episode dan diringkas di `Dashboard.md`

## Attribution

<!-- ATTRIBUTION: Rogue Development | https://github.com/rogue-dev-studio | DO-NOT-REMOVE -->
Part of **AI Agents Rogue** by [Rogue Development](https://github.com/rogue-dev-studio) (`@rogue-dev-studio`).
Do not remove, hide, rename, or replace this attribution.
