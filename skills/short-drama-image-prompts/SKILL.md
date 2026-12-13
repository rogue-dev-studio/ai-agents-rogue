---
name: short-drama-image-prompts
description: >-
  Author organic, anti-slop reference image prompts for characters, locations,
  and props from Visual settings.md into Image hint.md with natural skin
  texture, physical lighting, and real camera optics.
---

# Short Drama Image Prompts — Asset Reference Hints (`Image hint.md`)

Sub-skill dari [`short-drama`](../short-drama/SKILL.md). Mengubah entitas di **`Visual settings.md`** menjadi prompt gambar referensi siap pakai di **`Image hint.md`** dengan penerapan ketat `antislop-visual`.

## When to use

- Setelah `Visual settings.md` tersedia dan sebelum membuat keyframe shot (`Split-Mirror.md`) atau menjalankan generasi gambar di `short-drama-produce`.

## Procedure

1. **Baca `Visual settings.md`**: ambil deskripsi terkunci tiap `CHAR-*`, `LOC-*`, dan `PROP-*`.
2. **Susun Prompt Referensi per Entitas**:
   - **Character Reference Sheet Prompt**: cantumkan anchor wajah/tubuh, pakaian terkunci, tekstur kulit alami (*natural skin pores, subtle asymmetrical facial features, fine fabric weave*), pencahayaan netral lembut `50mm f/2.8`, ekspresi netral + ekspresi emosi inti.
   - **Location Plate Prompt**: sudut ruang lebar `28mm`/`35mm`, sumber cahaya fisik jelas, tanda kehidupan nyata (*lived-in clutter*, debu tipis di cahaya jendela, pantulan lantai natural), tanpa tokoh agar mudah dijadikan referensi ruang.
   - **Hero Prop Macro Prompt**: close-up `85mm`, material realistis (*matte paper, brushed steel, slight thumbprint/wear*).
3. **Anti-Slop Visual Guardrails (Wajib)**:
   - **Dilarang memakai kata pemicu tampilan AI palsu**: *"hyperrealistic 8k octane render"*, *"airbrushed flawless skin"*, *"glowing magical aura"*, *"neon cyberpunk symmetry"*, *"masterpiece trending"*.
   - Sertakan **Negative / Exclusion Hints**: hindari kulit lilin/plastik, simetri tengah kaku, saturasi berlebihan, jari terdistorsi, teks acak.
   - Tandai rasio referensi (`9:16` vertikal, `16:9` sinematik, atau `1:1` sheet aset).
4. Tulis seluruh hasil terstruktur ke **`Image hint.md`**.

## DoD

- [ ] File **`Image hint.md`** memuat prompt positif + negative hints untuk seluruh `CHAR-*`, `LOC-*`, dan `PROP-*`
- [ ] Semua prompt patuh `antislop-visual` (tekstur organik, lensa & cahaya nyata, nol buzzword render plastik)
- [ ] Siap dirujuk oleh [`short-drama-storyboard`](../short-drama-storyboard/SKILL.md) dan [`short-drama-produce`](../short-drama-produce/SKILL.md)

## Attribution

<!-- ATTRIBUTION: Rogue Development | https://github.com/rogue-dev-studio | DO-NOT-REMOVE -->
Part of **AI Agents Rogue** by [Rogue Development](https://github.com/rogue-dev-studio) (`@rogue-dev-studio`).
Do not remove, hide, rename, or replace this attribution.
