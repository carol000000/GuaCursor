#!/usr/bin/env bash
# Build GuaCursor from source PNGs and xcursorgen configuration files.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$ROOT_DIR/source"
OUTPUT_DIR="$ROOT_DIR/cursors"

command -v xcursorgen >/dev/null 2>&1 || {
  echo "error: xcursorgen is required (install the xcursor development tools)." >&2
  exit 1
}

mkdir -p "$OUTPUT_DIR"
find "$OUTPUT_DIR" -mindepth 1 -maxdepth 1 ! -name .gitkeep -exec rm -f {} +
cd "$ROOT_DIR"

count=0
while IFS= read -r -d '' config; do
  name="$(basename "${config%.in}")"
  xcursorgen "$config" "$OUTPUT_DIR/$name"
  ((count += 1))
done < <(find "$SOURCE_DIR" -maxdepth 1 -type f -name '*.in' -print0 | sort -z)

while IFS=$'\t' read -r alias target; do
  [[ -z "$alias" || "${alias:0:1}" == "#" ]] && continue
  [[ -e "$OUTPUT_DIR/$target" ]] || { echo "error: missing alias target: $target" >&2; exit 1; }
  ln -sfn "$target" "$OUTPUT_DIR/$alias"
done < "$SOURCE_DIR/aliases.tsv"

echo "Built $count cursor files in $OUTPUT_DIR"
