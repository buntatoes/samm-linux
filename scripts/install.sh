#!/usr/bin/env sh
# SPDX-License-Identifier: MIT
# Copyright (c) 2026 buntatoes
#
# Build and install samm-linux into PREFIX/bin (default: $HOME/.local/bin),
# plus a desktop entry and vector icon under XDG_DATA_HOME (Linux).
#
# Remote usage:
#   curl -fsSL https://raw.githubusercontent.com/buntatoes/samm-linux/main/scripts/install.sh | sh
#
# Local checkout usage:
#   ./scripts/install.sh --local [--prefix DIR] [--bindir DIR] [--skip-test] [--no-desktop]

set -eu

REPO_URL="${SAMM_REPO:-https://github.com/buntatoes/samm-linux.git}"
REF="${SAMM_REF:-main}"
TARBALL_URL="${SAMM_TARBALL:-https://github.com/buntatoes/samm-linux/archive/refs/heads/${REF}.tar.gz}"
HLLIBS_REPO="${HLLIBS_REPO:-https://github.com/hlangdev/hllibs.git}"
HLLIBS_TAG="${HLLIBS_TAG:-v0.5.9}"
HLLIBS_TARBALL="https://github.com/hlangdev/hllibs/archive/refs/tags/${HLLIBS_TAG}.tar.gz"
PREFIX="${PREFIX:-$HOME/.local}"
BINDIR="${BINDIR:-}"
HLLIBS_DIR="${HLLIBS_DIR:-}"
LOCAL_MODE=0
SKIP_TEST=0
NO_DESKTOP=0

while [ "$#" -gt 0 ]; do
  case "$1" in
    --prefix)
      [ "$#" -ge 2 ] || { echo "samm-linux install: missing argument after --prefix" >&2; exit 1; }
      PREFIX="$2"
      shift 2
      ;;
    --prefix=*)
      PREFIX="${1#--prefix=}"
      shift
      ;;
    --bindir)
      [ "$#" -ge 2 ] || { echo "samm-linux install: missing argument after --bindir" >&2; exit 1; }
      BINDIR="$2"
      shift 2
      ;;
    --bindir=*)
      BINDIR="${1#--bindir=}"
      shift
      ;;
    --ref)
      [ "$#" -ge 2 ] || { echo "samm-linux install: missing argument after --ref" >&2; exit 1; }
      REF="$2"
      TARBALL_URL="https://github.com/buntatoes/samm-linux/archive/refs/heads/${REF}.tar.gz"
      shift 2
      ;;
    --ref=*)
      REF="${1#--ref=}"
      TARBALL_URL="https://github.com/buntatoes/samm-linux/archive/refs/heads/${REF}.tar.gz"
      shift
      ;;
    --hllibs-dir)
      [ "$#" -ge 2 ] || { echo "samm-linux install: missing argument after --hllibs-dir" >&2; exit 1; }
      HLLIBS_DIR="$2"
      shift 2
      ;;
    --hllibs-dir=*)
      HLLIBS_DIR="${1#--hllibs-dir=}"
      shift
      ;;
    --local)
      LOCAL_MODE=1
      shift
      ;;
    --skip-test)
      SKIP_TEST=1
      shift
      ;;
    --no-desktop)
      NO_DESKTOP=1
      shift
      ;;
    -h|--help)
      cat <<'EOF'
Usage: install.sh [--local] [--prefix DIR] [--bindir DIR] [--ref REF] [--hllibs-dir DIR] [--skip-test] [--no-desktop]

Builds and installs samm-linux (requires the H compiler 'hlc' v0.5.0+).
EOF
      exit 0
      ;;
    *)
      echo "samm-linux install: unknown option '$1'" >&2
      exit 1
      ;;
  esac
done

if [ -z "$BINDIR" ]; then
  BINDIR="$PREFIX/bin"
fi

if command -v hlc >/dev/null 2>&1; then
  HLC_BIN="$(command -v hlc)"
elif [ -x "$HOME/.local/bin/hlc" ]; then
  HLC_BIN="$HOME/.local/bin/hlc"
else
  echo "samm-linux install: 'hlc' not found in PATH or \$HOME/.local/bin/hlc." >&2
  echo "Install H first: https://github.com/hlangdev/h-lang/releases" >&2
  exit 1
fi

run_make() {
  if [ "$(uname -s)" = "FreeBSD" ] && command -v gmake >/dev/null 2>&1; then
    gmake "$@"
  elif command -v make >/dev/null 2>&1; then
    make "$@"
  elif command -v gmake >/dev/null 2>&1; then
    gmake "$@"
  else
    echo "samm-linux install: 'make' not found in PATH." >&2
    return 1
  fi
}

fetch_url() {
  url="$1"
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$url"
  elif command -v fetch >/dev/null 2>&1; then
    fetch -qo - "$url"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO- "$url"
  else
    echo "samm-linux install: curl, fetch, or wget is required." >&2
    return 1
  fi
}

TMP_DIR=""
cleanup() {
  if [ -n "$TMP_DIR" ] && [ -d "$TMP_DIR" ]; then
    rm -rf "$TMP_DIR"
  fi
}
trap cleanup EXIT INT TERM

if [ "$LOCAL_MODE" -eq 1 ]; then
  SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
  SRC_DIR="$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)"
else
  TMP_DIR="$(mktemp -d)"
  if command -v git >/dev/null 2>&1 && git clone --depth 1 --branch "$REF" "$REPO_URL" "$TMP_DIR/samm-linux" >/dev/null 2>&1; then
    SRC_DIR="$TMP_DIR/samm-linux"
  else
    echo "Downloading samm-linux source archive..."
    fetch_url "$TARBALL_URL" | tar -xz -C "$TMP_DIR"
    SRC_DIR=""
    for d in "$TMP_DIR"/samm-linux-*; do
      if [ -d "$d" ] && [ -f "$d/Makefile" ] && [ -f "$d/src/main.hln" ]; then
        SRC_DIR="$d"
        break
      fi
    done
    if [ -z "$SRC_DIR" ]; then
      echo "samm-linux install: failed to locate extracted source directory." >&2
      exit 1
    fi
  fi
fi

PARENT_DIR="$(CDPATH= cd -- "$(dirname -- "$SRC_DIR")" && pwd)"
if [ -n "$HLLIBS_DIR" ]; then
  RESOLVED_HLLIBS="$HLLIBS_DIR"
elif [ -d "$PARENT_DIR/hllibs/hlgui" ] && [ -d "$PARENT_DIR/hllibs/hlwin" ]; then
  RESOLVED_HLLIBS="$PARENT_DIR/hllibs"
else
  if [ -z "$TMP_DIR" ]; then
    TMP_DIR="$(mktemp -d)"
  fi
  RESOLVED_HLLIBS="$TMP_DIR/hllibs"
  if command -v git >/dev/null 2>&1 && git clone --depth 1 --branch "$HLLIBS_TAG" "$HLLIBS_REPO" "$RESOLVED_HLLIBS" >/dev/null 2>&1; then
    :
  else
    echo "Downloading hllibs ($HLLIBS_TAG)..."
    mkdir -p "$TMP_DIR/hllibs-arc"
    fetch_url "$HLLIBS_TARBALL" | tar -xz -C "$TMP_DIR/hllibs-arc"
    EXTRACTED_HL=""
    for d in "$TMP_DIR/hllibs-arc"/hllibs-*; do
      if [ -d "$d/hlgui" ]; then
        EXTRACTED_HL="$d"
        break
      fi
    done
    if [ -z "$EXTRACTED_HL" ]; then
      echo "samm-linux install: failed to fetch hllibs ($HLLIBS_TAG)." >&2
      exit 1
    fi
    RESOLVED_HLLIBS="$EXTRACTED_HL"
  fi
fi

if [ "$LOCAL_MODE" -eq 0 ] && [ "$RESOLVED_HLLIBS" != "$PARENT_DIR/hllibs" ]; then
  ln -sfn "$RESOLVED_HLLIBS" "$PARENT_DIR/hllibs"
fi

if [ "$LOCAL_MODE" -eq 1 ] && [ ! -d "$PARENT_DIR/hllibs/hlgui" ]; then
  if [ -z "$TMP_DIR" ]; then
    TMP_DIR="$(mktemp -d)"
  fi
  BUILD_STAGE="$TMP_DIR/samm-linux"
  mkdir -p "$BUILD_STAGE"
  cp -R "$SRC_DIR/." "$BUILD_STAGE/"
  rm -rf "$BUILD_STAGE/build"
  ln -sfn "$RESOLVED_HLLIBS" "$TMP_DIR/hllibs"
  SRC_DIR="$BUILD_STAGE"
fi

echo "Building samm-linux..."
(cd "$SRC_DIR" && run_make build HLC="$HLC_BIN")

if [ "$SKIP_TEST" -eq 0 ]; then
  echo "Running tests..."
  (cd "$SRC_DIR" && run_make test HLC="$HLC_BIN")
fi

mkdir -p "$BINDIR"
cp -f "$SRC_DIR/build/samm-linux" "$BINDIR/samm-linux"
chmod 0755 "$BINDIR/samm-linux"
echo "Installed samm-linux to $BINDIR/samm-linux"

if [ "$NO_DESKTOP" -eq 0 ] && [ "$(uname -s)" = "Linux" ]; then
  DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
  APPS_DIR="$DATA_HOME/applications"
  ICON_DIR="$DATA_HOME/icons/hicolor/scalable/apps"
  mkdir -p "$APPS_DIR" "$ICON_DIR"
  cat > "$ICON_DIR/samm-linux.svg" <<'EOF'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512" width="512" height="512">
  <defs>
    <mask id="ring-gaps">
      <rect width="512" height="512" fill="white"/>
      <line x1="126" y1="386" x2="386" y2="126" stroke="black" stroke-width="26"/>
      <polygon points="18,196 318,196 290,236 18,236" fill="black"/>
      <polygon points="222,276 494,276 494,316 194,316" fill="black"/>
    </mask>
  </defs>
  <circle cx="256" cy="256" r="142" fill="none" stroke="#facc15" stroke-width="56" mask="url(#ring-gaps)"/>
  <polygon points="56,192 296,192 260,240 20,240" fill="#2563eb"/>
  <polygon points="252,272 492,272 456,320 216,320" fill="#ef4444"/>
</svg>
EOF
  cat > "$APPS_DIR/samm-linux.desktop" <<EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=SAMM Linux
GenericName=Mod Manager
Comment=Linux mod manager for Sonic Adventure 2 via Steam and Proton
Keywords=samm;mod;manager;sa2;steam;proton;
TryExec=$BINDIR/samm-linux
Exec=$BINDIR/samm-linux
Icon=samm-linux
Terminal=false
Categories=Game;
StartupWMClass=samm-linux
StartupNotify=true
EOF
  if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$APPS_DIR" >/dev/null 2>&1 || true
  fi
  if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -f -t "$DATA_HOME/icons/hicolor" >/dev/null 2>&1 || true
  fi
fi

case ":${PATH:-}:" in
  *":$BINDIR:"*) ;;
  *)
    echo "Note: $BINDIR is not currently in your PATH."
    echo "Add it with: export PATH=\"$BINDIR:\$PATH\""
    ;;
esac
