---
name: short-drama-video-prompts
description: >-
  Write per-shot camera/actor motion prompts, J/L-cut timeline cues, natural
  voice prosody, room-tone foley, and non-template music direction from
  Split-Mirror.md into video prompts.md.
---

# Short Drama Video Prompts — Motion, Timeline & Sound (`video prompts.md`)

Sub-skill dari [`short-drama`](../short-drama/SKILL.md). Menerjemahkan keyframe beku di **`Split-Mirror.md`** menjadi instruksi gerak video, ritme transisi timeline, suara, dan musik organik di **`video prompts.md`** (`antislop-visual` + `antislop-audio`).

## When to use

- Setelah `Split-Mirror.md` disetujui dan sebelum eksekusi generasi media di `short-drama-produce`.

## Procedure

1. **Motion Direction per Shot (Anti-Morphing)**:
   - Tentukan satu gerak kamera fisik terukur (`subtle push-in`, `handheld micro-drift`, `pan-left follow`, `static locked tripod`, `pull-back reveal`) + satu aksi mikro manusiawi (*mengalihkan tatapan, jari mengetuk meja, menarik napas tertahan*).
   - Hindari deskripsi gerak berlebihan dalam satu klip pendek yang memicu *liquid morphing* atau *slow-motion float* khas video AI.
2. **Timeline & J-Cut / L-Cut Transitions**:
   - Tandai offset audio terhadap potongan gambar (mis. suara lawan bicara masuk `0.25s` sebelum cut ke wajahnya / *J-cut*, atau reaksi wajah ditahan `0.35s` setelah kalimat selesai / *L-cut*).
3. **Voice Prosody, Room Tone & Non-Template Music (`antislop-audio`)**:
   - Spesifikasikan dinamika vokal tiap dialog (tempo bicara, penekanan kata, tarikan napas halus, bisikan vs suara tertahan).
   - Wajibkan lapisan **Continuous Room Tone & Foley** sesuai lokasi (`LOC-*`: dengung AC kantor pelan, hujan tipis di kaca, gesekan kain/kursi) agar tidak terjadi keheningan digital mati di sela dialog.
   - Arahkan musik latar yang mengikuti kurva tensi adegan (masuk tipis saat *twist*, berhenti mendadak saat konfrontasi kunci untuk efek dramatis, bukan *lo-fi/corporate loop* konstan).
4. Tulis seluruh spesifikasi per Shot ID + peta trek audio timeline ke **`video prompts.md`**.

## DoD

- [ ] File **`video prompts.md`** terpetakan 1:1 terhadap seluruh Shot ID di `Split-Mirror.md`
- [ ] Memuat gerak fisik realistis, offset J/L-cut, prosodi dialog, *room tone* lokasi, dan kurva musik dinamis
- [ ] Bebas efek *float/morphing* maupun loop musik generik

## Attribution

<!-- ATTRIBUTION: Rogue Development | https://github.com/rogue-dev-studio | DO-NOT-REMOVE -->
Part of **AI Agents Rogue** by [Rogue Development](https://github.com/rogue-dev-studio) (`@rogue-dev-studio`).
Do not remove, hide, rename, or replace this attribution.
