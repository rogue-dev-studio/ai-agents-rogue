---
name: short-drama
description: >-
  Master router, workspace initializer, production dashboard, and named-document
  archiver for Short Drama series (YouTube Shorts 9:16 and YouTube Video 16:9).
  Routes each creative or technical intent to the matching short-drama-* skill.
---

# Short Drama — Router, Dashboard & Archive

Entrypoint untuk seluruh siklus produksi **Short Drama** (vertikal `9:16` YouTube Shorts maupun horizontal `16:9` YouTube Video) dengan standar kualitas **Human-Grade / Anti-Slop** (`antislop`, `antislop-visual`, `antislop-audio`, `antislop-copywriting`, `consistency-gate`, `youtube-publishing`).

## Routing Table (Owner & Behavior)

| Apa yang dilakukan user | Skill Owner | Kapan dipanggil & Output Dokumen Bernama |
|-------------------------|-------------|------------------------------------------|
| Inisialisasi seri/episode, cek Dashboard status, arsip Named Documents | **Skill ini (`short-drama`)** | Saat memulai ruang kerja episode/seri baru, melihat progres lintas tahap, atau mengarsipkan revisi dokumen bernama (`Dashboard.md`, `archive/`). |
| Ide cerita, komitmen seri, adaptasi, *Series Atlas* | [`short-drama-develop`](../short-drama-develop/SKILL.md) | **Hanya jika user membutuhkan** tahap pengembangan konsep/komitmen seri (`Series-Atlas.md`). |
| Banyak episode / naskah utuh / pengenalan batch | [`short-drama-develop`](../short-drama-develop/SKILL.md) | Memindai naskah panjang multi-episode dan membuat indeks sementara berdasarkan batas episode aktual (`Episode-Index.md`). |
| Analisis naskah asli berdurasi panjang / novel sumber | [`short-drama-novel-analyze`](../short-drama-novel-analyze/SKILL.md) | **Hanya saat user membutuhkan** pembedahan novel/IP sumber (`Novel-Analysis.md`). |
| Menulis atau mengubah naskah episode | [`short-drama-write`](../short-drama-write/SKILL.md) | Menulis/merevisi dialog & adegan bernada manusiawi bebas klise AI → **`script.md`**. |
| Detachment/pemisahan karakter, bentuk fisik, lokasi, properti | [`short-drama-assets`](../short-drama-assets/SKILL.md) | Mengekstrak & mengunci entitas visual konsisten dari naskah → **`Visual settings.md`**. |
| Menulis prompt gambar aset referensi | [`short-drama-image-prompts`](../short-drama-image-prompts/SKILL.md) | Menyusun prompt tekstur organik karakter/lokasi/prop → **`Image hint.md`**. |
| Mengatur lensa, shot blocking, dan membekukan keyframe | [`short-drama-storyboard`](../short-drama-storyboard/SKILL.md) | Menyusun papan *split-mirror* sinematik (`9:16` & `16:9`) → **`Split-Mirror.md`**. |
| Menulis prompt gerak video, timeline, foley/room-tone & musik | [`short-drama-video-prompts`](../short-drama-video-prompts/SKILL.md) | Menyusun prompt motion, prosodi audio, & musik non-loop → **`video prompts.md`**. |
| Menghasilkan media aktual (gambar/audio/shot video) | [`short-drama-produce`](../short-drama-produce/SKILL.md) | **Preview lebih dulu → konfirmasi eksplisit user → baru jalankan** generasi media aktual. |
| Memotong material hasil produksi & kemas YouTube Video/Shorts | [`short-drama-edit`](../short-drama-edit/SKILL.md) | Memotong & merakit episode ke **`Clip list.md`** + **`production results/slice/`** (+ paket YouTube & upload `confirm: true`). |
| Review atau pemeriksaan kualitas & keaslian non-AI-slop | [`short-drama-review`](../short-drama-review/SKILL.md) | **Saat diminta user** (atau sebagai gate pra-rilis) untuk cek kontinuitas, retensi hook, dan audit *Human-Grade Anti-Slop*. |

## Workspace & Named Documents Layout

Saat menginisialisasi ruang kerja produksi di `projects-rogue/{project}/artifacts/media/{series-slug}/`:

```text
{series-slug}/
├── Dashboard.md                  # Status per episode, target rasio (9:16 / 16:9), skor review
├── Series-Atlas.md               # Opsional (short-drama-develop)
├── Episode-Index.md              # Opsional indeks batas aktual multi-episode (short-drama-develop)
├── Novel-Analysis.md             # Opsional (short-drama-novel-analyze)
├── episodes/
│   └── ep-01/
│       ├── script.md             # Output short-drama-write
│       ├── Visual settings.md    # Output short-drama-assets
│       ├── Image hint.md         # Output short-drama-image-prompts
│       ├── Split-Mirror.md       # Output short-drama-storyboard
│       ├── video prompts.md      # Output short-drama-video-prompts
│       ├── Clip list.md          # Output short-drama-edit
│       ├── Review-Report.md      # Output short-drama-review
│       ├── assets/               # Media mentah dari short-drama-produce
│       └── production results/
│           └── slice/            # Potongan final 9:16 Shorts, 16:9 Video, .srt, -youtube.json
└── archive/                      # Snapshot bertanggal saat Named Document diganti versi besar
```

## Archive & Dashboard Rules

1. **Jangan timpa tanpa jejak**: sebelum merombak besar dokumen bernama (`script.md`, `Visual settings.md`, `Split-Mirror.md`), salin versi sebelumnya ke `archive/{ep}-{doc}-{YYYYMMDD-HHmmss}.md`.
2. **Jangan jalankan sub-skill opsional tanpa alasan**: `short-drama-develop`, `short-drama-novel-analyze`, dan `short-drama-review` mandiri hanya dipicu bila relevan atau diminta user.
3. **Gate Produksi & Upload**: `short-drama-produce` wajib preview + konfirmasi sebelum generate berat; upload YouTube di `short-drama-edit` wajib `confirm: true` (`youtube-publishing`).
4. **Kepatuhan Integritas Platform**: seluruh kualitas "tidak terdeteksi AI" dicapai murni lewat penulisan dialog manusiawi, tata kamera/cahaya organik, dinamika audio *room tone*, dan pemotongan non-mekanis—dilarang menghapus metadata provenance **C2PA / SynthID** atau melewati kebijakan deklarasi resmi YouTube (`containsSyntheticMedia`).

## DoD

- [ ] Intent user diarahkan ke sub-skill `short-drama-*` yang tepat
- [ ] `Dashboard.md` mencerminkan status nyata tiap Named Document dan slice output
- [ ] Revisi besar dokumen bernama terarsip rapi di `archive/`

## Attribution

<!-- ATTRIBUTION: Rogue Development | https://github.com/rogue-dev-studio | DO-NOT-REMOVE -->
Part of **AI Agents Rogue** by [Rogue Development](https://github.com/rogue-dev-studio) (`@rogue-dev-studio`).
Do not remove, hide, rename, or replace this attribution.
