#!/bin/bash
# Creates an ES-DE entry for every Faugus shortcut
APPS="$HOME/.local/share/applications"
DEST="/mnt/emmas/Games/ROMs/windows"

mkdir -p "$DEST"

for f in "$APPS"/*.desktop; do

  base=$(basename "$f")

  # Skip Faugus Launcher's own entry (exact name only)
  [[ "$base" == "io.github.Faugus.faugus-launcher.desktop" ]] && continue

  # Only pick up shortcuts that launch through Faugus
  grep -qi "faugus" "$f" || continue

  name=$(grep -m1 '^Name=' "$f" | cut -d= -f2-)
  [ -z "$name" ] && continue

  # Avoid slashes in game names breaking the filename
  name=${name//\//-}

  script="$DEST/$name.sh"
  printf '#!/bin/bash\ngtk-launch "%s"\n' "$base" > "$script"
  chmod +x "$script"
done
