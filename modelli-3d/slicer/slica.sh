#!/usr/bin/env bash
# Genera il gcode di uno STL per la Kobra 2 Neo.
# Uso:  ./modelli-3d/slicer/slica.sh modelli-3d/v0/stl/fondo-v0.stl [pla|petg] [cartella]
# Materiale di default: pla. Il gcode finisce in ~/Downloads (o nella
# cartella indicata) col nome dello STL, del materiale e della stampante.
# Richiede Anycubic Slicer Next.
#
# Il materiale deve essere quello nella stampante: il 12 dicembre un gcode
# da PETG (piano a 80 gradi) su PLA ha staccato e trascinato il primo strato.
#
# I profili sono derivati da quelli di sistema della Kobra 2 Neo
# ("inherits"): lo slicer da riga di comando non accetta profili
# appiattiti, e rifiuta un file senza il campo "type".
set -euo pipefail
QUI="$(cd "$(dirname "$0")" && pwd)"
APP=/Applications/AnycubicSlicerNext.app
SLICER="$APP/Contents/MacOS/AnycubicSlicerNext"
MACCHINA="$APP/Contents/Resources/profiles/Anycubic/machine/Anycubic Kobra 2 Neo 0.4 nozzle.json"

stl="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
materiale="${2:-pla}"
dest="${3:-$HOME/Downloads}"
case "$materiale" in pla|petg) ;; *) echo "materiale: pla o petg"; exit 1;; esac
nome="$(basename "$stl" .stl)-$materiale-kobra2neo.gcode"

lavoro="$(mktemp -d)"
trap 'rm -rf "$lavoro"' EXIT
"$SLICER" --load-settings "$MACCHINA;$QUI/kobra-2-neo/processo-petg.json" \
          --load-filaments "$QUI/kobra-2-neo/$materiale.json" \
          --arrange 1 --orient 0 --slice 0 --outputdir "$lavoro" "$stl" \
          > "$lavoro/log.txt" 2>&1 || { grep -E '\[error\]' "$lavoro/log.txt"; exit 1; }
mv "$lavoro/plate_1.gcode" "$dest/$nome"
echo "$dest/$nome"
grep -E '^; (estimated printing time \(normal mode\)|filament used \[(cm3|g)\]|total filament used \[g\]|nozzle_temperature|hot_plate_temp) = ' "$dest/$nome"
