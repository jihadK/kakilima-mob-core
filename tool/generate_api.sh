#!/usr/bin/env bash
# Generate ulang klien Dart `kakilima_api` dari spec OpenAPI backend.
#
# Pemakaian (dari folder kakilima-mob-core, Git Bash / Linux / macOS):
#   tool/generate_api.sh                    # spec bawaan ../../web/kakilima/openapi/openapi.yaml
#   tool/generate_api.sh path/ke/openapi.yaml
#
# Butuh: Node.js (npx), JDK 17+ (JAVA_HOME atau `java` di PATH versi >= 17), Flutter/Dart.
# Versi generator dikunci di openapitools.json (7.29.0). Hasil ada di packages/kakilima_api/
# dan TIDAK BOLEH diedit manual — ubah spec lalu jalankan skrip ini lagi.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SPEC="${1:-$ROOT/../../web/kakilima/openapi/openapi.yaml}"
OUT="$ROOT/packages/kakilima_api"

if [[ ! -f "$SPEC" ]]; then
  echo "Spec tidak ditemukan: $SPEC" >&2
  exit 1
fi

# Cari JDK 17+: JAVA_HOME dulu, lalu lokasi umum Windows.
java_major() { "$1" -version 2>&1 | head -1 | sed -E 's/.*version "([0-9]+)(\.([0-9]+))?.*/\1 \3/' | awk '{ if ($1 == 1) print $2; else print $1 }'; }
JAVA_BIN=""
for candidate in "${JAVA_HOME:-}/bin/java" "/c/Program Files/Java/jdk-17/bin/java" "/c/Program Files/Java/jdk-21/bin/java" "$(command -v java || true)"; do
  if [[ -n "$candidate" && -x "$candidate" || -x "$candidate.exe" ]]; then
    if (( $(java_major "$candidate") >= 17 )); then JAVA_BIN="$candidate"; break; fi
  fi
done
if [[ -z "$JAVA_BIN" ]]; then
  echo "JDK 17+ tidak ditemukan. Set JAVA_HOME ke JDK 17." >&2
  exit 1
fi
export JAVA_HOME="$(cd "$(dirname "$JAVA_BIN")/.." && pwd)"
export PATH="$JAVA_HOME/bin:$PATH"
echo "JAVA_HOME=$JAVA_HOME"

SPEC_VERSION="$(grep -m1 -E '^  version:' "$SPEC" | awk '{print $2}')"
echo "Spec: $SPEC (info.version $SPEC_VERSION)"

# Bersihkan hasil lama agar model yang dihapus dari spec ikut hilang.
rm -rf "$OUT"
mkdir -p "$OUT"
cp "$ROOT/tool/openapi-generator-ignore" "$OUT/.openapi-generator-ignore"

cd "$ROOT"
npx --yes @openapitools/openapi-generator-cli@2.35.0 generate \
  -i "$SPEC" \
  -g dart-dio \
  -o "$OUT" \
  --additional-properties=pubName=kakilima_api,pubVersion="$SPEC_VERSION",serializationLibrary=built_value,enumUnknownDefaultCase=true,finalProperties=true

# Model built_value butuh *.g.dart dari build_runner (ikut di-commit agar app tidak perlu build_runner).
cd "$OUT"
dart pub get
dart run build_runner build
dart format lib >/dev/null

# Penanda versi spec untuk pemeriksaan cepat.
echo "$SPEC_VERSION" > "$OUT/.openapi-generator/SPEC_VERSION"
echo "Selesai: $OUT (spec $SPEC_VERSION)"
