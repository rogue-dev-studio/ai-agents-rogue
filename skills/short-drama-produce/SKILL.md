---
name: short-drama-produce
description: >-
  Generate actual short drama media assets (keyframe images, character speech,
  room-tone audio, and video shots) using a strict three-step gate: preview
  plan/sample first, obtain explicit user confirmation, and finally run batch
  generation.
---

# Short Drama Produce — Preview-Confirmed Media Generation

Sub-skill dari [`short-drama`](../short-drama/SKILL.md). Menjalankan produksi media aktual berdasarkan `Image hint.md`, `Split-Mirror.md`, dan `video prompts.md` dengan **gate 3 langkah wajib: Preview → Explicit Confirmation → Run**.

## When to use

- Saat dokumen perencanaan (`Image hint.md`, `Split-Mirror.md`, `video prompts.md`) sudah siap dan user ingin menghasilkan file gambar, suara/musik, atau klip video nyata.

## Mandatory 3-Step Production Gate

1. **Step 1 — Preview First (Wajib sebelum batch run)**:
   - Tampilkan ringkasan rencana produksi yang terukur: jumlah shot, daftar aset yang akan dibuat/dipakai ulang, provider/engine aktif (lokal procedural/FFmpeg, Ollama/Pollinations, ComfyUI, TTS, atau unggahan manual), rasio (`9:16` / `16:9`), serta pratinjau sampel/keyframe awal bila diminta.
   - Jangan langsung mengeksekusi batch berat atau berbiaya kuota tanpa persetujuan.
2. **Step 2 — Explicit Confirmation**:
   - Tunggu konfirmasi eksplisit user (di chat atau tombol/flag `confirmProduce: true` pada Studio UI/API) sebelum menjalankan batch penuh.
3. **Step 3 — Run & Verify Assets**:
   - Hasilkan media ke folder `episodes/{ep}/assets/` (`images/`, `audio/`, `shots/`).
   - Terapkan lapisan tekstur organik (*film grain* halus, warna terkalibrasi, diferensiasi pitch/rate suara per karakter, dan *room tone* lingkungan).
   - Verifikasi setiap file tidak korup (`size > 0`) dan sesuai rasio/kontinuitas karakter `Visual settings.md`.

## Security & Platform Integrity

- Pertahankan keutuhan metadata file sumber; dilarang melakukan penghapusan watermark/provenance (**C2PA / SynthID**).
- Jangan pernah menyimpan API key eksternal di dalam file project yang terlacak Git.

## DoD

- [ ] Rencana/pratinjau ditampilkan dan konfirmasi eksplisit tercatat sebelum eksekusi penuh
- [ ] Seluruh aset gambar, dialog suara, *room tone*, dan/atau klip shot tersimpan valid di `assets/`
- [ ] Siap dirangkai oleh [`short-drama-edit`](../short-drama-edit/SKILL.md)

## Attribution

<!-- ATTRIBUTION: Rogue Development | https://github.com/rogue-dev-studio | DO-NOT-REMOVE -->
Part of **AI Agents Rogue** by [Rogue Development](https://github.com/rogue-dev-studio) (`@rogue-dev-studio`).
Do not remove, hide, rename, or replace this attribution.
