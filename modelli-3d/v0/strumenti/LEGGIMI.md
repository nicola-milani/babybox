# Strumenti del modello v0

Servono a rifare a mano quello che si è fatto in sessione:

- `collisioni.py <cartella>`: interseca a due a due componenti e pezzi
  stampati (STL ASCII) e stampa le coppie che si toccano. La cartella deve
  contenere `fondo-v0.stl`, `scocca-v0.stl`, `piatto-posto.stl`,
  `camera-posto.stl` e una sottocartella `comp/` con un STL per componente
  (`openscad -D 'parte="mt3608"' -o comp/mt3608.stl ../sorgenti/componenti-v0.scad`).
- `pacchetto.py <cartella> <modelli.json>`: impacchetta gli STL (più
  `cavi/` con un STL per gruppo di fili, `-D 'gruppo="rosso"'` su
  `cavi-v0.scad`) nel `modelli.json` del visore.
- `schema-millefori.py > schema.svg`: il disegno della millefori foro per
  foro della pagina dei collegamenti (lettere come stampate: R a sinistra).

Il visore è `../visore/index.html` (artifact «Box v0 in 3D»); il
`modelli.json` non è nel repository perché si rigenera (circa 4 MB).
