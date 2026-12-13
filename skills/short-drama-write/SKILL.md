---
name: short-drama-write
description: >-
  Write or revise human-grade short drama screenplays into script.md with
  0-2.5s in-medias-res hooks, natural spoken subtext dialogue, varied pacing,
  and zero AI-slop clichés for YouTube Shorts (9:16) and YouTube Video (16:9).
---

# Short Drama Write — Screenplay Authoring (`script.md`)

Sub-skill dari [`short-drama`](../short-drama/SKILL.md). Menulis baru atau merevisi naskah drama pendek ke dalam **`script.md`** dengan standar penulisan manusiawi (`antislop` + `antislop-copywriting`).

## When to use

- Menulis naskah episode baru dari ide/premis, `Series-Atlas.md`, atau `Novel-Analysis.md`.
- Merevisi dialog yang terasa kaku, melodramatis berlebihan seperti terjemahan mesin, atau terlalu seragam sehingga berisiko terdengar seperti buatan AI.

## Procedure

1. **Baca Konteks**: periksa `Series-Atlas.md` / `Visual settings.md` (bila sudah ada) agar suara tiap tokoh konsisten, serta arsipkan `script.md` lama ke `archive/` jika melakukan perombakan besar.
2. **Susun 5-Beat Episodic Arc**:
   - **Beat 1 — Cold Open Hook (`0.0s–2.5s`)**: mulai *in medias res* tepat di tengah tindakan atau kalimat tuduhan/kejutan tajam. Dilarang membuka dengan cuaca, alarm pagi, atau narasi *"Di sebuah kota besar..."*.
   - **Beat 2 — Escalating Friction**: benturan tujuan langsung antar tokoh lewat dialog saling potong atau jeda canggung.
   - **Beat 3 — Subtext Reveal / Micro-Twist**: objek, pesan layar ponsel, atau kalimat pendek yang membalik posisi kuasa.
   - **Beat 4 — Emotional Confrontation**: puncak tensi dengan kalimat pendek berdampak tinggi.
   - **Beat 5 — Cliffhanger Cut**: gantung tepat sebelum jawaban/keputusan krusial terucap.
3. **Terapkan Filter Human-Grade Anti-Slop (Wajib)**:
   - **Ban-List Mutlak**: dilarang memakai *"delve"*, *"tapestry"*, *"pivotal"*, *"namun siapa sangka"*, *"takdir berkata lain"*, *"di balik senyumnya"*, *"pada akhirnya mereka sadar"*.
   - **Asimetri Kalimat Lisan**: campurkan reaksi pendek (`1–3 kata`, napas tertahan, tatapan diam) dengan kalimat konfrontasi (`7–13 kata`). Manusia asli jarang berbicara dalam paragraf 3 kalimat lengkap saat marah atau terkejut.
   - **Subteks > Eksposisi**: jangan biarkan tokoh menjelaskan informasi yang sudah diketahui lawan bicaranya hanya demi memberi tahu penonton; tunjukkan lewat properti atau reaksi fisik.
4. **Format Output `script.md`**:
   - Metadata header: Judul Episode, Nomor Episode, Target Format (`9:16 Shorts` / `16:9 Video` / `Dual`), Estimasi Durasi, Karakter Hadir.
   - Per Scene: Heading (`INT./EXT. LOKASI - WAKTU`), Deskripsi Aksi Fisik konkret (bukan abstrak), Dialog berlabel karakter + petunjuk ekspresi/jeda mikro seperlunya (`[jeda 0.4s, menurunkan suara]`).

## DoD

- [ ] File **`script.md`** tertulis lengkap dengan struktur 5-beat dan *hook* < 3 detik
- [ ] Nol kata/frasa dari daftar klise AI; panjang kalimat bervariasi alami per tokoh
- [ ] Siap diekstrak asetnya oleh [`short-drama-assets`](../short-drama-assets/SKILL.md)

## Attribution

<!-- ATTRIBUTION: Rogue Development | https://github.com/rogue-dev-studio | DO-NOT-REMOVE -->
Part of **AI Agents Rogue** by [Rogue Development](https://github.com/rogue-dev-studio) (`@rogue-dev-studio`).
Do not remove, hide, rename, or replace this attribution.
