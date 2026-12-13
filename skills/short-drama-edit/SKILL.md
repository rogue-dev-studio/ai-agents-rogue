---
name: short-drama-edit
description: >-
  Cut and assemble produced short drama media into final episodes and vertical
  slices using FFmpeg, outputting Clip list.md and production results/slice/
  for YouTube Shorts (9:16) and YouTube Video (16:9) with human-tone metadata
  and confirm-gated YouTube upload handoff.
---

# Short Drama Edit — Cutting, Slicing & YouTube Packaging (`Clip list.md` + `production results/slice/`)

Sub-skill dari [`short-drama`](../short-drama/SKILL.md). Memotong dan merakit material dari `short-drama-produce` menjadi video siap tayang di **`production results/slice/`** beserta daftar potongan presisi di **`Clip list.md`**, mendukung penuh **YouTube Shorts (`9:16`)** maupun **YouTube Video (`16:9`)**.

## When to use

- Setelah aset media hasil `short-drama-produce` tersedia di `assets/` dan siap dipotong/dirakit menjadi file akhir `.mp4` + `.srt` + paket publikasi YouTube.

## Procedure

1. **Susun Edit Decision / `Clip list.md`**:
   - Catat urutan klip (`Slice ID`, `Shot ID`, `In-Point`, `Out-Point`, `Durasi Bersih`, `Transisi Visual`, `Audio J/L Offset`, `Subtitle Line`).
   - Pangkas *dead air* di awal shot pembuka sehingga *hook* visual/suara langsung memukul di `0.0s`.
2. **Render & Potong ke `production results/slice/` (`ffmpeg-processing`)**:
   - **Master YouTube Shorts (`9:16`)**: `H.264` (`libx264`, `yuv420p`, `CRF 18–21`), audio `AAC 48kHz`, durasi terverifikasi `<= 180s` (target retensi tinggi `35–60s`), subtitle `.srt` aman dari area overlay bawah & tombol kanan Shorts.
   - **Master YouTube Video (`16:9`)**: episode penuh atau gabungan multi-episode dengan *chapter timestamps* otomatis, transisi halus, dan pencampuran *continuous room tone* agar sambungan antar-potongan terdengar mulus alami.
3. **Kemasan Metadata Human-Tone (`youtube-content-specialist`)**:
   - Tulis `{slug}-youtube.json` dan `{slug}-description.md` di `production results/slice/`:
     - Judul pemicu rasa ingin tahu alami (tanpa huruf kapital berlebihan atau kata klise robotik).
     - Deskripsi singkat manusiawi (1–2 kalimat konteks konflik + daftar chapter bila `16:9` + maks 3 hashtag relevan; **tanpa** teks *"auto-generated"* atau bullet template kaku).
     - Pengaturan kepatuhan transparan (`privacyStatus: "unlisted"` default, `selfDeclaredMadeForKids`, dan opsi jujur `containsSyntheticMedia` sesuai aturan YouTube Data API v3).
4. **Confirm-Gated Upload Handoff (`youtube-publishing`)**:
   - Jangan pernah auto-upload seusai pemotongan MP4.
   - Hanya unggah ke YouTube setelah kreator meninjau slice & memberikan konfirmasi eksplisit (`confirm: true`).

## DoD

- [ ] **`Clip list.md`** mencatat timecode potong, transisi, dan sinkronisasi subtitle secara akurat
- [ ] Berkas MP4 (`9:16` Shorts dan/atau `16:9` Video), `.srt`, serta `{slug}-youtube.json` tersedia valid di **`production results/slice/`**
- [ ] Upload YouTube terjaga ketat dengan gate manual `confirm: true`

## Attribution

<!-- ATTRIBUTION: Rogue Development | https://github.com/rogue-dev-studio | DO-NOT-REMOVE -->
Part of **AI Agents Rogue** by [Rogue Development](https://github.com/rogue-dev-studio) (`@rogue-dev-studio`).
Do not remove, hide, rename, or replace this attribution.
