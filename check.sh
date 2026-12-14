#!/usr/bin/env bash
# Repo'daki config'leri programları çalıştırmadan doğrular. Fedora'da ve FreeBSD'de çalışır;
# o sistemde olmayan bir aracın kontrolü "skip" yazıp atlanır.
# Kullanım: ./check.sh      (sorun yoksa çıkış kodu 0)

set -uo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FAILED=0
ESC=$(printf '\033')      # BSD sed "\x1b" bilmez

check() {
    local name=$1; shift
    local out
    if out=$("$@" 2>&1); then
        printf '  ok    %s\n' "$name"
    else
        printf '  FAIL  %s\n' "$name"
        printf '%s\n' "$out" | sed "s/${ESC}\[[0-9;]*m//g; s/^/        /"
        FAILED=1
    fi
}

# check_if <program> <ad> <komut…>: program bu sistemde yoksa atlar.
check_if() {
    local prog=$1; shift
    if command -v "$prog" >/dev/null 2>&1; then
        check "$@"
    else
        printf '  skip  %s (%s is not installed)\n' "$1" "$prog"
    fi
}

# Waybar'ın JSONC config'i: yorumları atıp JSON olarak ayrıştırır.
waybar_json() {
    python3 -I - "$1" <<'EOF'
import json, sys
src = open(sys.argv[1], encoding="utf-8").read()
out, i, in_str = [], 0, False
while i < len(src):
    c = src[i]
    if in_str:
        out.append(c)
        if c == "\\":
            out.append(src[i + 1]); i += 1
        elif c == '"':
            in_str = False
    elif c == '"':
        in_str = True; out.append(c)
    elif src.startswith("//", i):
        while i < len(src) and src[i] != "\n":
            i += 1
        continue
    elif src.startswith("/*", i):
        i = src.index("*/", i) + 2
        continue
    else:
        out.append(c)
    i += 1
json.loads("".join(out))
EOF
}

# GTK3 CSS'i Waybar'ın kullandığı ayrıştırıcıyla yükler (@import dahil).
gtk_css() {
    python3 -I - "$1" <<'EOF'
import sys, gi
gi.require_version("Gtk", "3.0")
from gi.repository import Gtk
errors = []
provider = Gtk.CssProvider()
provider.connect("parsing-error", lambda p, s, e: errors.append(
    f"{s.get_file().get_path() if s.get_file() else '?'}:{s.get_start_line() + 1}: {e.message}"))
try:
    provider.load_from_path(sys.argv[1])
except Exception as e:
    errors.append(str(e))
if errors:
    print("\n".join(errors)); sys.exit(1)
EOF
}

# swaync (GTK4) stili: GTK4'ün kendi ayrıştırıcısıyla (@import edilen tema dosyası dahil).
gtk4_css() {
    python3 -I - "$1" <<'EOF'
import sys, gi
gi.require_version("Gtk", "4.0")
from gi.repository import Gtk
errors = []
provider = Gtk.CssProvider()
provider.connect("parsing-error", lambda p, s, e: errors.append(
    f"{s.get_file().get_path() if s.get_file() else '?'}:{s.get_start_location().lines + 1}: {e.message}"))
provider.load_from_path(sys.argv[1])
if errors:
    print("\n".join(errors)); sys.exit(1)
EOF
}

# swaync config'i paketle gelen JSON şemasına göre (python3-jsonschema).
# Şema: Fedora /etc/xdg/swaync, FreeBSD /usr/local/etc/xdg/swaync.
swaync_conf() {
    local schema=/etc/xdg/swaync/configSchema.json
    [[ -f $schema ]] || schema=/usr/local/etc/xdg/swaync/configSchema.json
    python3 -I - "$1" "$schema" <<'EOF'
import json, os, sys
config = json.load(open(sys.argv[1], encoding="utf-8"))
try:
    import jsonschema
except ImportError:
    sys.exit(0)  # python3-jsonschema yoksa yalnızca JSON sözdizimine bakılır
if os.path.exists(sys.argv[2]):
    jsonschema.validate(config, json.load(open(sys.argv[2], encoding="utf-8")))
EOF
}

units() {
    systemd-analyze --user verify "$DOTFILES"/systemd/.config/systemd/user/*.service
}

# Repodaki her dosyanın ~ altında bağlantısı var mı (install.sh, stow). Repoya yeni bir dosya
# eklenip install.sh yeniden çalıştırılmazsa onu kullanan düğme sessizce hiçbir şey yapmaz
# (2 Aralık 2026: ~/.local/bin/session yoktu → Quick settings → Restart / Shut down).
installed_here() {
    [[ "$(realpath "$HOME/.config/niri/config.kdl" 2>/dev/null)" == \
       "$(realpath "$DOTFILES/niri/.config/niri/config.kdl")" ]]
}

links() {
    python3 -I - "$DOTFILES" <<'EOF'
import os, re, sys
from pathlib import Path
repo, home = Path(sys.argv[1]), Path.home()
packages = re.search(r'^PACKAGES="([^"]*)"', (repo / "install.sh").read_text(), re.M).group(1)
missing = []
for pkg in packages.split():
    root = repo / pkg
    for top, dirs, files in os.walk(root):
        dirs[:] = [d for d in dirs if d != "__pycache__"]       # install.sh: --ignore=__pycache__
        for name in files:
            src = Path(top) / name
            rel = src.relative_to(root)
            if (home / rel).resolve() != src.resolve():
                missing.append(f"~/{rel}")
if missing:
    print("not linked yet; run ./install.sh --skip-packages --skip-fonts:")
    print("\n".join("  " + m for m in sorted(missing)))
    sys.exit(1)
EOF
}

# mako'nun config kontrol seçeneği yok: izole bir D-Bus'ta, Wayland'a bağlanamayacak
# şekilde başlatılır; config'i okuyup "display" hatasıyla durursa config geçerlidir.
mako_conf() {
    local out
    out=$(env -u DISPLAY -u WAYLAND_SOCKET WAYLAND_DISPLAY=config-check-no-display \
          dbus-run-session -- timeout 5 mako -c "$1" 2>&1)
    if grep -q 'Failed to parse' <<<"$out"; then
        printf '%s\n' "$out"; return 1
    fi
}

# swaylock çalıştırılmaz (gerçekten kilitler!): her satırın geçerli bir seçenek olduğuna bakılır.
swaylock_conf() {
    local opts bad=0 key
    opts=$(swaylock --help 2>&1 | grep -oE -- '--[a-z-]+' | sed 's/^--//' | sort -u)
    while IFS= read -r line; do
        [[ -z "$line" || "$line" == \#* ]] && continue
        key=${line%%=*}
        if ! grep -qx -- "$key" <<<"$opts"; then
            echo "unknown option: $key"; bad=1
        fi
    done < "$1"
    return $bad
}

# Alacritty'nin config kontrol seçeneği yok: TOML olarak ayrıştırılır. Renkler `theme`'in
# ürettiği dosyada (import); o dosya presetler ve terminal şemalarıyla birlikte denetlenir.
alacritty_toml() {
    python3 -I - "$1" <<'EOF'
import sys, tomllib
tomllib.load(open(sys.argv[1], "rb"))
EOF
}

# Üretilen renk dosyası: geçerli TOML, her renk #rrggbb, normal/bright 8'er renk.
alacritty_colors() {
    python3 -I - "$1" <<'EOF'
import re, sys, tomllib
c = tomllib.load(open(sys.argv[1], "rb"))["colors"]
names = ("black", "red", "green", "yellow", "blue", "magenta", "cyan", "white")
values = [c["primary"]["background"], c["primary"]["foreground"], *c["cursor"].values(),
          *c["selection"].values(), *(c[g][n] for g in ("normal", "bright") for n in names)]
bad = [v for v in values if not re.fullmatch(r"#[0-9a-f]{6}", v)]
sys.exit(f"not #rrggbb: {bad}" if bad else 0)
EOF
}

# Her preseti geçici bir klasöre üretip her bileşenin parçasını ayrı ayrı doğrular.
presets() {
    local tmp preset rc=0
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' RETURN
    for preset in "$DOTFILES"/themes/presets/*.toml; do
        preset=$(basename "$preset" .toml)
        local out="$tmp/$preset"
        if ! "$DOTFILES/bin/.local/bin/theme" render "$preset" "$out"; then
            rc=1; continue
        fi
        niri validate -c "$out/niri.kdl" >/dev/null 2>&1 \
            || { echo "$preset: niri.kdl invalid"; niri validate -c "$out/niri.kdl" 2>&1 | tail -5; rc=1; }
        foot --check-config -c "$out/foot.ini" >/dev/null 2>&1 \
            || { echo "$preset: foot.ini invalid"; rc=1; }
        fuzzel --check-config --config "$out/fuzzel.ini" >/dev/null 2>&1 \
            || { echo "$preset: fuzzel.ini invalid"; rc=1; }
        mako_conf "$out/mako" || { echo "$preset: mako invalid"; rc=1; }
        gtk_css "$out/waybar.css" || { echo "$preset: waybar.css invalid"; rc=1; }
        gtk_css "$out/panel.css" || { echo "$preset: panel.css invalid"; rc=1; }
        gtk4_css "$out/swaync.css" || { echo "$preset: swaync.css invalid"; rc=1; }
        swaylock_conf "$out/swaylock.conf" || { echo "$preset: swaylock.conf invalid"; rc=1; }
        alacritty_colors "$out/alacritty.toml" || { echo "$preset: alacritty.toml invalid"; rc=1; }
    done
    return $rc
}

# Terminal şemaları (themes/terminal): her biri foot ve Alacritty dosyasına dönüşebilmeli.
terminal_schemes() {
    local tmp scheme rc=0
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' RETURN
    for scheme in "$DOTFILES"/themes/terminal/*.toml; do
        scheme=$(basename "$scheme" .toml)
        local out="$tmp/$scheme"
        if ! "$DOTFILES/bin/.local/bin/theme" render sakura "$out" --terminal "$scheme"; then
            rc=1; continue
        fi
        foot --check-config -c "$out/foot.ini" >/dev/null 2>&1 \
            || { echo "$scheme: foot.ini invalid"; rc=1; }
        alacritty_colors "$out/alacritty.toml" || { echo "$scheme: alacritty.toml invalid"; rc=1; }
    done
    return $rc
}

scripts() {
    local f rc=0
    # install.sh ve get.sh FreeBSD'nin /bin/sh'ı için: bash'e özgü bir şey içermemeli.
    sh -n "$DOTFILES/install.sh" || rc=1
    sh -n "$DOTFILES/get.sh" || rc=1
    for f in "$DOTFILES"/bin/.local/bin/*; do
        [[ -f "$f" ]] || continue
        case "$(head -1 "$f")" in
            # ast.parse: sözdizimi kontrolü, __pycache__ yazmaz.
            *python*) python3 -I -c 'import ast, sys; ast.parse(open(sys.argv[1]).read(), sys.argv[1])' "$f" || rc=1 ;;
            *bash*)   bash -n "$f" || rc=1 ;;
            *)        sh -n "$f" || rc=1 ;;
        esac
    done
    return $rc
}

echo "Checking configs: $DOTFILES"
check "niri"              niri validate -c "$DOTFILES/niri/.config/niri/config.kdl"
check "foot"              foot --check-config -c "$DOTFILES/foot/.config/foot/foot.ini"
check "alacritty"         alacritty_toml "$DOTFILES/alacritty/.config/alacritty/alacritty.toml"
check "waybar config"     waybar_json "$HOME/.config/waybar/config.jsonc"
check "waybar style"      gtk_css "$HOME/.config/waybar/style.css"
check "fuzzel"            fuzzel --check-config --config "$DOTFILES/fuzzel/.config/fuzzel/fuzzel.ini"
check "swaync config"     swaync_conf "$DOTFILES/swaync/.config/swaync/config.json"
check "swaync style"      gtk4_css "$HOME/.config/swaync/style.css"
check "mako (fallback)"   mako_conf "$DOTFILES/mako/.config/mako/config"
check "swaylock (theme)"  swaylock_conf "${XDG_STATE_HOME:-$HOME/.local/state}/theme/swaylock.conf"
check "scripts"           scripts
check "font files"        python3 -I "$DOTFILES/bin/.local/bin/font" selftest
check "layout planner"    python3 -I "$DOTFILES/bin/.local/bin/layout-mode" selftest
check "bar status rules"  python3 -I "$DOTFILES/bin/.local/bin/bar-status" selftest
check "media popup rules" python3 -I "$DOTFILES/bin/.local/bin/media-popup" selftest
check "monitor placement" python3 -I "$DOTFILES/bin/.local/bin/displays" selftest
check "dock rules"        python3 -I "$DOTFILES/bin/.local/bin/dock" selftest
check "settings files"    python3 -I "$DOTFILES/bin/.local/bin/settings" selftest
check "shortcuts list"    python3 -I "$DOTFILES/bin/.local/bin/shortcuts" selftest
check "launcher search"   python3 -I "$DOTFILES/bin/.local/bin/launcher" selftest
check "clipboard history" python3 -I "$DOTFILES/bin/.local/bin/clipboard" selftest
check "screenshots"       python3 -I "$DOTFILES/bin/.local/bin/screenshot" selftest
check "device notify"     python3 -I "$DOTFILES/bin/.local/bin/device-notify" selftest
check "force quit rules"  python3 -I "$DOTFILES/bin/.local/bin/force-quit" selftest
check "session services"  python3 -I "$DOTFILES/bin/.local/bin/session" selftest
check_if desktop-file-validate "desktop entries" desktop-file-validate "$DOTFILES"/bin/.local/share/applications/*.desktop
check "presets"           presets
check "terminal colors"   terminal_schemes
check_if systemd-analyze "systemd units" units
if installed_here; then
    check "installed links"   links
else
    printf '  skip  installed links (this copy is not installed in %s)\n' "$HOME"
fi

exit $FAILED
