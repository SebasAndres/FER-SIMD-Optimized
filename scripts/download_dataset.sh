#!/usr/bin/env bash
set -euo pipefail

URL="https://www.kaggle.com/api/v1/datasets/download/msambare/fer2013"
CATEGORIES=(happy neutral sad)  

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="$ROOT/data/dataset/fer2013"

missing=()
for c in "${CATEGORIES[@]}"; do
    if [ -z "$(ls -A "$DEST/$c" 2>/dev/null)" ]; then
        missing+=("$c")
    fi
done
if [ ${#missing[@]} -eq 0 ]; then
    echo "Dataset encontrado en $DEST"
    exit 0
fi

for tool in curl unzip; do
    if ! command -v "$tool" >/dev/null; then
        echo "Error: falta '$tool' (sudo apt install $tool)" >&2
        exit 1
    fi
done

mkdir -p "$DEST"
TMP="$(mktemp -d "$DEST/.tmp.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT

echo "Descargando FER-2013 (~60 MB)..."
curl -fL --retry 3 -o "$TMP/fer2013.zip" "$URL"

echo "Descomprimiendo..."
for c in "${missing[@]}"; do
    unzip -q "$TMP/fer2013.zip" "train/$c/*" "test/$c/*" -d "$TMP"
    mkdir "$TMP/$c"
    for split in train test; do
        for img in "$TMP/$split/$c"/*; do
            mv "$img" "$TMP/$c/${split}_$(basename "$img")"
        done
    done
    # Se mueve recién cuando la categoría está completa
    if [ -d "$DEST/$c" ]; then rmdir "$DEST/$c"; fi
    mv "$TMP/$c" "$DEST/$c"
done
echo "Dataset listo en $DEST"
