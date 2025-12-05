#!/bin/zsh

set -euo pipefail

ROOT_DIR=$(cd -- "$(dirname -- "$0")/.." && pwd)
echo "Repo root: $ROOT_DIR"

ACTION="${1:-get}" # get | clean | clean-get

usage() {
  echo "Usage: $(basename "$0") [get|clean|clean-get]"
  echo "  get       Run pub get for all packages (default)"
  echo "  clean     Clean build artifacts for all packages"
  echo "  clean-get Clean, then run pub get for all packages"
}

case "$ACTION" in
  get|clean|clean-get) ;;
  -h|--help) usage; exit 0 ;;
  *) echo "Unknown action: $ACTION"; usage; exit 1 ;;
esac

if command -v gsed >/dev/null 2>&1; then
  SED=gsed
else
  SED=sed
fi

run_for_package() {
  local pkg_dir="$1"
  local pubspec="$pkg_dir/pubspec.yaml"

  if [[ ! -f "$pubspec" ]]; then
    return 0
  fi

  local use_flutter=0
  # Prefer flutter if available and the package depends on flutter SDK or has a flutter section
  if $SED -n '/^environment:/,/^[^ ]/p' "$pubspec" | grep -q "sdk:\s*flutter"; then
    use_flutter=1
  elif grep -qE '^flutter\s*:' "$pubspec"; then
    use_flutter=1
  fi

  echo "\n=============================="
  echo "Package: $pkg_dir"
  echo "Action:  $ACTION"
  echo "=============================="

  pushd "$pkg_dir" >/dev/null

  if [[ "$ACTION" == "clean" || "$ACTION" == "clean-get" ]]; then
    if [[ $use_flutter -eq 1 && $(command -v flutter) ]]; then
      flutter clean || { echo "flutter clean failed in $pkg_dir"; popd >/dev/null; return 1; }
    else
      # Fallback clean: remove common build artifacts
      rm -rf .dart_tool build || true
    fi
  fi

  if [[ "$ACTION" == "get" || "$ACTION" == "clean-get" ]]; then
    if [[ $use_flutter -eq 1 && $(command -v flutter) ]]; then
      flutter pub get || { echo "flutter pub get failed in $pkg_dir"; popd >/dev/null; return 1; }
    else
      if command -v dart >/dev/null 2>&1; then
        dart pub get || { echo "dart pub get failed in $pkg_dir"; popd >/dev/null; return 1; }
      elif command -v flutter >/dev/null 2>&1; then
        # Fallback: use flutter toolchain for pure dart if dart isn't on PATH
        flutter pub get || { echo "flutter pub get failed in $pkg_dir"; popd >/dev/null; return 1; }
      else
        echo "Neither dart nor flutter found on PATH. Aborting."
        popd >/dev/null
        exit 1
      fi
    fi
  fi

  popd >/dev/null
}

failures=()

# Find all pubspec.yaml files, excluding common build/tooling directories
pubspecs=($(find "$ROOT_DIR" \
  -type f -name pubspec.yaml \
  -not -path "*/.*/*" \
  -not -path "*/.dart_tool/*" \
  -not -path "*/build/*"))

if [[ ${#pubspecs[@]} -eq 0 ]]; then
  echo "No pubspec.yaml files found under $ROOT_DIR"
  exit 0
fi

for ps in "${pubspecs[@]}"; do
  pkg_dir=$(dirname "$ps")
  if ! run_for_package "$pkg_dir"; then
    failures+=("$pkg_dir")
  fi
done

echo "\nAll done."
if [[ ${#failures[@]} -gt 0 ]]; then
  echo "The following packages failed ($ACTION):" >&2
  for f in "${failures[@]}"; do
    echo " - $f" >&2
  done
  exit 1
fi

exit 0


