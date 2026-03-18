# Japanese Font Kit

VN / CG / ゲーム制作向け日本語フリーフォントの自動セットアップ。
全フォント商用利用可。再配布条件は各フォントのライセンスを確認してください。

## Quick Start

```bash
git clone https://github.com/w4d6/font-kit.git
cd font-kit
./setup.sh
```

## Category Install

全カテゴリではなく特定のカテゴリのみインストール:

```bash
./setup.sh gothic,mincho,handwritten    # 軽量版 (~500MB)
./setup.sh all                           # 全部 (~1.5GB)
```

## Categories

| Category | Fonts | Size | Use Case |
|----------|-------|------|----------|
| **gothic** | BIZ UDGothic, LINE Seed, Mplus1, IBM Plex Sans JP | ~106MB | UI, dialogue |
| **mincho** | しっぽり明朝, BIZ UDMincho, ZEN Old Mincho, Kaisei, Hina Mincho, NewTegomin | ~377MB | Narration |
| **maru-gothic** | ZEN丸ゴシック, Rounded Mgen+, GenJyuuGothic | ~907MB | Cute/soft |
| **handwritten** | Klee One, Yomogi, HachiMaruPop, YuseiMagic | ~31MB | Character voice |
| **design** | DelaGothic, LogoTypeGothic, Reggae One, Train One | ~16MB | Titles/logos |
| **pixel** | DotGothic16 | ~2MB | Retro game UI |
| **horror** | 瀞ノグリッチ黒体/明朝 (H1-H4) | ~125MB | Horror scenes |

## Claude Code Integration

`font-selection.md` を `.claude/rules/` にコピーすると、Claude Code がシーンに応じたフォントを自動選択します:

```bash
cp font-selection.md ~/.claude/rules/font-selection.md
```

## Requirements

- `git`, `curl`, `unzip`, `gh` (GitHub CLI)
- `fontconfig` (`fc-cache`)
