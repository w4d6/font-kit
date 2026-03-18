# Japanese Font Selection Guide

All fonts are installed at `/home/claude/fonts/` and registered via fontconfig.
License: all fonts listed here are free for commercial use. Verify each font's license for redistribution.

## Quick Reference: Use Case → Font

| Use Case | Primary Pick | Alternatives |
|----------|-------------|--------------|
| VN dialogue (main text) | BIZ UDPGothic-Regular | LINE Seed Rg, Mplus1-Regular |
| VN narration / monologue | ShipporiMincho-Regular | ZenOldMincho-Regular, BIZ UDPMincho |
| VN title screen | DelaGothicOne | LogoTypeGothic, ReggaeOne |
| Cute character voice | ZenMaruGothic-Medium | HachiMaruPop, GenJyuuGothic-P |
| Serious / formal text | IBMPlexSansJP-Regular | BIZ UDGothic-Regular |
| Handwritten note / letter | KleeOne-Regular | Yomogi, YuseiMagic |
| System UI / HUD | Mplus1-Medium | LINE Seed Bd, BIZ UDGothic |
| Retro / pixel game | DotGothic16 | — |
| Chapter title / emphasis | KaiseiTokumin-Bold | DelaGothicOne |
| Emotional / poetic text | HinaMincho | NewTegomin, ShipporiMinchoB1 |
| Logo / branding | LogoTypeGothic | TrainOne (outline), ReggaeOne |

## Category Details

### 1. Gothic (ゴシック体) — `/home/claude/fonts/gothic/`
Clean, modern sans-serif. Best for UI, dialogue, body text.

| Font | Weights | Character | Best For |
|------|---------|-----------|----------|
| **BIZ UDGothic** | Rg, Bd (+ P variants) | UD readable, JIS Level 4 | VN dialogue, accessibility-focused |
| **LINE Seed JP** | Th, Rg, Bd, Eb | Friendly corporate, rounded terminals | UI text, modern feel |
| **Mplus 1** | 9 weights (Thin→Black) | Geometric, neutral | Game UI, variable weight needs |
| **IBM Plex Sans JP** | 8 weights (Thin→Bold) | Professional, geometric | Formal documents, serious tone |

### 2. Mincho (明朝体) — `/home/claude/fonts/mincho/`
Serif fonts with brush-stroke aesthetics. Best for narration, atmosphere.

| Font | Weights | Character | Best For |
|------|---------|-----------|----------|
| **しっぽり明朝** | 5 weights (Rg→ExBd) + B1 variant | Elegant, traditional printing feel | Narration, literary text |
| **BIZ UDMincho** | Rg, Bd (+ P variants) | UD readable, modern mincho | Long narration, readability priority |
| **ZEN Old Mincho** | 5 weights (Rg→Black) | Classic, old-style, warm | Period pieces, emotional scenes |
| **解星 Kaisei** | 4 subfamilies × 3-4 weights | Ornate, calligraphic beauty | Chapter titles, emphasis text |
| **ひな明朝** | Regular only | Delicate, feminine, antique | Emotional/poetic scenes, female character inner voice |
| **ニューテゴミン** | Regular only | Hand-drawn mincho, warm | Gentle narration, letter-style text |

### 3. Maru Gothic (丸ゴシック) — `/home/claude/fonts/maru-gothic/`
Rounded sans-serif. Soft, friendly, approachable.

| Font | Weights | Character | Best For |
|------|---------|-----------|----------|
| **ZEN丸ゴシック** | 5 weights (Lt→Black) | Clean rounded, balanced | Cute character dialogue, soft UI |
| **Rounded Mgen+** | 7 weights × 13 variants | Massive glyph coverage, rounded M+ | General rounded needs, max compatibility |
| **源柔ゴシック** | 7 weights (ExLt→Heavy) + P, Mono | Source Han Sans rounded derivative | Body text needing softness |

### 4. Handwritten (手書き風) — `/home/claude/fonts/handwritten/`
Personal, warm, character-driven.

| Font | Character | Best For |
|------|-----------|----------|
| **クレー One** | Pen-style calligraphy, elegant | Diary entries, teacher character, formal handwriting |
| **Yomogi** | Casual feminine handwriting | Young female character notes, casual letters |
| **はちまるポップ** | Round, bubbly, childlike | Kids, cheerful characters, pop signage |
| **YuseiMagic** | Felt-pen magic marker style | Casual notes, graffiti, informal labels |

### 5. Design (デザイン・装飾) — `/home/claude/fonts/design/`
High-impact display fonts for titles and logos.

| Font | Character | Best For |
|------|-----------|----------|
| **デラゴシック One** | Ultra-heavy, impactful, bold | Main titles, impact text, action scenes |
| **ロゴたいぷゴシック** | Logo-optimized, stylish | Game logos, brand titles |
| **レゲエ One** | Groovy, hand-painted brush | Fun/casual titles, comedy genre |
| **トレイン One** | Outline/inline double-line | Decorative headers, retro-modern titles |

### 6. Pixel (ピクセル) — `/home/claude/fonts/pixel/`

| Font | Character | Best For |
|------|-----------|----------|
| **DotGothic16** | 16px dot matrix style | Retro game UI, terminal screens, nostalgic feel |

### 7. Horror (ホラー・ダーク) — `/home/claude/fonts/horror/`

| Font | Variants | Character | Best For |
|------|----------|-----------|----------|
| **瀞ノグリッチ黒体** | H1-H4 (glitch intensity) | Source Han Sans + glitch effect | Horror title, glitch UI, corrupted text |
| **瀞ノグリッチ明朝** | H1-H4 (glitch intensity) | Source Han Serif + glitch effect | Horror narration, unsettling atmosphere |

## VN Scene-Based Selection

```
Opening/Title   → DelaGothicOne or LogoTypeGothic (large, impactful)
Dialogue box     → BIZ UDPGothic-Regular (readable, neutral)
Narration        → ShipporiMincho-Regular (literary atmosphere)
Inner monologue  → ShipporiMincho in italic/lighter weight
System/UI        → Mplus1-Medium (clean, multi-weight)
Flashback        → HinaMincho or NewTegomin (dreamy, nostalgic)
Letter/Note      → KleeOne or Yomogi (handwritten feel)
Shouting/Impact  → DelaGothicOne-Regular (heavy weight)
Cute character   → ZenMaruGothic-Medium (soft, round)
Serious scene    → ZenOldMincho-Bold (heavy, grave)
Comedy scene     → ReggaeOne (fun, casual)
Retro sequence   → DotGothic16 (pixel art feel)
Horror scene     → 瀞ノグリッチ黒体 H2-H3 (glitch, unsettling)
Horror narration → 瀞ノグリッチ明朝 H1-H2 (subtle corruption)
```

## Font Pairing Recommendations

1. **Standard VN pair**: BIZ UDPGothic (dialogue) + ShipporiMincho (narration)
2. **Cute/romance**: ZenMaruGothic (dialogue) + HinaMincho (narration)
3. **Serious/thriller**: IBMPlexSansJP (dialogue) + ZenOldMincho (narration)
4. **Retro/nostalgic**: DotGothic16 (UI) + NewTegomin (narration)
5. **Horror/dark**: 瀞ノグリッチ黒体 (dialogue) + 瀞ノグリッチ明朝 (narration)

## Notes
- **P variants** (e.g. BIZUDPGothic) = proportional spacing, better for body text
- **Non-P variants** = fixed-width kana, better for vertically aligned text
- For CG text overlays (CLIP STUDIO PAINT), install TTF files directly in CSP
- **瀞ノグリッチ H1-H4**: H1=軽いグリッチ, H4=激しいグリッチ。シーンの緊張度で使い分け
- Additional horror fonts (D.C.メルティスクラッチ, 不知火, SY気もミン) require Booth login — download manually
