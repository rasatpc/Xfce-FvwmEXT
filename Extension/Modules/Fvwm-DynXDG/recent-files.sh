#!/bin/sh
find "$HOME" -mindepth 1 -name ".*" -prune -o -type f -not -iname "*.sys" -not -iname "*.plist" -printf "%T@ %p\n" 2>/dev/null \
  | sort -rn \
  | head -n 12 \
  | cut -d" " -f2- \
  | while IFS= read -r filepath; do
      name=$(basename "$filepath" | sed 's/&/&&/g; s/"/\\"/g')
      printf '+ "%s" Exec exec xdg-open "%s"\n' "$name" "$filepath"
    done
