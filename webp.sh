#!/bin/bash

ASSET_DIR="./convert"
OUTPUT_DIR="./webp"

mkdir -p "$OUTPUT_DIR"

shopt -s nullglob

counter=1

for ext in jpg jpeg png; do
  for file in "$ASSET_DIR"/*.$ext; do
    if [[ -r "$file" ]]; then
      cwebp -q 80 "$file" -o "$OUTPUT_DIR/$counter.webp"
      echo "Converted $file -> $OUTPUT_DIR/$counter.webp"
      ((counter++))
    else
      echo "Skipping $file (not readable or unsupported)"
    fi
  done
done

# Convert AVIF files using ffmpeg
for file in "$ASSET_DIR"/*.avif; do
  if [[ -r "$file" ]]; then
    ffmpeg -y -i "$file" -q:v 80 "$OUTPUT_DIR/$counter.webp"
    echo "Converted $file -> $OUTPUT_DIR/$counter.webp"
    ((counter++))
  else
    echo "Skipping $file (not readable or unsupported)"
  fi
done

echo "Conversion complete. Compressed .webp files are in $OUTPUT_DIR"