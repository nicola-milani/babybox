#!/usr/bin/env bash
# Rigenera tutti gli STL dai sorgenti OpenSCAD.
# Uso:  ./modelli-3d/genera-stl.sh
# Richiede OpenSCAD:  brew install --cask openscad@snapshot
set -euo pipefail
cd "$(dirname "$0")"

OPENSCAD=${OPENSCAD:-openscad}
command -v "$OPENSCAD" >/dev/null || {
  echo "OpenSCAD non trovato. brew install --cask openscad@snapshot"; exit 1; }

genera() {              # genera <cartella> <nome>
  local dir=$1 nome=$2
  mkdir -p "$dir/stl"
  echo "  $nome"
  "$OPENSCAD" --export-format binstl -o "$dir/stl/$nome.stl" \
              -D 'RISOLUZIONE=96' "$dir/sorgenti/$nome.scad" 2>&1 \
    | grep -Ei 'warning|error' || true
}

# >>> 25 ottobre 2026 <<<
# La forma e' cambiata: box verticale 100 x 40 x 140 (docs/forma-del-box.md).
# I gruppi "Case", "Raccoglitori" e "Console v2" qui sotto generano i pezzi
# della forma vecchia: si rigenerano ancora per non rompere lo script, ma
# NON vanno stampati finche' non si rimodella. Restano buoni solo provino
# NFC e calibro: i dischi della musica sono stati eliminati il 25 ottobre
# (la musica sta su tessere) e 'vinile' non si genera piu'.

echo "Case (SUPERATO - da rimodellare):"
for n in scocca fondo piatto-nfc pomello-cursore culla-cursore \
         camera-altoparlante sportellino-batteria sportello-usb; do genera case "$n"; done
echo "Raccoglitori:"
for n in raccoglitore-carte raccoglitore-dischi; do genera raccoglitori "$n"; done
# I dischi della musica sono stati eliminati il 25 ottobre: una tessera
# della musica e' una CR80 con un cerchio disegnato sopra. I sorgenti
# restano in modelli-3d/vinili/ per chi li volesse.

# Le statuine non fanno piu' parte della 1.0: le storie stanno su carte di
# PVC comprate gia' pronte. I sorgenti restano in modelli-3d/statuine/ per
# chi volesse stampare un personaggio.
echo "Console v2 (variante):"
for n in scocca-v2 retro-v2 coperchio-vano paracolpi-v2 sportello-usb-v2; do
  genera v2-console "$n"; done

echo "Versione 0 (dicembre 2026, kit TonUINO - questi SI' stampano):"
for n in scocca-v0 fondo-v0 camera-altoparlante-v0; do genera v0 "$n"; done
# piatto-nfc e sportello-usb della v0 sono quelli del cubo: case/stl/.

echo "Provini:"
for n in provino-nfc calibro-parti-piccole; do genera provini "$n"; done
echo "Fatto."
