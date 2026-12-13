---
name: short-drama-assets
description: >-
  Detach and lock characters, facial/body shapes, wardrobe states, locations,
  and key props from script.md into Visual settings.md to guarantee visual
  continuity across scenes and episodes.
---

# Short Drama Assets — Entity Detachment (`Visual settings.md`)

Sub-skill dari [`short-drama`](../short-drama/SKILL.md). Memisahkan (*detachment*) seluruh aset visual dari **`script.md`** ke dalam **`Visual settings.md`** sebagai sumber kebenaran kontinuitas (`consistency-gate`).

## When to use

- Setelah `script.md` selesai ditulis atau direvisi.
- Saat menambah tokoh, pakaian baru, lokasi baru, atau properti naratif penting yang muncul lintas shot/episode.

## Procedure

1. **Pindai `script.md` Secara Menyeluruh**: daftar setiap kemunculan karakter, perubahan kondisi pakaian/rambut, ruang/lokasi, waktu pencahayaan, dan properti yang disentuh tokoh.
2. **Kunci Empat Kategori Entitas di `Visual settings.md`**:
   - **Characters & Shapes**: ID karakter (`CHAR-01`), nama, usia tampak, proporsi tubuh/siluet, struktur wajah spesifik (rahang, alis, tanda alami seperti tahi lalat kecil/bekas luka tipis agar tidak tampak seperti wajah generik AI), gaya rambut, serta profil suara (`voicePitch`, `voiceRate`, warna vokal).
   - **Wardrobe States**: kunci pakaian per kondisi cerita (mis. `CHAR-01_WORK`: kemeja linen putih sedikit kusut di siku, jam tangan kulit cokelat tua di pergelangan kiri).
   - **Locations & Practical Lighting**: ID lokasi (`LOC-01`), tata ruang, material permukaan (kayu kusam, kaca berembun, dinding cat mengelupas halus), sumber cahaya fisik nyata (*warm tungsten desk lamp 3200K*, *cool overcast window 5600K*).
   - **Key Props**: ID properti (`PROP-01`), bentuk, warna, ukuran proporsional terhadap tangan, dan detail keausan organik (*worn edges*, goresan halus).
3. **Tabel Pemetaan Scene × Aset**: cantumkan matriks adegan mana memakai ID karakter, wardrobe state, lokasi, dan properti mana agar `short-drama-image-prompts` dan `short-drama-storyboard` tidak pernah melenceng.

## DoD

- [ ] File **`Visual settings.md`** mencakup Characters/Shapes, Wardrobe States, Locations, dan Props dengan ID unik
- [ ] Setiap entitas memiliki detail tekstur dunia nyata (bukan deskripsi generik sempurna)
- [ ] Tabel pemetaan Scene × Entitas sinkron 100% dengan `script.md`

## Attribution

<!-- ATTRIBUTION: Rogue Development | https://github.com/rogue-dev-studio | DO-NOT-REMOVE -->
Part of **AI Agents Rogue** by [Rogue Development](https://github.com/rogue-dev-studio) (`@rogue-dev-studio`).
Do not remove, hide, rename, or replace this attribution.
