#!/usr/bin/env bash
# Japanese Font Kit - Automated Setup
# Downloads and installs free Japanese fonts for VN/CG/game development.
# All fonts are free for commercial use. Check individual licenses for redistribution.
set -euo pipefail

FONT_DIR="${FONT_DIR:-$HOME/fonts}"
TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

# Colors
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; NC='\033[0m'
info()  { echo -e "${GREEN}[+]${NC} $*"; }
warn()  { echo -e "${YELLOW}[!]${NC} $*"; }
error() { echo -e "${RED}[x]${NC} $*"; }

mkdir -p "$FONT_DIR"/{gothic,mincho,maru-gothic,handwritten,design,pixel,horror}

# ─── Helper functions ───

gh_clone_fonts() {
    local repo="$1" dest="$2" subdir="${3:-fonts/ttf}"
    info "Cloning $repo ..."
    git clone --depth 1 --filter=blob:none --sparse "https://github.com/$repo.git" "$TMPDIR/$(basename $repo)" 2>/dev/null
    cd "$TMPDIR/$(basename $repo)"
    git sparse-checkout set "$subdir" 2>/dev/null || true
    find . -name "*.ttf" -o -name "*.otf" | while read f; do
        cp "$f" "$dest/"
    done
    cd - >/dev/null
}

gh_release_dl() {
    local repo="$1" dest="$2" pattern="${3:-*.zip}"
    info "Downloading release from $repo ..."
    cd "$TMPDIR"
    gh release download --repo "$repo" --pattern "$pattern" 2>/dev/null || return 1
    for z in *.zip; do
        [ -f "$z" ] && unzip -qo "$z" -d extracted/ && rm "$z"
    done
    find extracted/ -name "*.ttf" -o -name "*.otf" | while read f; do
        cp "$f" "$dest/"
    done
    rm -rf extracted/
    cd - >/dev/null
}

dl_url() {
    local url="$1" dest="$2" fname="$3"
    info "Downloading $fname ..."
    curl -sL -o "$TMPDIR/$fname" "$url"
    if file "$TMPDIR/$fname" | grep -q "Zip"; then
        unzip -qo "$TMPDIR/$fname" -d "$TMPDIR/extracted/"
        find "$TMPDIR/extracted/" -name "*.ttf" -o -name "*.otf" | while read f; do
            cp "$f" "$dest/"
        done
        rm -rf "$TMPDIR/extracted/"
    else
        cp "$TMPDIR/$fname" "$dest/"
    fi
    rm -f "$TMPDIR/$fname"
}

# ─── Category selector ───

CATEGORIES="${1:-all}"

should_install() {
    [[ "$CATEGORIES" == "all" ]] || [[ "$CATEGORIES" == *"$1"* ]]
}

# ═══════════════════════════════════════════════════════
# Gothic (ゴシック体) — UI, dialogue, body text
# ═══════════════════════════════════════════════════════
if should_install "gothic"; then
    info "=== Gothic (ゴシック体) ==="

    # BIZ UDGothic
    gh_release_dl "googlefonts/morisawa-biz-ud-gothic" "$FONT_DIR/gothic" || \
        gh_clone_fonts "googlefonts/morisawa-biz-ud-gothic" "$FONT_DIR/gothic"

    # M PLUS 1
    gh_clone_fonts "coz-m/MPLUS_FONTS" "$FONT_DIR/gothic" "fonts/ttf"

    # IBM Plex Sans JP
    info "Downloading IBM Plex Sans JP ..."
    gh release download --repo IBM/plex --pattern 'TrueType.zip' --dir "$TMPDIR" 2>/dev/null || true
    if [ -f "$TMPDIR/TrueType.zip" ]; then
        unzip -qo "$TMPDIR/TrueType.zip" -d "$TMPDIR/plex/"
        find "$TMPDIR/plex/" -path "*IBMPlexSansJP*" -name "*.ttf" | while read f; do
            cp "$f" "$FONT_DIR/gothic/"
        done
        rm -rf "$TMPDIR/plex/" "$TMPDIR/TrueType.zip"
    else
        gh_clone_fonts "IBM/plex" "$FONT_DIR/gothic" "packages/plex-sans-jp/fonts/complete/ttf"
    fi

    # LINE Seed JP
    info "Downloading LINE Seed JP ..."
    curl -sL -o "$TMPDIR/lineseed.zip" "https://seed.line.me/src/images/fonts/LINE_Seed_JP.zip" || true
    if [ -f "$TMPDIR/lineseed.zip" ] && file "$TMPDIR/lineseed.zip" | grep -q "Zip"; then
        unzip -qo "$TMPDIR/lineseed.zip" -d "$TMPDIR/lineseed/"
        find "$TMPDIR/lineseed/" -name "*.ttf" -o -name "*.otf" | while read f; do
            cp "$f" "$FONT_DIR/gothic/"
        done
        rm -rf "$TMPDIR/lineseed/" "$TMPDIR/lineseed.zip"
    else
        warn "LINE Seed JP: direct download failed. Get manually from https://seed.line.me/index_jp.html"
    fi
fi

# ═══════════════════════════════════════════════════════
# Mincho (明朝体) — narration, atmosphere
# ═══════════════════════════════════════════════════════
if should_install "mincho"; then
    info "=== Mincho (明朝体) ==="
    gh_clone_fonts "fontdasu/ShipporiMincho" "$FONT_DIR/mincho"
    gh_release_dl "googlefonts/morisawa-biz-ud-mincho" "$FONT_DIR/mincho" || \
        gh_clone_fonts "googlefonts/morisawa-biz-ud-mincho" "$FONT_DIR/mincho"
    gh_clone_fonts "nagamaki008/NewTegomin" "$FONT_DIR/mincho"
    gh_clone_fonts "googlefonts/zen-oldmincho" "$FONT_DIR/mincho"
    gh_clone_fonts "FontKai-Kaisei/Kaisei" "$FONT_DIR/mincho"
    gh_clone_fonts "satsuyako/Hina-Mincho" "$FONT_DIR/mincho"
fi

# ═══════════════════════════════════════════════════════
# Maru Gothic (丸ゴシック) — cute, soft
# ═══════════════════════════════════════════════════════
if should_install "maru-gothic"; then
    info "=== Maru Gothic (丸ゴシック) ==="
    gh_clone_fonts "googlefonts/zen-marugothic" "$FONT_DIR/maru-gothic"

    # Rounded Mgen+ (large, ~500MB)
    info "Downloading Rounded Mgen+ (this may take a while) ..."
    curl -sL -o "$TMPDIR/rmgenplus.tar.xz" \
        "https://ftp.iij.ad.jp/pub/osdn.jp/users/8/8636/rounded-mgenplus-20150602.tar.xz" 2>/dev/null || true
    if [ -f "$TMPDIR/rmgenplus.tar.xz" ] && [ "$(stat -c%s "$TMPDIR/rmgenplus.tar.xz" 2>/dev/null || echo 0)" -gt 1000 ]; then
        tar xf "$TMPDIR/rmgenplus.tar.xz" -C "$TMPDIR/"
        find "$TMPDIR/" -name "*.ttf" | while read f; do cp "$f" "$FONT_DIR/maru-gothic/"; done
        rm -rf "$TMPDIR/rounded-mgenplus"* "$TMPDIR/rmgenplus.tar.xz"
    else
        warn "Rounded Mgen+: download failed. Try OSDN mirror manually."
    fi

    # GenJyuuGothic
    info "Downloading GenJyuuGothic ..."
    git clone --depth 1 "https://github.com/lecramyajiv/ttf-genjyuu-gothic.git" "$TMPDIR/genjyuu" 2>/dev/null || true
    if [ -d "$TMPDIR/genjyuu" ]; then
        find "$TMPDIR/genjyuu" -name "*.ttf" | while read f; do cp "$f" "$FONT_DIR/maru-gothic/"; done
        rm -rf "$TMPDIR/genjyuu"
    fi
fi

# ═══════════════════════════════════════════════════════
# Handwritten (手書き風) — character personality
# ═══════════════════════════════════════════════════════
if should_install "handwritten"; then
    info "=== Handwritten (手書き風) ==="
    gh_clone_fonts "fontworks-fonts/Klee" "$FONT_DIR/handwritten"
    gh_clone_fonts "satsuyako/YomogiFont" "$FONT_DIR/handwritten"
    gh_clone_fonts "noriokanisawa/HachiMaruPop" "$FONT_DIR/handwritten"
    gh_clone_fonts "tanukifont/YuseiMagic" "$FONT_DIR/handwritten"
fi

# ═══════════════════════════════════════════════════════
# Design (デザイン・装飾) — titles, logos
# ═══════════════════════════════════════════════════════
if should_install "design"; then
    info "=== Design (デザイン) ==="
    gh_clone_fonts "syakuzen/DelaGothic" "$FONT_DIR/design"
    gh_clone_fonts "fontworks-fonts/Reggae" "$FONT_DIR/design"
    gh_clone_fonts "fontworks-fonts/Train" "$FONT_DIR/design"

    # LogoTypeGothic
    info "Downloading LogoTypeGothic ..."
    curl -sL -o "$TMPDIR/logo.zip" "https://www.fontna.com/font/LogoTypeGothic.zip" 2>/dev/null || true
    if [ -f "$TMPDIR/logo.zip" ] && file "$TMPDIR/logo.zip" | grep -q "Zip"; then
        unzip -qo "$TMPDIR/logo.zip" -d "$TMPDIR/logo/"
        find "$TMPDIR/logo/" -name "*.ttf" -o -name "*.otf" | while read f; do
            cp "$f" "$FONT_DIR/design/"
        done
        rm -rf "$TMPDIR/logo/" "$TMPDIR/logo.zip"
    else
        warn "LogoTypeGothic: download failed. Get manually from https://www.fontna.com/"
    fi
fi

# ═══════════════════════════════════════════════════════
# Pixel (ピクセル) — retro game UI
# ═══════════════════════════════════════════════════════
if should_install "pixel"; then
    info "=== Pixel (ピクセル) ==="
    gh_clone_fonts "fontworks-fonts/DotGothic16" "$FONT_DIR/pixel"
fi

# ═══════════════════════════════════════════════════════
# Horror (ホラー) — dark, unsettling
# ═══════════════════════════════════════════════════════
if should_install "horror"; then
    info "=== Horror (ホラー) ==="
    git clone --depth 1 "https://github.com/amazusa/ToronoGlitch.git" "$TMPDIR/toronoglitch" 2>/dev/null
    find "$TMPDIR/toronoglitch" -name "*.otf" | while read f; do
        cp "$f" "$FONT_DIR/horror/"
    done
    rm -rf "$TMPDIR/toronoglitch"
    warn "Booth-only fonts (D.C.メルティスクラッチ, 不知火, SY気もミン) need manual download with Booth login."
fi

# ═══════════════════════════════════════════════════════
# Register with fontconfig
# ═══════════════════════════════════════════════════════
info "=== Registering fonts ==="
FONTCONFIG_DIR="$HOME/.local/share/fonts"
mkdir -p "$FONTCONFIG_DIR"
for dir in "$FONT_DIR"/*/; do
    name="$(basename "$dir")"
    target="$FONTCONFIG_DIR/$name"
    if [ ! -e "$target" ]; then
        ln -s "$dir" "$target"
    fi
done
fc-cache -f 2>/dev/null || true

TOTAL=$(find "$FONT_DIR" -name "*.ttf" -o -name "*.otf" | wc -l)
SIZE=$(du -sh "$FONT_DIR" | cut -f1)
info "Done! Installed $TOTAL font files ($SIZE) to $FONT_DIR"
info "Font selection guide: font-selection.md"
