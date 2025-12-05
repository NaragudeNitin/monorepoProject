#!/usr/bin/env bash
set -euo pipefail

# Monorepo helper: run flutter clean/pub get across all packages
# Usage:
#   bash tool/mono_flutter.sh           # flutter clean && flutter pub get in all packages
#   bash tool/mono_flutter.sh --get     # only flutter pub get
#   bash tool/mono_flutter.sh --clean   # only flutter clean
#   bash tool/mono_flutter.sh --upgrade # flutter pub upgrade
#   bash tool/mono_flutter.sh pkg1 pkg2 # only specified packages

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

ALL_PKGS=(
  core_app
  main_app
  network_layer
  service_layer
  template_1
  template_2
  template_3
)

DO_CLEAN=true
DO_GET=true
DO_UPGRADE=false
TARGET_PKGS=()

for arg in "$@"; do
  case "$arg" in
    --get)
      DO_CLEAN=false; DO_GET=true; DO_UPGRADE=false ;;
    --clean)
      DO_CLEAN=true; DO_GET=false; DO_UPGRADE=false ;;
    --upgrade)
      DO_CLEAN=false; DO_GET=false; DO_UPGRADE=true ;;
    --help|-h)
      echo "Usage: bash tool/mono_flutter.sh [--get|--clean|--upgrade] [packages...]"; exit 0 ;;
    *) TARGET_PKGS+=("$arg") ;;
  esac
done

if [ ${#TARGET_PKGS[@]} -eq 0 ]; then
  TARGET_PKGS=("${ALL_PKGS[@]}")
fi

run_pkg() {
  local pkg="$1"
  local dir="$ROOT_DIR/$pkg"
  if [ ! -f "$dir/pubspec.yaml" ]; then
    echo "⚠️  Skipping $pkg (no pubspec.yaml)"; return 0
  fi
  echo "\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "📦 $pkg"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  pushd "$dir" >/dev/null
  if [ "$DO_CLEAN" = true ]; then
    flutter clean || true
  fi
  if [ "$DO_GET" = true ]; then
    flutter pub get
  fi
  if [ "$DO_UPGRADE" = true ]; then
    flutter pub upgrade
  fi
  popd >/dev/null
}

for pkg in "${TARGET_PKGS[@]}"; do
  run_pkg "$pkg"
done

echo "\n✅ Done"


